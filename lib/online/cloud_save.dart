import 'dart:async';
import 'dart:convert';

import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../camp/camp_state.dart';
import '../camp/player_avatar.dart';
import '../collection/fish_collection.dart';
import '../fishing/fishing_quests.dart';
import '../fishing/player_identity.dart';
import 'firebase_session.dart';
import 'fishing_chat.dart';
import 'game_account.dart';
import 'player_name.dart';
import '../l10n/app_language.dart';

enum CloudSyncResult { none, upToDate, uploaded, downloaded, conflict, failed }

/// Progress backup at `saves/{uid}` for Google-signed-in players. The save is
/// every progress key in SharedPreferences (device-only keys excluded) as one
/// JSON string, so new modes are covered automatically. Storage stays behind
/// [load]/[upload] style calls so another backend can replace Firebase.
class CloudSave extends ChangeNotifier with WidgetsBindingObserver {
  CloudSave._();
  static final instance = CloudSave._();

  static const version = 1;
  static const _uidKey = 'cloud_save_uid_v1',
      _hashKey = 'cloud_save_hash_v1',
      _atKey = 'cloud_save_at_v1';

  bool busy = false;
  String? error;

  /// Cloud copy waiting for the player's choice (both sides changed).
  String? _conflictData;
  int? conflictAt;
  bool get hasConflict => _conflictData != null;
  bool _observing = false;
  DateTime? _lastUpload;

  /// While the game is open, changed progress is pushed at most this often.
  static const autoInterval = Duration(seconds: 30);

  SharedPreferences get _prefs => FishCollection.instance.preferences;
  int? get savedAt => _prefs.getInt(_atKey);

  /// Device-only keys: identity, room codes, recent rooms, blocks, audio.
  static bool synced(String key) =>
      key != PlayerIdentity.key &&
      key != FishingChat.blockedKey &&
      key != 'fishing_last_room_v1' &&
      key != 'vibration_enabled' &&
      key != AppLanguage.key &&
      !key.startsWith('fishing_world_code_') &&
      !key.startsWith('fishing_visit_v1') &&
      !key.startsWith('audio_') &&
      !key.startsWith('cloud_save_') &&
      !key.endsWith('_broken');

  void start() {
    if (_observing) return;
    _observing = true;
    WidgetsBinding.instance.addObserver(this);
    // Cheap when nothing changed: one local snapshot, no network.
    Timer.periodic(autoInterval, (_) => unawaited(backup()));
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      unawaited(backup(force: true));
    }
  }

  String snapshot() {
    final prefs = _prefs;
    final keys = prefs.getKeys().where(synced).toList()..sort();
    final data = <String, Object>{};
    for (final key in keys) {
      final value = prefs.get(key);
      data[key] = switch (value) {
        bool v => ['b', v],
        int v => ['i', v],
        double v => ['d', v],
        String v => ['s', v],
        List v => ['l', v.map((e) => '$e').toList()],
        _ => ['s', '$value'],
      };
    }
    return jsonEncode({'v': version, 'data': data});
  }

  /// Stable across runs (String.hashCode is not): FNV-1a 32-bit.
  static String hash(String text) {
    var h = 0x811c9dc5;
    for (final unit in text.codeUnits) {
      h = ((h ^ unit) * 0x01000193) & 0xffffffff;
    }
    return h.toRadixString(16);
  }

  bool get _localEmpty =>
      FishCollection.instance.count == 0 &&
      CampState.instance.levelStars.isEmpty &&
      CampState.instance.rescued.isEmpty;

  DatabaseReference? _ref() {
    final user = GameAccount.instance.user;
    final db = FirebaseSession.instance.database;
    if (user == null || user.isAnonymous || db == null) return null;
    return db.ref('saves/${user.uid}');
  }

  String? get _uid => GameAccount.instance.user?.uid;
  bool _syncedWith(String hashValue) =>
      _prefs.getString(_uidKey) == _uid &&
      _prefs.getString(_hashKey) == hashValue;

  Future<void> _remember(String hashValue, int? at) async {
    await _prefs.setString(_uidKey, _uid ?? '');
    await _prefs.setString(_hashKey, hashValue);
    if (at != null) await _prefs.setInt(_atKey, at);
  }

  /// After sign-in and at start-up: pull, push or report a conflict.
  Future<CloudSyncResult> sync() async {
    final ref = _ref();
    if (ref == null || busy) return CloudSyncResult.none;
    busy = true;
    error = null;
    notifyListeners();
    try {
      final local = snapshot(), localHash = hash(local);
      final event = await ref.once().timeout(const Duration(seconds: 10));
      final value = event.snapshot.value;
      final cloud = value is Map ? value['data'] : null;
      final at = value is Map && value['updated'] is num
          ? (value['updated'] as num).toInt()
          : null;
      if (cloud is! String) {
        return await _upload(ref, local, localHash)
            ? CloudSyncResult.uploaded
            : CloudSyncResult.failed;
      }
      final cloudHash = hash(cloud);
      if (cloudHash == localHash) {
        await _remember(localHash, at);
        return CloudSyncResult.upToDate;
      }
      // This device has not played since the last sync, or never played:
      // the cloud copy is newer.
      if (_syncedWith(localHash) || _localEmpty) {
        await _apply(cloud);
        await _remember(cloudHash, at);
        return CloudSyncResult.downloaded;
      }
      // The cloud is what we last synced: only this device moved on.
      if (_syncedWith(cloudHash)) {
        return await _upload(ref, local, localHash)
            ? CloudSyncResult.uploaded
            : CloudSyncResult.failed;
      }
      _conflictData = cloud;
      conflictAt = at;
      return CloudSyncResult.conflict;
    } catch (e) {
      debugPrint('CloudSave sync: $e');
      error = l10n.commonCouldNotSyncProgressCheck;
      return CloudSyncResult.failed;
    } finally {
      busy = false;
      notifyListeners();
    }
  }

  /// The player's choice when both this device and the cloud changed.
  Future<void> resolve({required bool useCloud}) async {
    final cloud = _conflictData, ref = _ref();
    if (cloud == null || ref == null || busy) return;
    busy = true;
    notifyListeners();
    try {
      if (useCloud) {
        await _apply(cloud);
        await _remember(hash(cloud), conflictAt);
      } else {
        final local = snapshot();
        await _upload(ref, local, hash(local));
      }
      _conflictData = null;
      conflictAt = null;
    } finally {
      busy = false;
      notifyListeners();
    }
  }

  /// Push local progress if it changed (throttled unless [force]). Runs every
  /// [autoInterval], on returning home and when the app is hidden.
  Future<bool> backup({bool force = false}) async {
    final ref = _ref();
    if (ref == null || busy || hasConflict) return false;
    final now = DateTime.now();
    if (!force &&
        _lastUpload != null &&
        now.difference(_lastUpload!) < const Duration(seconds: 15)) {
      return false;
    }
    final local = snapshot(), localHash = hash(local);
    if (_syncedWith(localHash)) return true;
    busy = true;
    notifyListeners();
    try {
      return await _upload(ref, local, localHash);
    } finally {
      busy = false;
      notifyListeners();
    }
  }

  Future<bool> _upload(
      DatabaseReference ref, String local, String localHash) async {
    try {
      _lastUpload = DateTime.now();
      await ref.set({
        'v': version,
        'data': local,
        'updated': ServerValue.timestamp,
      }).timeout(const Duration(seconds: 15));
      await _remember(localHash, DateTime.now().millisecondsSinceEpoch);
      error = null;
      return true;
    } catch (e) {
      debugPrint('CloudSave upload: $e');
      error = l10n.commonCouldNotSaveOnlineWill;
      return false;
    }
  }

  /// Replace local progress with [cloud] and reload the in-memory state.
  Future<void> _apply(String cloud) async {
    final decoded = jsonDecode(cloud);
    final data = decoded is Map ? decoded['data'] : null;
    if (data is! Map) throw const FormatException('Bad cloud save');
    final prefs = _prefs;
    for (final key in prefs.getKeys().where(synced).toList()) {
      if (!data.containsKey(key)) await prefs.remove(key);
    }
    for (final entry in data.entries) {
      final key = entry.key as String, value = entry.value;
      if (!synced(key) || value is! List || value.length != 2) continue;
      final v = value[1];
      switch (value[0]) {
        case 'b' when v is bool:
          await prefs.setBool(key, v);
        case 'i' when v is num:
          await prefs.setInt(key, v.toInt());
        case 'd' when v is num:
          await prefs.setDouble(key, v.toDouble());
        case 's' when v is String:
          await prefs.setString(key, v);
        case 'l' when v is List:
          await prefs.setStringList(key, [for (final e in v) '$e']);
      }
    }
    FishCollection.instance = FishCollection(prefs);
    CampState.instance = CampState(prefs);
    FishingQuests.reload();
    PlayerAvatar.load(prefs);
    PlayerName.load(prefs);
  }
}

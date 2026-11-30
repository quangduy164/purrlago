import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'firebase_session.dart';

/// Optional Google account on top of the anonymous guest. Signing in links
/// the guest, so the uid (room code, online data) stays the same; if that
/// Google account is already used elsewhere, this device switches to it.
class GameAccount extends ChangeNotifier {
  GameAccount._();
  static final instance = GameAccount._();

  FirebaseAuth? get _auth => FirebaseSession.instance.auth;
  User? get user => _auth?.currentUser;
  bool get available => _auth != null;
  bool get signedIn => user != null && !user!.isAnonymous;

  // Linking a guest to Google leaves the top-level profile empty; the Google
  // name, photo and email live in the google.com provider entry.
  UserInfo? get _google => user?.providerData
      .where((p) => p.providerId == GoogleAuthProvider.PROVIDER_ID)
      .firstOrNull;
  String? get displayName => user?.displayName ?? _google?.displayName;
  String? get photoUrl => user?.photoURL ?? _google?.photoURL;
  String? get email => user?.email ?? _google?.email;
  bool busy = false;
  String? error;
  bool _googleReady = false;

  Future<bool> signIn() async {
    if (busy) return false;
    busy = true;
    error = null;
    notifyListeners();
    try {
      if (!available) await FirebaseSession.instance.connect();
      final auth = _auth;
      if (auth == null) {
        error = 'Cần kết nối mạng để đăng nhập.';
        return false;
      }
      if (kIsWeb) {
        await _withLinkFallback(
            auth,
            (user) => user.linkWithPopup(GoogleAuthProvider()),
            () => auth.signInWithPopup(GoogleAuthProvider()));
      } else {
        if (!_googleReady) {
          // Android reads the web client id from google-services.json.
          await GoogleSignIn.instance.initialize();
          _googleReady = true;
        }
        final account = await GoogleSignIn.instance.authenticate();
        final credential = GoogleAuthProvider.credential(
            idToken: account.authentication.idToken);
        await _withLinkFallback(
            auth,
            (user) => user.linkWithCredential(credential),
            () => auth.signInWithCredential(credential),
            credential: credential);
      }
      await _copyGoogleProfile();
      return signedIn;
    } on GoogleSignInException catch (e) {
      if (e.code != GoogleSignInExceptionCode.canceled) {
        debugPrint('GameAccount: $e');
        error = 'Chưa đăng nhập được Google. Thử lại sau.';
      }
      return false;
    } on FirebaseAuthException catch (e) {
      debugPrint('GameAccount: ${e.code} ${e.message}');
      if (e.code != 'popup-closed-by-user' &&
          e.code != 'cancelled-popup-request') {
        error = 'Chưa đăng nhập được Google. Thử lại sau.';
      }
      return false;
    } catch (e) {
      debugPrint('GameAccount: $e');
      error = 'Chưa đăng nhập được Google. Thử lại sau.';
      return false;
    } finally {
      busy = false;
      notifyListeners();
    }
  }

  /// Store the Google name/photo on the user so every device shows them.
  Future<void> _copyGoogleProfile() async {
    final current = user, google = _google;
    if (current == null || google == null) return;
    try {
      if (current.displayName == null && google.displayName != null) {
        await current.updateDisplayName(google.displayName);
      }
      if (current.photoURL == null && google.photoURL != null) {
        await current.updatePhotoURL(google.photoURL);
      }
      await current.reload();
    } catch (e) {
      debugPrint('GameAccount profile: $e');
    }
  }

  /// Link the guest to Google; when that Google account already exists,
  /// sign in to it instead (the guest's online data is left behind).
  Future<void> _withLinkFallback(
      FirebaseAuth auth,
      Future<UserCredential> Function(User guest) link,
      Future<UserCredential> Function() signIn,
      {AuthCredential? credential}) async {
    final current = auth.currentUser;
    if (current == null || !current.isAnonymous) {
      await signIn();
      return;
    }
    try {
      await link(current);
    } on FirebaseAuthException catch (e) {
      if (e.code != 'credential-already-in-use') rethrow;
      final existing = e.credential ?? credential;
      if (existing == null) rethrow;
      await auth.signInWithCredential(existing);
    }
  }

  /// Back to a new guest. Progress stays on this device.
  Future<void> signOut() async {
    final auth = _auth;
    if (auth == null || busy) return;
    busy = true;
    notifyListeners();
    try {
      await auth.signOut();
      if (!kIsWeb && _googleReady) await GoogleSignIn.instance.signOut();
      await FirebaseSession.instance.signInGuest();
    } catch (e) {
      debugPrint('GameAccount signOut: $e');
    } finally {
      busy = false;
      notifyListeners();
    }
  }
}

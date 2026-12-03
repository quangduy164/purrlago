import 'package:shared_preferences/shared_preferences.dart';
import 'fishing_quests.dart';
import '../camp/camp_state.dart';
import '../collection/fish_collection.dart';
import '../l10n/app_language.dart';

enum FishingRod {
  classic,
  bamboo,
  lantern(price: 200);

  const FishingRod({this.price = 0});
  String get label => switch (this) {
        classic => l10n.fishRodClassic,
        bamboo => l10n.fishRodBamboo,
        lantern => l10n.fishRodLantern,
      };
  String get effect => switch (this) {
        classic => l10n.fishRodClassicEffect,
        bamboo => l10n.fishRodBambooEffect,
        lantern => l10n.fishRodLanternEffect,
      };

  /// Reeling speed multiplier while the fish is coming in.
  double get reel => this == classic ? 1.1 : 1;

  /// Multiplier on the wait before a bite.
  double get biteWait => this == bamboo ? .75 : 1;

  /// Coins to buy; 0 means every player has it.
  final int price;
  String get itemId => 'rod:$name';

  /// Bought rods are kept in the camp save together with the coins.
  bool get owned => price == 0 || CampState.instance.owned.contains(itemId);

  /// The lantern rod is sold once the Sea Cave shrine has been found.
  bool get available =>
      this != lantern ||
      FishCollection.instance.shrineOfferings > 0 ||
      FishingQuests.instance.isCompleted(FishingQuest.findShrine);
  static const _key = 'fishing_rod_v1';
  static FishingRod load(SharedPreferences preferences) {
    final name = preferences.getString(_key);
    final rod = values.firstWhere((r) => r.name == name, orElse: () => classic);
    return rod.owned ? rod : classic;
  }

  Future<bool> save(SharedPreferences preferences) =>
      preferences.setString(_key, name);
}

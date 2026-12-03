import '../game/cats/cat_breed.dart';
import '../l10n/app_language.dart';

/// Chat stickers drawn per breed. They travel as plain chat text tokens:
/// `[[s:<breed>:<index>]]` for a breed's own emote and
/// `[[i:<index>:<breed>:<targetUid>]]` for a two-cat interaction.
class FishingSticker {
  const FishingSticker._(this.breed, this.index, this.target);
  final String breed;
  final int index;

  /// Uid of the friend for an interaction, null for a solo emote.
  final String? target;
  bool get interaction => target != null;

  static const emoteCount = 8;
  static List<String> get interactions => [
        l10n.fishInteract1,
        l10n.fishInteract2,
        l10n.fishInteract3,
        l10n.fishInteract4,
        l10n.fishInteract5,
      ];
  static Map<String, List<String>> get emotes => {
        'orange': [
          l10n.fishEmoteOrange1,
          l10n.fishEmoteOrange2,
          l10n.fishEmoteOrange3,
          l10n.fishEmoteOrange4,
          l10n.fishEmoteOrange5,
          l10n.fishEmoteOrange6,
          l10n.fishEmoteOrange7,
          l10n.fishEmoteOrange8,
        ],
        'black': [
          l10n.fishEmoteBlack1,
          l10n.fishEmoteBlack2,
          l10n.fishEmoteBlack3,
          l10n.fishEmoteBlack4,
          l10n.fishEmoteBlack5,
          l10n.fishEmoteBlack6,
          l10n.fishEmoteBlack7,
          l10n.fishEmoteBlack8,
        ],
        'himalaya': [
          l10n.fishEmoteHimalaya1,
          l10n.fishEmoteHimalaya2,
          l10n.fishEmoteHimalaya3,
          l10n.fishEmoteHimalaya4,
          l10n.fishEmoteHimalaya5,
          l10n.fishEmoteHimalaya6,
          l10n.fishEmoteHimalaya7,
          l10n.fishEmoteHimalaya8,
        ],
        'scottish': [
          l10n.fishEmoteScottish1,
          l10n.fishEmoteScottish2,
          l10n.fishEmoteScottish3,
          l10n.fishEmoteScottish4,
          l10n.fishEmoteScottish5,
          l10n.fishEmoteScottish6,
          l10n.fishEmoteScottish7,
          l10n.fishEmoteScottish8,
        ],
        'calico': [
          l10n.fishEmoteCalico1,
          l10n.fishEmoteCalico2,
          l10n.fishEmoteCalico3,
          l10n.fishEmoteCalico4,
          l10n.fishEmoteCalico5,
          l10n.fishEmoteCalico6,
          l10n.fishEmoteCalico7,
          l10n.fishEmoteCalico8,
        ],
      };

  static String emoteSheet(String breed) =>
      'assets/images/${CatBreed.of(breed).sheet('emotes')}';
  static String interactSheet(String breed) =>
      'assets/images/${CatBreed.of(breed).sheet('interact')}';

  static String emote(String breed, int index) => '[[s:$breed:$index]]';
  static String interact(int index, String breed, String target) =>
      '[[i:$index:$breed:$target]]';

  static final _pattern =
      RegExp(r'^\[\[(s|i):([^:\]]+):([^:\]]+)(?::([^\]]+))?\]\]$');

  static FishingSticker? parse(String text) {
    final m = _pattern.firstMatch(text);
    if (m == null) return null;
    if (m[1] == 's') {
      final breed = m[2]!, index = int.tryParse(m[3]!);
      if (m[4] != null || !emotes.containsKey(breed)) return null;
      if (index == null || index < 0 || index >= emoteCount) return null;
      return FishingSticker._(breed, index, null);
    }
    final index = int.tryParse(m[2]!), breed = m[3]!, target = m[4];
    if (index == null || index < 0 || index >= interactions.length) return null;
    if (!emotes.containsKey(breed) || target == null || target.isEmpty) {
      return null;
    }
    return FishingSticker._(breed, index, target);
  }

  String get label => interaction ? interactions[index] : emotes[breed]![index];

  /// Readable text for the chat history.
  static String describe(String text) {
    final s = parse(text);
    return s == null ? text : '[${s.label}]';
  }
}

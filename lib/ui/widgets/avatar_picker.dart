import 'package:material_ui/material_ui.dart';

import '../../camp/player_avatar.dart';
import '../design.dart';
import 'game_surfaces.dart';
import '../../l10n/app_language.dart';

/// Round avatar image with the gold rim used across the account UI.
class AvatarImage extends StatelessWidget {
  const AvatarImage(this.asset, {super.key, this.size = 60, this.selected});
  final String asset;
  final double size;

  /// Null: normal rim; true: thick gold rim; false: faint rim (picker).
  final bool? selected;

  @override
  Widget build(BuildContext context) => Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(selected == true ? DS.spaceXs : DS.space2),
      decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: selected == true
              ? DS.gold
              : selected == false
                  ? DS.wood.withValues(alpha: .35)
                  : DS.goldEdge),
      child: ClipOval(
          child: Image.asset(asset,
              fit: BoxFit.cover,
              filterQuality: FilterQuality.medium,
              errorBuilder: (_, __, ___) => const ColoredBox(color: DS.gold))));
}

/// Opens the avatar grid; picking one saves it and closes the dialog.
Future<void> showAvatarPicker(BuildContext context) => showGameDialog<void>(
    context: context,
    builder: (dialogContext) => GameDialog(
        maxWidth: 460,
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          GameDialogHeader(
              title: l10n.commonChooseAvatar,
              icon: Icons.face_rounded,
              onClose: () => Navigator.of(dialogContext).pop()),
          const SizedBox(height: DS.spaceSm),
          Flexible(
              child: FutureBuilder<List<String>>(
                  future: PlayerAvatar.all(),
                  builder: (context, snapshot) {
                    final avatars = snapshot.data;
                    if (avatars == null) {
                      return const SizedBox(
                          height: 80,
                          child: Center(child: CircularProgressIndicator()));
                    }
                    return SingleChildScrollView(
                        child: ValueListenableBuilder<String>(
                            valueListenable: PlayerAvatar.selected,
                            builder: (context, current, _) => Wrap(
                                    alignment: WrapAlignment.center,
                                    spacing: DS.spaceMd,
                                    runSpacing: DS.spaceMd,
                                    children: [
                                      for (final asset in avatars)
                                        InkWell(
                                            customBorder: const CircleBorder(),
                                            onTap: () {
                                              PlayerAvatar.choose(asset);
                                              Navigator.of(dialogContext).pop();
                                            },
                                            child: Stack(children: [
                                              AvatarImage(asset,
                                                  size: 72,
                                                  selected: asset == current),
                                              if (asset == current)
                                                const Positioned(
                                                    right: 0,
                                                    bottom: 0,
                                                    child: _Check()),
                                            ])),
                                    ])));
                  })),
        ])));

class _Check extends StatelessWidget {
  const _Check();
  @override
  Widget build(BuildContext context) => Container(
      width: 22,
      height: 22,
      decoration: BoxDecoration(
          color: DS.goldEdge,
          shape: BoxShape.circle,
          border: Border.all(color: DS.cream, width: DS.borderStrong)),
      child: const Icon(Icons.check_rounded, size: 14, color: DS.cream));
}

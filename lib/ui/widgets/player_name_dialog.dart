import 'package:material_ui/material_ui.dart';

import '../../online/player_name.dart';
import '../design.dart';
import 'game_surfaces.dart';

/// Edit the name other players see. [firstTime] adds a "Bỏ qua" button
/// that keeps the default name.
Future<void> showPlayerNameDialog(BuildContext context,
    {bool firstTime = false}) {
  final controller = TextEditingController(text: PlayerName.current);
  Future<void> save(BuildContext dialogContext) async {
    await PlayerName.set(controller.text);
    if (dialogContext.mounted) Navigator.of(dialogContext).pop();
  }

  return showGameDialog<void>(
      context: context,
      barrierDismissible: !firstTime,
      builder: (dialogContext) => GameDialog(
          maxWidth: 440,
          scrollable: true,
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            GameDialogHeader(
                title: 'TÊN CỦA BẠN',
                icon: Icons.badge_rounded,
                onClose: () {
                  if (firstTime) PlayerName.markAsked();
                  Navigator.of(dialogContext).pop();
                }),
            TextField(
                controller: controller,
                autofocus: true,
                maxLength: PlayerName.maxLength,
                textAlign: TextAlign.center,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => save(dialogContext),
                style: const TextStyle(
                    color: DS.ink,
                    fontSize: DS.fontDisplay,
                    fontWeight: FontWeight.w800),
                decoration: InputDecoration(
                    filled: true,
                    fillColor: DS.white,
                    hintText: 'Nhập tên',
                    counterStyle: const TextStyle(color: DS.soft),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(DS.radiusMd),
                        borderSide: const BorderSide(color: DS.wood)),
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(DS.radiusMd),
                        borderSide: const BorderSide(color: DS.wood)),
                    focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(DS.radiusMd),
                        borderSide: const BorderSide(
                            color: DS.goldEdge, width: DS.borderStrong)))),
            const SizedBox(height: DS.spaceSm),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              if (firstTime) ...[
                OutlinedButton(
                    style: DS.outlined,
                    onPressed: () {
                      PlayerName.markAsked();
                      Navigator.of(dialogContext).pop();
                    },
                    child: const Text('Bỏ qua')),
                const SizedBox(width: DS.spaceSm),
              ],
              ElevatedButton(
                  style: DS.primary,
                  onPressed: () => save(dialogContext),
                  child: const Text('Lưu')),
            ]),
          ])));
}

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../../camp/player_avatar.dart';
import '../../online/cloud_save.dart';
import '../../online/game_account.dart';
import '../design.dart';
import 'avatar_picker.dart';

/// Settings → Tài khoản: Google sign-in and the cloud progress backup.
class AccountPanel extends StatefulWidget {
  const AccountPanel({super.key});

  @override
  State<AccountPanel> createState() => _AccountPanelState();
}

class _AccountPanelState extends State<AccountPanel> {
  String? _note;

  static String _time(int? ms) {
    if (ms == null) return 'chưa lưu';
    final t = DateTime.fromMillisecondsSinceEpoch(ms);
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(t.hour)}:${two(t.minute)} · ${two(t.day)}/${two(t.month)}';
  }

  Future<void> _signIn() async {
    setState(() => _note = null);
    if (!await GameAccount.instance.signIn() || !mounted) return;
    final result = await CloudSave.instance.sync();
    if (!mounted) return;
    setState(() => _note = switch (result) {
          CloudSyncResult.downloaded => 'Đã tải tiến độ từ tài khoản.',
          CloudSyncResult.uploaded => 'Đã lưu tiến độ lên tài khoản.',
          CloudSyncResult.upToDate => 'Tiến độ đã được đồng bộ.',
          _ => null,
        });
  }

  @override
  Widget build(BuildContext context) {
    final account = GameAccount.instance, save = CloudSave.instance;
    return AnimatedBuilder(
        animation: Listenable.merge([account, save, PlayerAvatar.selected]),
        builder: (context, _) {
          final busy = account.busy || save.busy;
          final message = account.error ?? save.error ?? _note;
          final Widget body;
          if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {
            body = const AccountCard(
                icon: Icons.cloud_off_rounded,
                title: 'Sắp có trên iPhone',
                lines: ['Tài khoản sẽ có trong bản cập nhật sau.']);
          } else if (!account.signedIn) {
            body = AccountCard(message: message, actions: [
              GoogleButton(
                  label: busy ? 'Đang đăng nhập…' : 'Đăng nhập bằng Google',
                  onPressed: busy ? null : _signIn),
            ]);
          } else {
            final name = account.displayName ?? 'Người chơi';
            body = AccountCard(
                avatar: PlayerAvatar.selected.value,
                onAvatarTap: () => showAvatarPicker(context),
                title: name,
                lines: [
                  if (account.email != null) account.email!,
                  if (!save.hasConflict)
                    busy
                        ? 'Đang đồng bộ…'
                        : 'Tự động lưu · lần cuối ${_time(save.savedAt)}',
                  if (save.hasConflict)
                    'Máy này và tài khoản có tiến độ khác nhau. Giữ bản nào?',
                ],
                message: message,
                actions: save.hasConflict
                    ? [
                        OutlinedButton(
                            style: DS.outlined,
                            onPressed: busy
                                ? null
                                : () => save.resolve(useCloud: false),
                            child: const Text('Máy này')),
                        ElevatedButton(
                            style: DS.primary,
                            onPressed: busy
                                ? null
                                : () => save.resolve(useCloud: true),
                            child:
                                Text('Tài khoản (${_time(save.conflictAt)})')),
                      ]
                    : [
                        OutlinedButton.icon(
                            style: DS.outlined,
                            onPressed: busy ? null : account.signOut,
                            icon: const Icon(Icons.logout_rounded, size: 18),
                            label: const Text('Đăng xuất')),
                      ]);
          }
          // Never overflow: short screens scroll instead.
          return LayoutBuilder(
              builder: (context, box) => SingleChildScrollView(
                  child: ConstrainedBox(
                      constraints: BoxConstraints(minHeight: box.maxHeight),
                      child: Center(child: body))));
        });
  }
}

/// Avatar or icon on the left; title, info lines and buttons on the right.
class AccountCard extends StatelessWidget {
  const AccountCard(
      {super.key,
      this.title,
      this.icon,
      this.avatar,
      this.onAvatarTap,
      this.lines = const [],
      this.actions = const [],
      this.message});

  final String? title;
  final IconData? icon;
  final String? avatar, message;
  final VoidCallback? onAvatarTap;
  final List<String> lines;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final Widget? badge = icon != null
        ? Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
                color: DS.gold.withValues(alpha: .35),
                shape: BoxShape.circle,
                border: Border.all(color: DS.goldEdge, width: 2)),
            child: Icon(icon, size: 30, color: DS.goldEdge))
        : avatar == null
            ? null
            : Tooltip(
                message: 'Đổi avatar',
                child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: onAvatarTap,
                    child: Stack(clipBehavior: Clip.none, children: [
                      AvatarImage(avatar!),
                      // Small pencil: the avatar can be tapped.
                      Positioned(
                          right: -2,
                          bottom: -2,
                          child: Container(
                              width: 22,
                              height: 22,
                              decoration: BoxDecoration(
                                  color: DS.gold,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color: DS.goldEdge, width: 1.5)),
                              child: const Icon(Icons.edit_rounded,
                                  size: 12, color: DS.ink))),
                    ])));
    const caption = TextStyle(
        color: DS.soft, fontSize: DS.fontCaption, fontWeight: FontWeight.w700);
    // Everything stacked and centred.
    return Column(mainAxisSize: MainAxisSize.min, children: [
      if (badge != null) ...[badge, const SizedBox(height: DS.spaceXs)],
      if (title != null)
        Text(title!,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: const TextStyle(
                color: DS.ink, fontSize: 16, fontWeight: FontWeight.w900)),
      for (final line in lines)
        Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text(line,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: caption)),
      if (actions.isNotEmpty) ...[
        if (badge != null || title != null || lines.isNotEmpty)
          const SizedBox(height: DS.spaceSm),
        Wrap(
            alignment: WrapAlignment.center,
            spacing: DS.spaceSm,
            runSpacing: DS.spaceXs,
            children: actions),
      ],
      if (message != null) ...[
        const SizedBox(height: DS.spaceXs),
        Text(message!,
            maxLines: 2,
            textAlign: TextAlign.center,
            style: caption.copyWith(color: const Color(0xFFB4502C))),
      ],
    ]);
  }
}

/// White "Sign in with Google" style button with a multicolour G.
class GoogleButton extends StatelessWidget {
  const GoogleButton({super.key, required this.label, this.onPressed});
  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => ElevatedButton(
      style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: const Color(0xFF1F1F1F),
          disabledBackgroundColor: const Color(0xFFF1F1F1),
          elevation: 1,
          padding: const EdgeInsets.fromLTRB(12, 8, 16, 8),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(DS.radiusControl),
              side: const BorderSide(color: Color(0xFFDADCE0)))),
      onPressed: onPressed,
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        const SizedBox.square(
            dimension: 18, child: CustomPaint(painter: _GoogleGPainter())),
        const SizedBox(width: 10),
        Text(label,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800)),
      ]));
}

class _GoogleGPainter extends CustomPainter {
  const _GoogleGPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width, stroke = s * .2;
    final rect = Rect.fromLTWH(stroke / 2, stroke / 2, s - stroke, s - stroke);
    Paint p(Color c) => Paint()
      ..color = c
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke;
    const deg = 3.14159265 / 180;
    canvas.drawArc(
        rect, -40 * deg, -100 * deg, false, p(const Color(0xFFEA4335)));
    canvas.drawArc(
        rect, -140 * deg, -90 * deg, false, p(const Color(0xFFFBBC05)));
    canvas.drawArc(
        rect, 130 * deg, -100 * deg, false, p(const Color(0xFF34A853)));
    canvas.drawArc(
        rect, 30 * deg, -30 * deg, false, p(const Color(0xFF4285F4)));
    canvas.drawRect(Rect.fromLTWH(s / 2, s / 2 - stroke / 2, s / 2, stroke),
        Paint()..color = const Color(0xFF4285F4));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

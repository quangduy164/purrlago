import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../../camp/player_avatar.dart';
import '../../online/cloud_save.dart';
import '../../online/game_account.dart';
import '../../online/player_name.dart';
import '../design.dart';
import 'avatar_picker.dart';
import 'player_name_dialog.dart';
import '../../l10n/app_language.dart';

/// Settings → Tài khoản: Google sign-in and the cloud progress backup.
class AccountPanel extends StatefulWidget {
  const AccountPanel({super.key});

  @override
  State<AccountPanel> createState() => _AccountPanelState();
}

class _AccountPanelState extends State<AccountPanel> {
  String? _note;

  static String _time(int? ms) {
    if (ms == null) return l10n.commonNotYet;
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
          CloudSyncResult.downloaded => l10n.commonProgressLoadedFromYourAccount,
          CloudSyncResult.uploaded => l10n.commonProgressSavedToYourAccount,
          CloudSyncResult.upToDate => l10n.commonProgressIsInSync,
          _ => null,
        });
  }

  @override
  Widget build(BuildContext context) {
    final account = GameAccount.instance, save = CloudSave.instance;
    return AnimatedBuilder(
        animation: Listenable.merge(
            [account, save, PlayerAvatar.selected, PlayerName.revision]),
        builder: (context, _) {
          final busy = account.busy || save.busy;
          final message = account.error ?? save.error ?? _note;
          final Widget body;
          if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {
            body = AccountCard(
                icon: Icons.cloud_off_rounded,
                title: l10n.commonComingSoonOnIphone,
                lines: [l10n.commonAccountComingLater]);
          } else if (!account.signedIn) {
            // Guests can already pick a name and avatar; Google only adds
            // the cloud backup.
            body = AccountCard(
                avatar: PlayerAvatar.selected.value,
                onAvatarTap: () => showAvatarPicker(context),
                title: PlayerName.current,
                onTitleTap: () => showPlayerNameDialog(context),
                message: message,
                actions: [
                  GoogleButton(
                      label: busy
                          ? l10n.commonSigningIn
                          : l10n.commonSignInWithGoogle,
                      onPressed: busy ? null : _signIn),
                ]);
          } else {
            final name = PlayerName.current;
            body = AccountCard(
                onTitleTap: () => showPlayerNameDialog(context),
                avatar: PlayerAvatar.selected.value,
                onAvatarTap: () => showAvatarPicker(context),
                title: name,
                lines: [
                  if (account.email != null) account.email!,
                  if (!save.hasConflict)
                    busy
                        ? l10n.commonSyncing
                        : l10n.commonAutoSaved(_time(save.savedAt)),
                  if (save.hasConflict)
                    l10n.commonSaveConflict,
                ],
                message: message,
                actions: save.hasConflict
                    ? [
                        OutlinedButton(
                            style: DS.outlined,
                            onPressed: busy
                                ? null
                                : () => save.resolve(useCloud: false),
                            child: Text(l10n.commonThisDevice)),
                        ElevatedButton(
                            style: DS.primary,
                            onPressed: busy
                                ? null
                                : () => save.resolve(useCloud: true),
                            child: Text(l10n.commonAccountWithTime(_time(save.conflictAt)))),
                      ]
                    : [
                        OutlinedButton.icon(
                            style: DS.outlined,
                            onPressed: busy ? null : account.signOut,
                            icon: const Icon(Icons.logout_rounded, size: 18),
                            label: Text(l10n.commonSignOut)),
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
      this.onTitleTap,
      this.lines = const [],
      this.actions = const [],
      this.message});

  final String? title;
  final IconData? icon;
  final String? avatar, message;
  final VoidCallback? onAvatarTap, onTitleTap;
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
                border: Border.all(color: DS.goldEdge, width: DS.borderStrong)),
            child: Icon(icon, size: 30, color: DS.goldEdge))
        : avatar == null
            ? null
            : _EditableAvatar(asset: avatar!, onTap: onAvatarTap);
    const caption = TextStyle(
        color: DS.soft, fontSize: DS.fontCaption, fontWeight: FontWeight.w700);
    final nameRow = title == null
        ? null
        : onTitleTap == null
            ? Text(title!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                    color: DS.ink,
                    fontSize: DS.fontTitle,
                    fontWeight: FontWeight.w900))
            : _NameButton(name: title!, onTap: onTitleTap!);
    final messageText = message == null
        ? null
        : Text(message!,
            maxLines: 2,
            textAlign: TextAlign.center,
            style: caption.copyWith(color: DS.alert));
    // Profile: avatar and name on one row (info lines under the name), the
    // buttons centred below.
    if (badge != null && nameRow != null) {
      return Column(mainAxisSize: MainAxisSize.min, children: [
        Row(mainAxisSize: MainAxisSize.min, children: [
          badge,
          const SizedBox(width: DS.spaceMd),
          Flexible(
              child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                nameRow,
                for (final line in lines)
                  Padding(
                      padding: const EdgeInsets.only(
                          top: DS.spaceXs, left: DS.spaceXs),
                      child: Text(line,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: caption)),
              ])),
        ]),
        if (actions.isNotEmpty) ...[
          const SizedBox(height: DS.spaceMd),
          Wrap(
              alignment: WrapAlignment.center,
              spacing: DS.spaceSm,
              runSpacing: DS.spaceXs,
              children: actions),
        ],
        if (messageText != null) ...[
          const SizedBox(height: DS.spaceXs),
          messageText,
        ],
      ]);
    } // Icon-only notices: stacked and centred.
    return Column(mainAxisSize: MainAxisSize.min, children: [
      if (badge != null) ...[badge, const SizedBox(height: DS.spaceSm)],
      if (nameRow != null) nameRow,
      for (final line in lines)
        Padding(
            padding: const EdgeInsets.only(top: DS.space2),
            child: Text(line,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: caption)),
      if (actions.isNotEmpty) ...[
        const SizedBox(height: DS.spaceSm),
        Wrap(
            alignment: WrapAlignment.center,
            spacing: DS.spaceSm,
            runSpacing: DS.spaceXs,
            children: actions),
      ],
      if (messageText != null) ...[
        const SizedBox(height: DS.spaceXs),
        messageText,
      ],
    ]);
  }
}

/// Avatar with a clear "change" badge; the whole circle (and badge) is one
/// large tap target.
class _EditableAvatar extends StatelessWidget {
  const _EditableAvatar({required this.asset, this.onTap});
  final String asset;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Semantics(
      button: true,
      label: l10n.commonChangeAvatar,
      child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: SizedBox(
              width: 84,
              height: 80,
              child: Stack(alignment: Alignment.center, children: [
                AvatarImage(asset, size: 72),
                Positioned(
                    right: 2,
                    bottom: 0,
                    child: Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                            color: DS.gold,
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: DS.cream, width: DS.borderStrong),
                            boxShadow: const [
                              BoxShadow(
                                  color: DS.shadowSoft,
                                  blurRadius: 3,
                                  offset: Offset(0, 1))
                            ]),
                        child: const Icon(Icons.photo_camera_rounded,
                            size: 16, color: DS.ink))),
              ]))));
}

/// The player's name as a pill button: name + pencil, easy to hit.
class _NameButton extends StatelessWidget {
  const _NameButton({required this.name, required this.onTap});
  final String name;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 42, maxWidth: 260),
      child: Material(
          color: DS.white,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(DS.radiusPill),
              side: const BorderSide(color: DS.wood, width: DS.borderMd)),
          child: InkWell(
              customBorder: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(DS.radiusPill)),
              onTap: onTap,
              child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                      DS.spaceLg, DS.space6, DS.space6, DS.space6),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Flexible(
                        child: Text(name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                color: DS.ink,
                                fontSize: DS.fontTitle,
                                fontWeight: FontWeight.w900))),
                    const SizedBox(width: DS.spaceSm),
                    Container(
                        width: 30,
                        height: 30,
                        decoration: const BoxDecoration(
                            color: DS.gold, shape: BoxShape.circle),
                        child: const Icon(Icons.edit_rounded,
                            size: 16, color: DS.ink)),
                  ])))));
}

/// White "Sign in with Google" style button with a multicolour G.
class GoogleButton extends StatelessWidget {
  const GoogleButton({super.key, required this.label, this.onPressed});
  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => ElevatedButton(
      style: ElevatedButton.styleFrom(
          backgroundColor: DS.white,
          foregroundColor: const Color(0xFF1F1F1F), // brand colour (Google)
          disabledBackgroundColor:
              const Color(0xFFF1F1F1), // brand colour (Google)
          elevation: 1,
          padding: const EdgeInsets.fromLTRB(
              DS.spaceMd, DS.spaceSm, DS.spaceLg, DS.spaceSm),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(DS.radiusMd),
              side: const BorderSide(
                  color: Color(0xFFDADCE0)))), // brand colour (Google)
      onPressed: onPressed,
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        const SizedBox.square(
            dimension: 18, child: CustomPaint(painter: _GoogleGPainter())),
        const SizedBox(width: DS.spaceSm),
        Text(label,
            style: const TextStyle(
                fontSize: DS.fontHeading, fontWeight: FontWeight.w800)),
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

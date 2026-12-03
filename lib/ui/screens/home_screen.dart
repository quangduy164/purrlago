import 'dart:async';

import '../design.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';
import '../../audio/game_audio.dart';
import '../widgets/audio_settings_button.dart';

import '../../camp/camp_state.dart';
import '../../levels/levels.dart';
import '../../online/fishing_invite.dart';
import '../../online/cloud_save.dart';
import '../../online/game_analytics.dart';
import '../widgets/account_panel.dart';
import '../widgets/game_surfaces.dart';
import 'camp_screen.dart';
import 'fishing_screen.dart';
import 'game_screen.dart';
import 'level_select_screen.dart';
import 'adventure_screen.dart';
import 'herd_screen.dart';
import '../widgets/game_logo.dart';
import '../widgets/home_background_painter.dart';
import '../widgets/mode_icon.dart';
import '../widgets/game_pressable.dart';
import '../../l10n/app_language.dart';

const _ink = DS.ink;
const _cream = DS.cream;

final homeRouteObserver = RouteObserver<PageRoute<dynamic>>();

/// Home: logo and the main "play" action on the left, every other mode as a
/// labelled colour tile on the right.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with RouteAware {
  bool _exiting = false;

  bool _conflictShown = false;

  /// A cloud save may replace progress (refresh) or need the player's choice.
  void _cloudChanged() {
    if (!mounted) return;
    setState(() {});
    final save = CloudSave.instance;
    if (!save.hasConflict) {
      _conflictShown = false;
      return;
    }
    if (_conflictShown || ModalRoute.of(context)?.isCurrent != true) return;
    _conflictShown = true;
    unawaited(showGameDialog<void>(
        context: context,
        builder: (dialogContext) => GameDialog(
                child: Column(mainAxisSize: MainAxisSize.min, children: [
              GameDialogHeader(
                  title: l10n.commonProgress,
                  icon: Icons.cloud_sync_rounded,
                  onClose: () => Navigator.of(dialogContext).pop()),
              const Flexible(
                  child: SizedBox(height: 200, child: AccountPanel())),
            ]))));
  }

  @override
  void initState() {
    super.initState();
    CloudSave.instance.addListener(_cloudChanged);
    // Opened from an invite link: go straight to fishing.
    if (FishingInvite.pending) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) unawaited(_open(const FishingScreen(), 'fishing'));
      });
    }
  }

  Future<void> _exit() async {
    if (kIsWeb || _exiting) return;
    _exiting = true;
    await GameAudio.instance.stopForExit();
    if (mounted) await SystemNavigator.pop();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route is PageRoute<dynamic>) homeRouteObserver.subscribe(this, route);
  }

  @override
  void didPush() => GameAudio.instance.setHomeActive(true);

  @override
  void didPopNext() => GameAudio.instance.setHomeActive(true);

  @override
  void didPushNext() => GameAudio.instance.setHomeActive(false);

  @override
  void didPop() => GameAudio.instance.setHomeActive(false);

  @override
  void dispose() {
    CloudSave.instance.removeListener(_cloudChanged);
    homeRouteObserver.unsubscribe(this);
    GameAudio.instance.setHomeActive(false);
    super.dispose();
  }

  Future<void> _nightShiftLocked() async {
    final goToLevels = await showGameDialog<bool>(
      context: context,
      builder: (dialogContext) => GameDialog(
        maxWidth: 340,
        padding: const EdgeInsets.all(DS.spaceMd),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          GameDialogHeader(
            title: l10n.commonNightShiftIsLocked,
            icon: Icons.lock_rounded,
            onClose: () => Navigator.of(dialogContext).pop(false),
          ),
          const SizedBox(height: DS.spaceSm),
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: DS.selectedFill,
              shape: BoxShape.circle,
              border: Border.all(color: DS.goldEdge, width: DS.borderStrong),
            ),
            child: const Icon(Icons.lock_rounded, size: 26, color: DS.goldEdge),
          ),
          const SizedBox(height: DS.spaceSm),
          Text(l10n.commonNightShiftUnlockHint,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  color: DS.ink,
                  fontSize: DS.fontBody,
                  fontWeight: FontWeight.w700)),
          const SizedBox(height: DS.spaceMd),
          Row(children: [
            Expanded(
              child: GamePressable(
                height: 34,
                color: DS.cream,
                shade: DS.wood,
                onPressed: () => Navigator.of(dialogContext).pop(false),
                child: Text(l10n.commonLater,
                    style: const TextStyle(
                        color: DS.ink,
                        fontSize: DS.fontButton,
                        fontWeight: FontWeight.w900)),
              ),
            ),
            const SizedBox(width: DS.spaceSm),
            Expanded(
              flex: 2,
              child: GamePressable(
                height: 34,
                color: DS.gold,
                shade: DS.goldEdge,
                onPressed: () => Navigator.of(dialogContext).pop(true),
                child: Text(l10n.commonGoToLevels,
                    style: const TextStyle(
                        color: DS.ink,
                        fontSize: DS.fontButton,
                        fontWeight: FontWeight.w900)),
              ),
            ),
          ]),
        ]),
      ),
    );
    if (goToLevels == true && mounted) {
      await _open(const LevelSelectScreen(focusChapter: nightShiftChapter),
          'rescue_levels');
    }
  }

  Future<void> _open(Widget screen, String mode) async {
    unawaited(GameAnalytics.modeStart(mode));
    final started = DateTime.now();
    await Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => screen));
    unawaited(GameAnalytics.modeEnd(mode, DateTime.now().difference(started)));
    unawaited(CloudSave.instance.backup());
    // Records such as the night-shift best show on the mode tiles.
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) => PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) unawaited(_exit());
        },
        child: Scaffold(
          body: Stack(
            fit: StackFit.expand,
            children: [
              const RepaintBoundary(
                  child: CustomPaint(painter: HomeBackgroundPainter())),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(DS.spaceLg),
                  child: Center(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: SizedBox(
                        width: 820,
                        height: 340,
                        child: Row(
                          children: [
                            Expanded(child: _hero()),
                            const SizedBox(width: DS.spaceXl),
                            _modeGrid(),
                            const SizedBox(width: DS.spaceXl),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const Positioned(
                left: 12,
                bottom: 10,
                child: SafeArea(child: AudioSettingsButton()),
              ),
            ],
          ),
        ),
      );

  Widget _hero() => Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const GameLogo(),
          const SizedBox(height: DS.spaceXl),
          GamePressable(
            width: 240,
            height: 52,
            color: DS.gold,
            shade: DS.label,
            // Continue from the first level not yet won.
            onPressed: () => _open(
                GameScreen(level: continueLevel(CampState.instance.levelStars)),
                'rescue'),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.play_arrow_rounded, size: 28, color: _ink),
                const SizedBox(width: DS.spaceXs),
                Text(l10n.commonStart,
                    style: const TextStyle(
                        color: _ink,
                        fontSize: DS.fontDisplay,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 2)),
              ],
            ),
          ),
          const SizedBox(height: DS.spaceMd),
          GamePressable(
            width: 148,
            height: 42,
            color: _cream,
            shade: DS.wood,
            onPressed: () => _open(const LevelSelectScreen(), 'rescue_levels'),
            child: _Label(Icons.grid_view_rounded, l10n.commonLevels),
          ),
        ],
      );

  Widget _modeGrid() => SizedBox(
        width: 348,
        child: Wrap(
          // The odd last tile (Trại mèo) sits centred under the pair above.
          alignment: WrapAlignment.center,
          spacing: 12,
          runSpacing: 12,
          children: [
            _ModeTile(
              title: l10n.commonFishing,
              icon: ModeIconKind.fishing,
              color: DS.modeFishing,
              onPressed: () => _open(const FishingScreen(), 'fishing'),
            ),
            _ModeTile(
              title: l10n.commonCatAdventure,
              icon: ModeIconKind.adventure,
              color: DS.modeAdventure,
              onPressed: () => _open(const AdventureScreen(), 'adventure'),
            ),
            _ModeTile(
              title: l10n.commonLeadHerd,
              icon: ModeIconKind.herd,
              color: DS.modeHerd,
              onPressed: () => _open(const HerdScreen(), 'herd'),
            ),
            _ModeTile(
              title: l10n.commonNightShift,
              icon: ModeIconKind.nightShift,
              color: DS.modeNightShift,
              locked: !nightShiftUnlocked(CampState.instance.levelStars,
                  bestNight: CampState.instance.bestNight),
              onPressed: nightShiftUnlocked(CampState.instance.levelStars,
                      bestNight: CampState.instance.bestNight)
                  ? () => _open(
                      const GameScreen(level: infiniteLevel), 'night_shift')
                  : _nightShiftLocked,
            ),
            _ModeTile(
              title: l10n.commonCatCamp,
              icon: ModeIconKind.camp,
              color: DS.modeCamp,
              onPressed: () => _open(const CampScreen(), 'camp'),
            ),
          ],
        ),
      );
}

class _Label extends StatelessWidget {
  const _Label(this.icon, this.text);
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 18, color: _ink),
          const SizedBox(width: DS.spaceXs),
          Text(text,
              style: const TextStyle(
                  color: _ink,
                  fontSize: DS.fontButton,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1)),
        ],
      );
}

/// Solid colour tile: the icon and title share one centered visual block.
class _ModeTile extends StatelessWidget {
  const _ModeTile({
    required this.title,
    required this.icon,
    required this.color,
    required this.onPressed,
    this.locked = false,
  });
  final String title;
  final ModeIconKind icon;
  final Color color;
  final VoidCallback onPressed;
  final bool locked;

  @override
  Widget build(BuildContext context) => GamePressable(
        width: 168,
        height: 88,
        color: color,
        shade: Color.lerp(color, DS.black, .35)!,
        onPressed: onPressed,
        child: Padding(
          padding: const EdgeInsets.symmetric(
              horizontal: DS.spaceSm, vertical: DS.spaceSm),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Stack(clipBehavior: Clip.none, children: [
                ModeIcon(kind: icon, size: 30, onColor: true),
                if (locked)
                  const Positioned(
                      right: -10,
                      bottom: -5,
                      child:
                          Icon(Icons.lock_rounded, size: 17, color: DS.white)),
              ]),
              const SizedBox(height: DS.spaceXs),
              Text(title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      color: DS.white,
                      fontSize: DS.fontButton,
                      fontWeight: FontWeight.w900,
                      letterSpacing: .2)),
              if (locked)
                Text(l10n.commonChapter5,
                    style: const TextStyle(
                        color: DS.white,
                        fontSize: DS.fontMicro,
                        fontWeight: FontWeight.w800,
                        letterSpacing: .8)),
            ],
          ),
        ),
      );
}

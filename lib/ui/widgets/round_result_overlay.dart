import 'game_pressable.dart';
import 'dart:math' as math;
import 'dart:ui' as ui;
import 'package:material_ui/material_ui.dart';
import '../design.dart';
import 'game_glyphs.dart';
import '../../game/components/hud_component.dart';
import '../../game/purrlago_game.dart';
import '../../game/constants.dart';
import '../../levels/levels.dart';
import '../../camp/camp_state.dart';
import 'silver_token_icon.dart';
import 'coin_icon.dart';
import '../../l10n/app_language.dart';

/// End-of-round card: cat portrait, headline, one star per mission with
/// its label underneath, and the next actions.
class RoundResultOverlay extends StatefulWidget {
  const RoundResultOverlay(
      {super.key, required this.game, required this.onHome, this.nextLabel});
  final PurrlagoGame game;
  final VoidCallback onHome;
  final String? nextLabel;

  @override
  State<RoundResultOverlay> createState() => _RoundResultOverlayState();
}

class _RoundResultOverlayState extends State<RoundResultOverlay>
    with TickerProviderStateMixin {
  AnimationController? _sprite;
  AnimationController? _reveal;
  late final ui.Image _portrait;
  late final int _frameCount;

  PurrlagoGame get _game => widget.game;
  bool get _won => _game.roundStatus == RoundStatus.won;
  bool get _scored =>
      _won && !_game.level.isInfinite && !_game.level.isTutorial;

  @override
  void initState() {
    super.initState();
    if (!_won) return;
    final type = _game.level.bossType ?? _game.level.catTypes.first;
    final folder = '${type[0].toUpperCase()}${type.substring(1)}';
    _portrait = _game.images
        .fromCache('Cat/$folder/cat-$type-${_won ? 'celebrate' : 'idle'}.webp');
    _frameCount = _portrait.width ~/ _portrait.height;
    _sprite = AnimationController(
        vsync: this,
        duration: Duration(
            milliseconds: (_frameCount * animationStepTime * 1000).round()))
      ..repeat();
    _reveal = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1400))
      ..forward();
  }

  @override
  void dispose() {
    _sprite?.dispose();
    _reveal?.dispose();
    super.dispose();
  }

  String get _header {
    final level = _game.level;
    if (level.isInfinite) return l10n.commonNightShift;
    if (level.isTutorial) return l10n.campPracticeLevel;
    return l10n.campLevelTitle(
        levelNumber(level) ?? '', level.name.toUpperCase());
  }

  String get _title {
    if (_game.level.isInfinite) return _game.lostReason;
    if (!_won) return _game.lostReason;
    return _game.level.isTutorial ? l10n.campWellDone : l10n.campHomeSafe;
  }

  String get _subtitle {
    final level = _game.level;
    final rescued = _game.rescued;
    final run = _game.night?.run;
    if (run != null) {
      final camp = CampState.instance;
      final record = _game.night!.newRecord
          ? l10n.commonNewRecord
          : l10n.commonBestNightCats(camp.bestNight, camp.bestNightCats);
      return l10n.campNightRunSummary(
          run.night,
          run.totalRescued,
          run.earnedMoonlight,
          run.relics.length,
          run.silver,
          run.coins,
          record);
    }
    if (level.isTutorial) return l10n.campYouAlreadyKnowHowTo;
    if (_won) return l10n.campRescueCatsCoins(rescued, rescued * 5);
    return l10n.campRescuedCatsTryAgain(rescued, level.catTypes.length);
  }

  @override
  Widget build(BuildContext context) {
    if (!_won) return _lossScreen(context);
    final next = _won && _game.onNextLevel != null;
    return BlockSemantics(
      child: Stack(fit: StackFit.expand, children: [
        const ModalBarrier(dismissible: false, color: DS.scrim),
        SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(DS.spaceLg),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: .9, end: 1),
                  duration: DS.overlayDuration,
                  curve: Curves.easeOutBack,
                  builder: (context, scale, child) =>
                      Transform.scale(scale: scale, child: child),
                  child: Material(
                    color: Colors.transparent,
                    child: Stack(clipBehavior: Clip.none, children: [
                      Container(
                        width: 470,
                        padding: const EdgeInsets.fromLTRB(
                            DS.spaceLg, DS.spaceXl, DS.spaceLg, DS.spaceLg),
                        decoration: DS.card.copyWith(color: DS.cream),
                        child:
                            Column(mainAxisSize: MainAxisSize.min, children: [
                          Row(children: [
                            _Portrait(
                                image: _portrait,
                                frames: _frameCount,
                                animation: _sprite!,
                                won: _won),
                            const SizedBox(width: DS.spaceLg),
                            Expanded(
                              child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Semantics(
                                      liveRegion: true,
                                      child: Text(_title,
                                          style: TextStyle(
                                              fontSize: DS.fontTitle,
                                              height: 1.1,
                                              fontWeight: FontWeight.w900,
                                              color:
                                                  _won ? DS.ink : DS.danger)),
                                    ),
                                    const SizedBox(height: DS.spaceXs),
                                    Text(_subtitle,
                                        style: const TextStyle(
                                            fontSize: DS.fontBody,
                                            fontWeight: FontWeight.w700,
                                            color: DS.soft)),
                                  ]),
                            ),
                          ]),
                          if (_scored) ...[
                            const SizedBox(height: DS.spaceMd),
                            _StarRow(game: _game, reveal: _reveal!),
                          ],
                          const SizedBox(height: DS.spaceMd),
                          Row(children: [
                            _ActionButton(
                                tooltip: l10n.campBackToLevels,
                                icon: Icons.home_rounded,
                                glyph: GameGlyph.home,
                                onPressed: widget.onHome),
                            const SizedBox(width: DS.spaceSm),
                            if (next) ...[
                              _ActionButton(
                                  tooltip: l10n.commonPlayAgain,
                                  icon: Icons.replay_rounded,
                                  onPressed: _game.restartRound),
                              const SizedBox(width: DS.spaceSm),
                            ],
                            Expanded(
                              child: _ActionButton(
                                  tooltip: next
                                      ? widget.nextLabel ?? l10n.campNextLevel
                                      : l10n.commonPlayAgain,
                                  icon: next
                                      ? Icons.arrow_forward_rounded
                                      : Icons.replay_rounded,
                                  label: next
                                      ? widget.nextLabel ?? l10n.campNextLevel
                                      : l10n.commonPlayAgainCaps,
                                  primary: true,
                                  onPressed: next
                                      ? _game.onNextLevel!
                                      : _game.restartRound),
                            ),
                          ]),
                        ]),
                      ),
                      Positioned(
                        top: -14,
                        left: 0,
                        right: 0,
                        child: Center(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: DS.spaceLg, vertical: DS.spaceXs),
                            decoration: BoxDecoration(
                                color: DS.gold,
                                borderRadius:
                                    BorderRadius.circular(DS.radiusMd),
                                border: Border.all(
                                    color: DS.goldEdge, width: DS.borderStrong),
                                boxShadow: const [
                                  BoxShadow(
                                      color: DS.overlayLight,
                                      blurRadius: 4,
                                      offset: Offset(0, 2))
                                ]),
                            child: Text(_header,
                                style: const TextStyle(
                                    color: DS.ink,
                                    fontSize: DS.fontCaption,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: 1)),
                          ),
                        ),
                      ),
                    ]),
                  ),
                ),
              ),
            ),
          ),
        ),
      ]),
    );
  }

  String get _lossHeading {
    final reason = _game.lostReason;
    if (reason.contains(l10n.campDaybreak)) return l10n.campDawnHasCome;
    if (reason.contains(l10n.campTimeUp)) return l10n.campOutOfTime;
    if (reason.contains(l10n.campOutOfFish)) return l10n.campOutOfBaitFish;
    if (reason.contains(l10n.campEscaped) || reason.contains(l10n.campHid)) {
      return l10n.campCatRanAway;
    }
    return reason;
  }

  Widget _lossScreen(BuildContext context) {
    final run = _game.night?.run;
    final night = run != null;
    return BlockSemantics(
      child: Stack(fit: StackFit.expand, children: [
        const ModalBarrier(dismissible: false, color: DS.barrierNight),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(DS.spaceLg),
            child: Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Material(
                  color: DS.cream,
                  elevation: 10,
                  shadowColor: DS.blackSoft,
                  borderRadius: BorderRadius.circular(DS.radiusLg),
                  child: Container(
                    width: 440,
                    padding: const EdgeInsets.all(DS.spaceXl),
                    child: Column(mainAxisSize: MainAxisSize.min, children: [
                      Text(_header,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: DS.captionText.copyWith(
                              letterSpacing: 1, fontWeight: FontWeight.w800)),
                      const SizedBox(height: DS.spaceSm),
                      Semantics(
                          liveRegion: true,
                          child: Text(_lossHeading,
                              textAlign: TextAlign.center,
                              style: DS.displayText.copyWith(
                                  fontSize: DS.fontLarge, height: 1.15))),
                      const SizedBox(height: DS.spaceLg),
                      Row(children: [
                        if (night) ...[
                          _resultStat(Icons.nights_stay_rounded, '${run.night}',
                              l10n.campNightsReached),
                          const SizedBox(width: DS.spaceSm),
                        ],
                        _resultStat(
                            Icons.pets_rounded,
                            night
                                ? '${run.totalRescued}'
                                : '${_game.rescued}/${_game.hud.totalCats}',
                            l10n.campCatsRescued),
                        const SizedBox(width: DS.spaceSm),
                        _resultStat(
                            night ? null : Icons.toll_rounded, // coin
                            night
                                ? '${run.earnedMoonlight}'
                                : '${_game.level.isTutorial ? 0 : _game.rescued * 5}',
                            night ? l10n.campMoonlight : l10n.campCoinsEarned),
                      ]),
                      if (night) ...[
                        const SizedBox(height: DS.spaceSm),
                        Text(l10n.campBonusCoins(run.coins),
                            style: DS.captionText
                                .copyWith(fontWeight: FontWeight.w800)),
                      ],
                      if (night && _game.night!.newRecord) ...[
                        const SizedBox(height: DS.spaceSm),
                        Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.star_rounded,
                                  color: DS.goldEdge, size: 15),
                              const SizedBox(width: DS.spaceXs),
                              Text(l10n.campNewRecord,
                                  style: const TextStyle(
                                      color: DS.goldEdge,
                                      fontSize: DS.fontCaption,
                                      fontWeight: FontWeight.w900)),
                            ]),
                      ],
                      const SizedBox(height: DS.spaceLg),
                      Row(children: [
                        Expanded(
                            child: _ActionButton(
                                tooltip: l10n.campBackToHome,
                                icon: Icons.home_rounded,
                                label: l10n.campHome,
                                onPressed: widget.onHome)),
                        const SizedBox(width: DS.spaceSm),
                        Expanded(
                            child: _ActionButton(
                                tooltip: l10n.commonPlayAgain,
                                icon: Icons.replay_rounded,
                                label: l10n.commonPlayAgainCaps,
                                primary: true,
                                onPressed: _game.restartRound)),
                      ]),
                    ]),
                  ),
                ),
              ),
            ),
          ),
        ),
      ]),
    );
  }

  Widget _resultStat(IconData? icon, String value, String label) => Expanded(
        child: Container(
          padding: const EdgeInsets.symmetric(
              horizontal: DS.spaceSm, vertical: DS.spaceSm),
          decoration: BoxDecoration(
              color: DS.surfaceRaised,
              borderRadius: BorderRadius.circular(DS.radiusMd),
              border: Border.all(color: DS.borderSoft)),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              if (icon == null)
                const SilverTokenIcon(size: 21)
              else if (icon == Icons.toll_rounded)
                const CoinIcon(size: 21)
              else
                Icon(icon, size: 19, color: DS.soft),
              const SizedBox(width: DS.spaceXs),
              Expanded(
                  child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text(value,
                          style: DS.displayText
                              .copyWith(fontSize: DS.fontLarge)))),
            ]),
            const SizedBox(height: DS.spaceXs),
            Text(label,
                maxLines: 1,
                style: DS.microText
                    .copyWith(fontSize: DS.fontMicro, letterSpacing: .2)),
          ]),
        ),
      );
}

/// Round avatar with the cat's celebrate (won) or idle (lost) animation.
class _Portrait extends StatelessWidget {
  const _Portrait(
      {required this.image,
      required this.frames,
      required this.animation,
      required this.won});
  final ui.Image image;
  final int frames;
  final Animation<double> animation;
  final bool won;

  @override
  Widget build(BuildContext context) => Container(
        width: 96,
        height: 96,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
              colors: won
                  ? const [DS.selectedFill, DS.goldLight]
                  : const [DS.surfaceMuted, DS.mutedFill]),
          border: Border.all(color: DS.wood, width: DS.borderStrong),
        ),
        child: AnimatedBuilder(
          animation: animation,
          builder: (context, _) => CustomPaint(
            painter: _ResultCat(image,
                math.min(frames - 1, (animation.value * frames).floor())),
          ),
        ),
      );
}

/// Three medals: "finished" plus one per level goal, popping in one by one.
class _StarRow extends StatelessWidget {
  const _StarRow({required this.game, required this.reveal});
  final PurrlagoGame game;
  final Animation<double> reveal;

  @override
  Widget build(BuildContext context) {
    final entries = [
      (l10n.campLevelComplete, true),
      for (final goal in game.level.goals) (goal.label, goal.met(game.stats)),
    ];
    return Container(
      padding: const EdgeInsets.symmetric(
          vertical: DS.spaceSm, horizontal: DS.spaceXs),
      decoration: BoxDecoration(
          color: DS.surfaceRaised,
          borderRadius: BorderRadius.circular(DS.radiusLg),
          border: Border.all(color: DS.borderMedium, width: DS.borderMd)),
      child: Row(children: [
        for (var i = 0; i < entries.length; i++)
          Expanded(
            child: AnimatedBuilder(
              animation: reveal,
              builder: (context, _) {
                final start = .1 + i * .22;
                final t = ((reveal.value - start) / .35).clamp(0.0, 1.0);
                final earned = entries[i].$2;
                final scale = earned ? Curves.elasticOut.transform(t) : t;
                return Column(children: [
                  Transform.scale(
                    scale: .4 + scale * .6,
                    child: Opacity(
                      opacity: t,
                      child: Icon(Icons.star_rounded,
                          size: 40,
                          color: earned ? DS.star : DS.inkFaint,
                          shadows: earned
                              ? const [
                                  Shadow(
                                      color: DS.goldEdge, offset: Offset(0, 2))
                                ]
                              : null),
                    ),
                  ),
                  const SizedBox(height: DS.space2),
                  Text(entries[i].$1,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      style: TextStyle(
                          fontSize: DS.fontCaption,
                          height: 1.15,
                          fontWeight: FontWeight.w800,
                          color: earned ? DS.ink : DS.mutedText)),
                ]);
              },
            ),
          ),
      ]),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton(
      {required this.tooltip,
      required this.icon,
      required this.onPressed,
      this.label,
      this.glyph,
      this.primary = false});
  final String tooltip;
  final IconData icon;
  final GameGlyph? glyph;
  final VoidCallback onPressed;
  final String? label;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    final edge = primary ? DS.goldEdge : DS.wood;
    return GamePressable(
      height: DS.controlHeight,
      width: label == null ? DS.touchTarget : null,
      color: primary ? DS.gold : DS.cream,
      shade: edge,
      radius: DS.radiusMd,
      depth: DS.buttonDepth,
      gradient: false,
      tooltip: tooltip,
      onPressed: onPressed,
      child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        glyph != null
            ? GameGlyphView(glyph!, size: DS.iconLg)
            : Icon(icon, size: DS.iconMd, color: DS.ink),
        if (label != null) ...[
          const SizedBox(width: DS.spaceSm),
          Text(label!, style: DS.buttonText.copyWith(color: DS.ink)),
        ],
      ]),
    );
  }
}

class _ResultCat extends CustomPainter {
  const _ResultCat(this.image, this.frame);
  final ui.Image image;
  final int frame;
  @override
  void paint(Canvas canvas, Size size) {
    final frameSize = image.height.toDouble();
    final side = size.shortestSide * .92;
    canvas.drawImageRect(
        image,
        Rect.fromLTWH(frame * frameSize, 0, frameSize, frameSize),
        Rect.fromCenter(
            center: size.center(const Offset(0, -2)),
            width: side,
            height: side),
        Paint()..filterQuality = FilterQuality.medium);
  }

  @override
  bool shouldRepaint(covariant _ResultCat oldDelegate) =>
      image != oldDelegate.image || frame != oldDelegate.frame;
}

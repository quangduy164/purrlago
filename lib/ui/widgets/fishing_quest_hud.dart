import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../fishing/fishing_quests.dart';
import '../../fishing/fishing_river.dart';
import '../../collection/fish_collection.dart';
import '../../collection/fish_species.dart';
import 'fishing_fish_art.dart';
import '../design.dart';
import 'game_surfaces.dart';
import 'fishing_dialog_kit.dart';
import 'coin_icon.dart';
import '../../l10n/app_language.dart';

/// Flat, compact quest shortcut aligned with the Home button.
class FishingQuestChip extends StatelessWidget {
  const FishingQuestChip({super.key, required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final quests = FishingQuests.instance;
    return ListenableBuilder(
        listenable: quests,
        builder: (context, _) {
          final q = quests.current;
          final text = q?.title ?? l10n.fishSeaCaveShrineHasAwakened;
          final progress = q == null ? null : '${quests.progress}/${q.goal}';
          return Tooltip(
              message:
                  l10n.fishQuest(text, progress == null ? "" : " · $progress"),
              child: Material(
                  type: MaterialType.transparency,
                  child: InkWell(
                      borderRadius: BorderRadius.circular(DS.radiusMd),
                      onTap: onTap,
                      child: SizedBox(
                          width: 230,
                          height: 44,
                          child: Center(
                              child: Container(
                                  height: 32,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: DS.spaceSm),
                                  decoration: BoxDecoration(
                                      color: DS.cream.withValues(alpha: .55),
                                      borderRadius:
                                          BorderRadius.circular(DS.radiusMd)),
                                  child: Row(children: [
                                    Icon(
                                        q == null
                                            ? Icons.emoji_events_rounded
                                            : Icons.assignment_rounded,
                                        size: 17,
                                        color: DS.goldEdge),
                                    const SizedBox(width: DS.space6),
                                    Expanded(
                                        child: Text(text,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                                color: DS.ink,
                                                fontSize: DS.fontSmall,
                                                fontWeight: FontWeight.w700))),
                                    if (progress != null) ...[
                                      const SizedBox(width: DS.space6),
                                      Text(progress,
                                          style: const TextStyle(
                                              color: DS.goldEdge,
                                              fontSize: DS.fontSmall,
                                              fontWeight: FontWeight.w800)),
                                    ],
                                    const Icon(Icons.chevron_right_rounded,
                                        size: 16, color: DS.goldEdge),
                                  ])))))));
        });
  }
}

/// Journey view of the steps: a trail of stepping stones ending at the
/// shrine, and a detail card for the selected stone (current by default).
class FishingQuestDialog extends StatefulWidget {
  const FishingQuestDialog({super.key});
  @override
  State<FishingQuestDialog> createState() => _FishingQuestDialogState();
}

enum _Stone { done, now, locked }

const _gold = DS.goldDeep,
    _brown = DS.goldEdge,
    _green = DS.success,
    _stoneGrey = DS.mutedFill;

extension on FishingQuest {
  String get short => switch (this) {
        FishingQuest.villageFish => l10n.fishVillageFish,
        FishingQuest.sell => l10n.fishMarket,
        FishingQuest.bambooRare => l10n.fishRareFish,
        FishingQuest.activeWater => l10n.fishActiveWater,
        FishingQuest.nessie => 'Nessie',
        FishingQuest.findShrine => l10n.fishFindShrine,
        FishingQuest.exploreWorld => l10n.fishExplore,
        FishingQuest.moonfish => l10n.commonMoonfish,
        FishingQuest.seaDragon => l10n.fishSeaDragon,
        FishingQuest.shrine => l10n.fishOffering,
      };

  String get place => switch (this) {
        FishingQuest.villageFish => l10n.fishVillage,
        FishingQuest.sell => l10n.fishRiverMouth,
        FishingQuest.bambooRare || FishingQuest.nessie => l10n.fishBambooRiver,
        FishingQuest.activeWater => l10n.fishAnyWater,
        FishingQuest.findShrine => l10n.fishRockyBaySeaCave,
        FishingQuest.exploreWorld => l10n.fishAll7Areas,
        FishingQuest.moonfish => l10n.fishSeaCaveNight,
        FishingQuest.seaDragon => l10n.fishOpenSea,
        FishingQuest.shrine => l10n.fishSeaCaveShrine,
      };

  FishSpecies? get fish => switch (this) {
        FishingQuest.villageFish => FishSpecies.perch,
        FishingQuest.bambooRare => FishSpecies.koi,
        FishingQuest.nessie => FishSpecies.catMew,
        FishingQuest.moonfish => FishSpecies.moonfish,
        FishingQuest.seaDragon => FishSpecies.seaDragon,
        _ => null,
      };

  IconData get icon => switch (this) {
        FishingQuest.sell => Icons.storefront_rounded,
        FishingQuest.activeWater => Icons.bubble_chart_rounded,
        FishingQuest.findShrine ||
        FishingQuest.exploreWorld =>
          Icons.explore_rounded,
        _ => Icons.account_balance_rounded,
      };
}

class _FishingQuestDialogState extends State<FishingQuestDialog> {
  FishingQuests get _quests => FishingQuests.instance;
  late int _selected = math.min(_quests.index, FishingQuest.values.length - 1);

  _Stone _state(FishingQuest q) => _quests.isCompleted(q)
      ? _Stone.done
      : q == _quests.current
          ? _Stone.now
          : _Stone.locked;

  @override
  Widget build(BuildContext context) {
    final done = _quests.completedCount;
    return GameDialog(
        maxWidth: 640,
        padding: const EdgeInsets.fromLTRB(
            DS.spaceLg, DS.spaceLg, DS.spaceLg, DS.spaceLg),
        child: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
          FishingDialogHeader(
              icon: Icons.map_rounded,
              title: l10n.fishFishingJourney,
              subtitle: l10n.fishLightUpShrineInSea,
              trailing: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: DS.spaceSm, vertical: DS.spaceXs),
                  decoration: BoxDecoration(
                      color: DS.selectedFill,
                      borderRadius: BorderRadius.circular(DS.radiusLg),
                      border: Border.all(color: _gold, width: DS.borderMd)),
                  child: Text('$done/${FishingQuest.values.length}',
                      style: const TextStyle(
                          color: DS.ink, fontWeight: FontWeight.w900))),
              onClose: () => Navigator.pop(context)),
          const SizedBox(height: DS.space6),
          _trail(),
          const SizedBox(height: DS.spaceSm),
          _detail(FishingQuest.values[_selected]),
        ])));
  }

  /// Quest stones on a gently waving path; the last one is the shrine.
  Widget _trail() => LayoutBuilder(builder: (context, box) {
        final n = FishingQuest.values.length;
        const h = 96.0, r = 22.0;
        final w = box.maxWidth;
        Offset at(int i) => Offset(r + 4 + i * (w - 2 * r - 8) / (n - 1),
            40 + math.sin(i * 1.15) * 10);
        return SizedBox(
            height: h,
            child: Stack(clipBehavior: Clip.none, children: [
              Positioned.fill(
                  child: CustomPaint(
                      painter: _TrailPainter([
                for (var i = 0; i < n; i++) at(i)
              ], {
                for (final q in FishingQuest.values)
                  if (_quests.isCompleted(q)) q.index
              }))),
              for (final q in FishingQuest.values)
                Positioned(
                    left: at(q.index).dx - 36,
                    top: at(q.index).dy - r,
                    width: 72,
                    child: _stone(q, r)),
            ]));
      });

  Widget _stone(FishingQuest q, double r) {
    final state = _state(q);
    final selected = q.index == _selected;
    final size = r * 2 + (state == _Stone.now ? 6 : 0);
    final fish = q.fish;
    // The goal stays visible from the start so players know where it ends.
    final goal = q == FishingQuest.shrine;
    final Widget face = state == _Stone.locked && goal
        ? const Icon(Icons.account_balance_rounded,
            color: DS.mutedText, size: 22)
        : state == _Stone.locked
            ? const Icon(Icons.lock_rounded, color: DS.mutedBorder, size: 18)
            : fish != null
                ? Padding(
                    padding: const EdgeInsets.all(DS.spaceXs),
                    child: CustomPaint(
                        size: Size.infinite, painter: FishingFishArt(fish)))
                : Icon(q.icon,
                    color: state == _Stone.done ? _green : _brown, size: 22);
    return GestureDetector(
        onTap: () => setState(() => _selected = q.index),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          SizedBox(
              height: r * 2 + 6,
              child: Center(
                  child: Stack(clipBehavior: Clip.none, children: [
                Container(
                    width: size,
                    height: size,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: switch (state) {
                          _Stone.done => DS.successLight,
                          _Stone.now => DS.selectedFill,
                          _Stone.locked => _stoneGrey,
                        },
                        border: Border.all(
                            color: selected
                                ? DS.ink
                                : switch (state) {
                                    _Stone.done => _green,
                                    _Stone.now => _gold,
                                    _Stone.locked => DS.mutedBorder,
                                  },
                            width: selected || state == _Stone.now
                                ? DS.borderStrong
                                : DS.borderMd),
                        boxShadow: state == _Stone.now
                            ? const [
                                BoxShadow(color: DS.glowStrong, blurRadius: 12)
                              ]
                            : null),
                    child: ClipOval(child: face)),
                if (state == _Stone.done)
                  const Positioned(
                      right: -3,
                      bottom: -3,
                      child: Icon(Icons.check_circle_rounded,
                          color: _green, size: 16)),
              ]))),
          const SizedBox(height: DS.space2),
          Text(state == _Stone.locked && !goal ? '?' : q.short,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: state == _Stone.locked ? DS.mutedBorder : DS.ink,
                  fontSize: DS.fontCaption,
                  fontWeight:
                      state == _Stone.now ? FontWeight.w900 : FontWeight.w700)),
        ]));
  }

  Widget _detail(FishingQuest q) {
    final state = _state(q);
    if (state == _Stone.locked) {
      return _card(
          DS.surfaceMuted,
          DS.mutedFill,
          Row(children: [
            const Icon(Icons.lock_rounded, color: DS.mutedBorder, size: 30),
            const SizedBox(width: DS.spaceMd),
            Expanded(
                child: Text(l10n.fishStageIsStillSecretFinish(q.index + 1),
                    style: const TextStyle(
                        color: _brown, fontWeight: FontWeight.w700))),
          ]));
    }
    final progress = state == _Stone.done ? q.goal : _quests.progress;
    final fish = q.fish;
    return _card(
        state == _Stone.done ? DS.successLight : DS.cream,
        state == _Stone.done ? _green : _gold,
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
              width: 76,
              height: 60,
              decoration: BoxDecoration(
                  color: DS.white.withValues(alpha: .7),
                  borderRadius: BorderRadius.circular(DS.radiusMd)),
              padding: const EdgeInsets.all(DS.space6),
              child: q == FishingQuest.shrine
                  ? Row(children: [
                      for (final f in FishSpecies.legendary)
                        Expanded(
                            child: CustomPaint(
                                size: Size.infinite,
                                painter: FishingFishArt(f,
                                    locked: !FishCollection.instance
                                        .hasShrineOffering(f)))),
                    ])
                  : fish != null
                      ? CustomPaint(
                          size: Size.infinite, painter: FishingFishArt(fish))
                      : Icon(q.icon, color: _brown, size: 36)),
          const SizedBox(width: DS.spaceMd),
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Row(children: [
                  Text(l10n.fishStage(q.index + 1),
                      style: TextStyle(
                          color: state == _Stone.done ? _green : _brown,
                          fontSize: DS.fontSmall,
                          letterSpacing: .8,
                          fontWeight: FontWeight.w900)),
                  const SizedBox(width: DS.spaceSm),
                  if (state == _Stone.done)
                    Text(l10n.fishDone,
                        style: const TextStyle(
                            color: _green,
                            fontSize: DS.fontSmall,
                            fontWeight: FontWeight.w900)),
                ]),
                Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                  Expanded(
                      child: Text(
                          q.goal > 1
                              ? '${q.title} · $progress/${q.goal}'
                              : q.title,
                          style: const TextStyle(
                              color: DS.ink,
                              fontSize: DS.fontButton,
                              fontWeight: FontWeight.w900))),
                  const SizedBox(width: DS.spaceSm),
                  Wrap(spacing: 6, runSpacing: 4, children: [
                    if (q.coins > 0)
                      _reward(null, DS.goldDeep, l10n.commonPlusCoins(q.coins),
                          claimed: state == _Stone.done),
                    if (q.bait > 0)
                      _reward(Icons.phishing_rounded, DS.label,
                          l10n.fishLegendaryBaitReward(q.bait),
                          claimed: state == _Stone.done),
                  ]),
                ]),
                const SizedBox(height: DS.spaceXs),
                Row(children: [
                  const Icon(Icons.place_rounded, size: 14, color: _brown),
                  const SizedBox(width: DS.spaceXs),
                  Text(q.place,
                      style: const TextStyle(
                          color: _brown,
                          fontSize: DS.fontBody,
                          fontWeight: FontWeight.w700)),
                ]),
                const SizedBox(height: DS.spaceXs),
                Text(q.hint,
                    style:
                        const TextStyle(color: DS.ink, fontSize: DS.fontBody)),
                if (q == FishingQuest.exploreWorld) ...[
                  const SizedBox(height: DS.spaceSm),
                  Wrap(spacing: 8, runSpacing: 6, children: [
                    for (final region in FishingQuests.explorationOrder)
                      Row(mainAxisSize: MainAxisSize.min, children: [
                        Icon(
                            _quests.hasVisited(region)
                                ? Icons.check_circle_rounded
                                : Icons.radio_button_unchecked_rounded,
                            size: 14,
                            color:
                                _quests.hasVisited(region) ? _green : _brown),
                        const SizedBox(width: DS.spaceXs),
                        Text(region.label,
                            style: const TextStyle(
                                color: DS.ink, fontSize: DS.fontSmall)),
                      ]),
                  ]),
                ],
              ])),
        ]));
  }

  Widget _card(Color fill, Color edge, Widget child) => Container(
      width: double.infinity,
      padding: const EdgeInsets.all(DS.spaceMd),
      decoration: BoxDecoration(
          color: fill,
          borderRadius: BorderRadius.circular(DS.radiusLg),
          border: Border.all(color: edge, width: DS.borderStrong)),
      child: child);

  Widget _reward(IconData? icon, Color color, String text,
          {required bool claimed}) =>
      Container(
          padding: const EdgeInsets.fromLTRB(
              DS.space6, DS.spaceXs, DS.spaceSm, DS.spaceXs),
          decoration: BoxDecoration(
              color: DS.white,
              borderRadius: BorderRadius.circular(DS.radiusLg),
              border: Border.all(color: color.withValues(alpha: .6))),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            claimed || icon != null
                ? Icon(claimed ? Icons.check_rounded : icon,
                    size: 16, color: color)
                : const CoinIcon(size: 17),
            const SizedBox(width: DS.spaceXs),
            Text(claimed ? l10n.fishClaimed(text) : text,
                style: const TextStyle(
                    color: DS.ink,
                    fontSize: DS.fontBody,
                    fontWeight: FontWeight.w800)),
          ]));
}

/// Dashed path between the stones: solid green over the finished part.
class _TrailPainter extends CustomPainter {
  _TrailPainter(this.points, this.done);
  final List<Offset> points;
  final Set<int> done;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < points.length - 1; i++) {
      final a = points[i], b = points[i + 1];
      if (done.contains(i) && done.contains(i + 1)) {
        canvas.drawLine(a, b, paint..color = const Color(0xFF8CC79E));
        continue;
      }
      final d = b - a;
      final steps = (d.distance / 9).floor();
      paint.color = const Color(0xFFD3C8B6);
      for (var k = 0; k < steps; k += 2) {
        canvas.drawLine(a + d * (k / steps), a + d * ((k + 1) / steps), paint);
      }
    }
  }

  @override
  bool shouldRepaint(_TrailPainter old) =>
      old.done.length != done.length ||
      !old.done.containsAll(done) ||
      old.points.length != points.length ||
      old.points.first != points.first ||
      old.points.last != points.last;
}

/// Banner shown for a moment when a step is finished.
class FishingQuestToast extends StatelessWidget {
  const FishingQuestToast({super.key, required this.quest});
  final FishingQuest quest;

  @override
  Widget build(BuildContext context) => IgnorePointer(
      child: Container(
          padding: const EdgeInsets.symmetric(
              horizontal: DS.spaceLg, vertical: DS.spaceSm),
          decoration: BoxDecoration(
              color: DS.surfaceGlass,
              borderRadius: BorderRadius.circular(DS.radiusMd),
              border: Border.all(color: DS.goldEdge, width: DS.borderStrong)),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Row(mainAxisSize: MainAxisSize.min, children: [
              const Icon(Icons.check_circle_rounded,
                  color: DS.success, size: 20),
              const SizedBox(width: DS.space6),
              Text(quest.title,
                  style: const TextStyle(
                      color: DS.ink,
                      fontWeight: FontWeight.w900,
                      fontSize: DS.fontButton)),
            ]),
            Text(l10n.fishClaimReward(quest.reward),
                style: const TextStyle(
                    color: DS.wood, fontWeight: FontWeight.w800)),
          ])));
}

/// Arrow at the screen edge pointing to the quest target while it is off
/// screen and the boat is far from it.
class FishingQuestArrowPainter extends CustomPainter {
  FishingQuestArrowPainter(this.round, Listenable frames, {this.hidden = false})
      : super(repaint: frames);
  final FishingRiverRound round;
  final bool hidden;
  static final _fill = Paint()..color = const Color(0xFFFFD36B);
  static final _edge = Paint()
    ..color = const Color(0xFF6E4429)
    ..style = PaintingStyle.stroke
    ..strokeWidth = 2.5
    ..strokeJoin = StrokeJoin.round;
  static final _arrow = Path()
    ..moveTo(16, 0)
    ..lineTo(-10, -12)
    ..lineTo(-5, 0)
    ..lineTo(-10, 12)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final target = FishingQuests.instance.navigationTarget;
    if (hidden || target == null) return;
    if ((round.cameraFocus - target).distance < 600) return;
    final p = round.toScreen(target);
    final area = (Offset.zero & size).deflate(70);
    if (area.contains(p)) return;
    final centre = size.center(Offset.zero);
    final d = p - centre;
    // Pin to the deflated screen rectangle along the direction.
    final scale = math.min((area.width / 2) / math.max(d.dx.abs(), .001),
        (area.height / 2) / math.max(d.dy.abs(), .001));
    final at = centre + d * math.min(scale, 1);
    final bob = math.sin(round.clock * 5) * 4;
    canvas.save();
    canvas.translate(at.dx, at.dy);
    canvas.rotate(d.direction);
    canvas.translate(bob, 0);
    canvas.drawPath(_arrow, _fill);
    canvas.drawPath(_arrow, _edge);
    canvas.restore();
  }

  @override
  bool shouldRepaint(FishingQuestArrowPainter old) =>
      old.round != round || old.hidden != hidden;
}

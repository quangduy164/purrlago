// Checks that popups, panels and buttons take their colours, corner radii,
// border widths, font sizes and spacing from DS
// (lib/ui/design.dart). Run: dart run tool/check_ui_colors.dart
// Rules: see DESIGN.md › "Colour tokens".
import 'dart:io';

/// Scene-drawing files opt out with this first-line marker; everything
/// else in lib/ui is system UI and must use DS tokens.
const _artMarker = '// design: art';
const _huds = [
  'lib/game/components/hud_component.dart',
  'lib/game/adventure/adventure_hud.dart',
  'lib/game/cat_herd/herd_hud.dart',
];
final _artLine = RegExp(r'Paint|lerp|canvas|draw|brand colour|// art\b');
final _painter = RegExp(r'class \w+ extends CustomPainter');
final _color = RegExp(r'Color\(0x[0-9A-Fa-f]{8}\)|Colors\.(?!transparent\b)\w+|'
    r'fontSize:\s*\d+(?:\.\d+)?\b(?!\s*[*/+-])|'
    r'EdgeInsets\.(?:all|symmetric|only|fromLTRB)\([^()*/+]*?(?<![\w.])(?:[2-9]|[12]\d|3[0-4])(?:\.\d+)?(?![\w.])(?!\s*[*/+-])[^()*/+]*\)|'
    r'SizedBox\((?:width|height):\s*(?:[2-9]|[12]\d|3[0-4])(?:\.\d+)?\)|'
    r'Radius\.circular\(\s*[0-9.]+\s*\)|'
    r'(?:Border\.all|BorderSide)\((?:[^()]|\([^()]*\))*?width:\s*[^,)]*?\d');

void main() {
  final problems = <String>[];
  // System UI: lib/ui plus the Flame HUD panels drawn over the game.
  final files = [
    ...Directory('lib/ui').listSync(recursive: true),
    for (final hud in _huds) File(hud),
  ];
  for (final entity in files) {
    final path = entity.path.replaceAll(r'\', '/');
    if (entity is! File ||
        !path.endsWith('.dart') ||
        path.endsWith('/design.dart')) {
      continue;
    }
    final text = entity.readAsStringSync();
    if (text.startsWith(_artMarker)) continue;
    final painters = [
      for (final m in _painter.allMatches(text))
        (
          m.start,
          text.indexOf('\nclass ', m.end) < 0
              ? text.length
              : text.indexOf('\nclass ', m.end)
        )
    ];
    for (final m in _color.allMatches(text)) {
      if (painters.any((p) => m.start >= p.$1 && m.start < p.$2)) continue;
      final start = text.lastIndexOf('\n', m.start) + 1;
      final end = text.indexOf('\n', m.start);
      final line = text.substring(start, end < 0 ? text.length : end);
      if (line.trimLeft().startsWith('//') ||
          _artLine.hasMatch(line) ||
          (m[0]!.startsWith('Radius') && line.contains('Rect'))) {
        continue;
      }
      final number = '\n'.allMatches(text.substring(0, m.start)).length + 1;
      final what = m[0]!.split('\n').first;
      problems.add(
          '$path:$number  $what  -> use a DS token (colour, radius, border, font size or spacing)');
    }
  }
  if (problems.isEmpty) {
    stdout.writeln(
        'OK: UI colours, radii, borders, font sizes and spacing all come from DS.');
    return;
  }
  problems.forEach(stdout.writeln);
  stdout.writeln('${problems.length} hard-coded UI value(s).');
  exitCode = 1;
}

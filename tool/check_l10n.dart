// Lists Vietnamese UI text that is not translated yet.
// Run: dart run tool/check_l10n.dart [-v]
// (rules: lib/l10n/README.md)
import 'dart:convert';
import 'dart:io';

final _vi = RegExp(
    '[ăâđêôơưàáảãạằắẳẵặầấẩẫậèéẻẽẹềếểễệìíỉĩịòóỏõọồốổỗộờớởỡợùúủũụừứửữựỳýỷỹỵ'
    'ĂÂĐÊÔƠƯÀÁẢÃẠÈÉẺẼẸÌÍỈĨỊÒÓỎÕỌÙÚỦŨỤỲÝỶỸỴ'
    'ẰẮẲẴẶẦẤẨẪẬỀẾỂỄỆỒỐỔỖỘỜỚỞỠỢỪỨỬỮỰ]');
final _literal = RegExp(r"'((?:[^'\\\n]|\\.)*)'");
void main(List<String> args) {
  final perFile = <String, int>{};
  for (final entity in Directory('lib').listSync(recursive: true)) {
    final path = entity.path.replaceAll(r'\', '/');
    if (entity is! File || !path.endsWith('.dart') || path.contains('/l10n/')) {
      continue;
    }
    final text = entity.readAsStringSync();
    // Vietnamese used only as logic keys (never shown), e.g. fish rarity.
    if (text.startsWith('// l10n: logic')) continue;
    for (final m in _literal.allMatches(text)) {
      if (!_vi.hasMatch(m[1]!)) continue;
      final start = text.lastIndexOf('\n', m.start) + 1;
      if (text.substring(start, m.start).trimLeft().startsWith('//')) continue;
      perFile[path] = (perFile[path] ?? 0) + 1;
    }
  }
  final notWrapped = perFile.values.fold(0, (a, b) => a + b);
  if (args.contains('-v')) {
    final sorted = perFile.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    for (final e in sorted) {
      stdout.writeln('${e.value.toString().padLeft(4)}  ${e.key}');
    }
  }
  stdout.writeln('Vietnamese literals outside ARB: $notWrapped '
      '(in ${perFile.length} files; -v to list)');
  final arbProblems = _checkArb();
  arbProblems.forEach(stdout.writeln);
  stdout.writeln('ARB problems: ${arbProblems.length}');
  if (arbProblems.isNotEmpty) {
    exitCode = 1;
  }
}

/// Every ARB language must have each Vietnamese (template) key with the same
/// {placeholders}.
List<String> _checkArb() {
  Map<String, dynamic> read(String lang) =>
      jsonDecode(File('lib/l10n/arb/app_$lang.arb').readAsStringSync())
          as Map<String, dynamic>;
  final slot = RegExp(r'\{(\w+)\}');
  Set<String> slots(Object? text) =>
      {for (final m in slot.allMatches('$text')) m[1]!};
  final vi = read('vi'), problems = <String>[];
  for (final file in Directory('lib/l10n/arb').listSync()) {
    final name = file.uri.pathSegments.last;
    if (!name.endsWith('.arb') || name == 'app_vi.arb') continue;
    final other = read(name.substring(4, name.length - 4));
    for (final key in vi.keys.where((k) => !k.startsWith('@'))) {
      if (!other.containsKey(key)) {
        problems.add('$name: missing $key');
      } else if (!slots(vi[key]).containsAll(slots(other[key])) ||
          !slots(other[key]).containsAll(slots(vi[key]))) {
        problems.add('$name: placeholders differ in $key');
      }
    }
  }
  return problems;
}

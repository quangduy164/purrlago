# Languages

Vietnamese is the source language and the default; English is optional
(Settings > Ngôn ngữ). The choice is saved per device (`app_language_v1`).
Switching language rebuilds the whole app from the root, so text read in
`build`, Flame `render` or at assignment time all refresh.

## Standard Flutter gen-l10n

- Text lives in `lib/l10n/arb/app_vi.arb` (template) and `app_en.arb`.
  `flutter pub get` / `flutter run` regenerate `lib/l10n/gen/` (settings in
  `l10n.yaml`; never edit `gen/` by hand). `flutter gen-l10n` forces it.
- Keys are named, prefixed by mode: `common…` (home, settings, shared
  buttons), `fish…`, `camp…`, `adv…`, `night…`, `herd…`. Add a `description`
  so a translator knows where the text appears.
- Placeholders are named: `"advPhase": "GIAI ĐOẠN {phase}"` with
  `"placeholders": {"phase": {"type": "Object"}}` in `@advPhase`. Use ICU
  `plural`/`select` when English needs it, e.g.
  `{count, plural, =1{1 cat} other{{count} cats}}` (type `num`).
- Use it with `l10n.advPhase(phase)` (`import '.../l10n/app_language.dart'`).
  `l10n` works without a BuildContext (Flame painters, data getters);
  `AppLocalizations.of(context)` gives the same object inside widgets.
- Data enums/classes do not store display text: expose a getter that switches
  over the value, e.g. `String get label => switch (this) { fireball =>
  l10n.advSkillFireball, … }`.
- A new language: add `app_<code>.arb` with every key, an `AppLanguage`
  value and its label.

- Files starting with `// l10n: logic` keep Vietnamese only as logic keys
  (fish rarity, habitats); the checker skips them. Show them via a label
  getter (`FishSpecies.rarityLabel`, `FishSpecies.habitatLabel`).

## Checks

`dart run tool/check_l10n.dart` fails when ARB keys or placeholders are
missing from a language. `-v` lists files with Vietnamese literals outside
ARB for review (logic keys marked above are skipped). `flutter gen-l10n`
validates ICU syntax and generates the typed Dart API.

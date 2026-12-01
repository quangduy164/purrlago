import 'package:material_ui/material_ui.dart';

import 'responsive.dart';
import 'widgets/paw_page_transition.dart';

export 'responsive.dart';

/// System UI colours only (popups, panels, buttons, backgrounds): change a
/// token here and every dialog follows. In-game art keeps its own colours.
///
/// Shared design tokens; see DESIGN.md. Menus, dialogs and overlays should
/// take colours and shapes from here instead of hard-coding near-duplicates.
///
/// All sizes are design units on a 375-tall reference screen; the app-wide
/// [UiScaleBox] in `responsive.dart` scales them to the real screen.
abstract final class DS {
  // Brand palette: primary = gold (main buttons), secondary = river blue,
  // brand = Purrlago orange (logo, web theme colour). [success] is only for
  // "done" states, not a brand colour.
  static const brand = Color(0xFFF08A3A);
  static const primaryColor = gold;
  static const secondaryColor = info;
  static const ink = Color(0xFF5A3214);

  /// Deeper gold for coins, rewards and gold accents on light panels.
  static const goldDeep = Color(0xFFE2A93B);

  /// Strong red for warnings, "wanted"/x2 badges and error text.
  static const alert = Color(0xFFC0503A);

  /// Hearts / affection (camp, night shift).
  static const heart = Color(0xFFE85D6F);

  // Dark teal glass used by the fishing chat and its notices.
  static const chatSurface = Color(0xFF172E3B);
  static const chatAccent = Color(0xFF8DE8EF);
  static const chatText = Color(0xFFF2F4EE);
  static const chatMuted = Color(0xFF8EA6AF);
  static const chatError = Color(0xFFFFBC9E);

  // ---- Extended system palette (popups, panels, buttons). ----
  // Shadows & overlays
  static const shadowSoft = Color(0x33000000);
  static const shadowWarm = Color(0x44402616);
  static const highlight = Color(0x55FFFFFF);
  static const overlayLight = Color(0x44000000);
  static const overlayMedium = Color(0x66000000);
  static const overlayDark = Color(0x99000000);
  static const barrierWarm = Color(0xB3201208);
  static const barrierNight = Color(0xD9111D30);
  // Ink & wood
  static const inkDeep = Color(0xFF3E2618);
  static const woodDark = Color(0xFF774016);
  static const inkSoft = Color(0x99704019);
  static const inkFaint = Color(0x55704019);
  static const parchment = Color(0xFFD9BE8C);
  static const stoneLight = Color(0xFF9C8D7C);
  static const stone = Color(0xFF7C6E60);
  // Gold & glow
  static const goldLight = Color(0xFFFFE08A);
  static const glowBright = Color(0xCCFFE08A);
  static const glowStrong = Color(0x99FFE08A);
  static const glowSoft = Color(0x33FFE08A);
  static const glowClear = Color(0x00FFE08A);
  static const goldGlow = Color(0x99FFC24D);
  // Success / brand / heart
  static const successLight = Color(0xFFE3F2E1);
  static const successSoft = Color(0xFFB4E8A5);
  static const successGlass = Color(0xCCF1F8E7);
  static const sage = Color(0xFFA7BF78);
  static const brandLight = Color(0xFFFFB58A);
  static const brandDeep = Color(0xFFE8704A);
  static const heartFaint = Color(0x33A8323F);
  static const heartGlass = Color(0xE6FFF0F2);
  // Teal panels (fishing UI, lobby, selection)
  static const tealInk = Color(0xFF214F4C);
  static const tealDeep = Color(0xFF31586C);
  static const tealLight = Color(0xFFCEE8DC);
  static const tealBorder = Color(0xFFB8CBC0);
  static const tealFade = Color(0xCC0B333D);
  static const tealFadeClear = Color(0x000B333D);
  static const selectionGlow = Color(0xFF477471);
  static const chipDark = Color(0xCC2B1B12);
  // Chat glass
  static const chatGlass = Color(0xD9172E3B);
  static const chatGlassLight = Color(0x80172E3B);
  static const chatChip = Color(0xCC243F4B);
  static const chatInput = Color(0x9910202A);
  static const chatHighlight = Color(0x333DB7C5);
  static const chatHighlightSoft = Color(0x193DB7C5);
  static const chatLine = Color(0x664B92A5);
  static const chatLineSoft = Color(0x334B92A5);
  static const chatMutedSoft = Color(0x668EA6AF);
  static const chatAccentDim = Color(0xFF78D8E6);
  static const chatBorder = Color(0x5578CED8);
  // Shrine glow, HUD gauges
  static const glowTeal = Color(0x6680FFF2);
  static const glowTealSoft = Color(0x3380FFF2);
  static const glowTealClear = Color(0x0080FFF2);
  static const tealMuted = Color(0xFF5E8C95);
  static const highlightSoft = Color(0x33FFFFFF);
  static const hudGlass = Color(0xEAF0F7ED);
  static const hudLine = Color(0xFF688C7C);
  static const hudLineSoft = Color(0x66688C7C);
  static const hudFill = Color(0x6656B2A2);
  static const hudAccent = Color(0xFF187C83);
  // Plain white/black for UI (use these instead of Colors.*)
  static const white = Color(0xFFFFFFFF);
  static const whiteSoft = Color(0x8AFFFFFF);
  static const whiteFaint = Color(0x61FFFFFF);
  static const black = Color(0xFF000000);
  static const blackSoft = Color(0x8A000000);
  // Night panels (night shift shop/info, bait house)
  static const nightPanel = Color(0xFF2B4256);
  static const nightPanelDeep = Color(0xFF1B2B3A);
  static const nightGlass = Color(0xEE243953);
  static const nightText = Color(0xFFE1F3FF);
  static const nightTextSoft = Color(0xFFB7C8DF);
  static const nightMuted = Color(0xFF6A6476);
  static const nightCard = Color(0xFF3A2A26);
  static const nightCardEdge = Color(0xFF4C332C);
  static const nightCardText = Color(0xFFE0C69D);
  static const nightCardMuted = Color(0x668E6A4C);
  // Fish rarity (frames: light, deep; text)
  static const rarityRare = Color(0xFFA8DDF0);
  static const rarityRareDeep = Color(0xFF5EB1D6);
  static const rarityRareText = Color(0xFF2568A8);
  static const rarityPrecious = Color(0xFFC8E8A2);
  static const rarityPreciousDeep = Color(0xFF7DBE57);
  static const rarityPreciousText = Color(0xFF21754D);
  static const rarityEpic = Color(0xFFE3C2F2);
  static const rarityEpicDeep = Color(0xFFB27BD6);
  static const rarityEpicText = Color(0xFF823DB4);
  static const rarityLegend = Color(0xFFFFE9A0);
  static const rarityLegendText = Color(0xFFAE5A12);
  static const rarityCommonText = Color(0xFF665F59);
  static const mystery = Color(0xFF4A3B6B);
  static const mysteryDeep = Color(0xFF241B38);
  static const mysteryEdge = Color(0xFF6E5A96);
  static const mysteryInk = Color(0xFF130C22);
  static const bait = Color(0xFF6B5BB5);
  static const aqua = Color(0xFFA9DED6);
  static const aquaDeep = Color(0xFF5BA6A2);
  // Herd traits
  static const traitCalm = Color(0xFF6E9873);
  static const traitGoose = Color(0xFFE0A21B);
  static const traitChubby = Color(0xFFE0533E);
  static const traitSleepy = Color(0xFF5A6EA8);
  static const traitCurious = Color(0xFF5B8FCF);
  static const traitShy = Color(0xFF8E5BC9);
  static const traitTrain = Color(0xFFE76F51);
  static const traitSulky = Color(0xFFB8463E);
  static const cream = Color(0xFFFFF4DA);
  static const wood = Color(0xFFB27A3E);
  static const gold = Color(0xFFFFC24D);
  static const goldEdge = Color(0xFF9A6028);
  static const star = Color(0xFFFFC23D);
  static const label = Color(0xFFB0703A);
  static const soft = Color(0xFF8A6446);
  static const mutedFill = Color(0xFFD9CDB8);
  static const mutedBorder = Color(0xFFAA9C86);
  static const mutedText = Color(0xFF8E8270);
  static const surfaceRaised = Color(0xFFFFFBF0);
  static const surfaceMuted = Color(0xFFEDE6D2);
  static const surfaceGlass = Color(0xF2FFF4DA);
  static const borderSoft = Color(0x44B27A3E);
  static const borderMedium = Color(0x99B27A3E);
  static const success = Color(0xFF3C8065);
  static const danger = Color(0xFFAF6252);
  static const info = Color(0xFF3E9FB0);
  static const selectionBackdrop = Color(0xF0243E3A);
  static const selectionSurface = Color(0xFF36554C);
  static const selectionBorder = Color(0x447CA68D);
  static const selectedFill = Color(0xFFFFE9B9);
  static const shadowColor = Color(0x55000000);
  static const controlShadowColor = Color(0x40000000);
  static const modeFishing = Color(0xFF3E9FB0);
  static const modeAdventure = Color(0xFF5E9A48);
  static const modeNightShift = Color(0xFF3D5A99);
  static const modeHerd = Color(0xFF8277B2);
  static const modeCamp = Color(0xFFC85A7C);

  static const double space2 = 2;
  static const double spaceXs = 4;

  /// Tight gaps inside compact chips, chat rows and HUD buttons.
  static const double space6 = 6;
  static const double spaceSm = 8;
  static const double spaceMd = 12;
  static const double spaceLg = 16;
  static const double spaceXl = 24;
  static const double space2xl = 32;
  // Four light corner levels only (see DESIGN.md › Colour rules 7).
  /// Chips, tags, small tiles.
  static const double radiusSm = 6;

  /// Buttons, inputs, cards and rows.
  static const double radiusMd = 10;

  /// Popups, panels and large cards.
  static const double radiusLg = 14;

  /// Fully round ends for pills (chips, name button).
  static const double radiusPill = 999;
  // Three border widths only (see DESIGN.md › Colour rules 8).
  /// Dividers, inputs, secondary cards.
  static const double borderThin = 1;

  /// Cards, chips, secondary buttons.
  static const double borderMd = 1.5;

  /// Popups, primary buttons, selected state.
  static const double borderStrong = 2;
  static const double iconSm = 16;
  static const double iconMd = 20;
  static const double iconLg = 24;
  static const double iconXl = 32;
  static const double touchTarget = 48;
  static const double controlHeight = 40;
  static const double compactHeight = 32;
  static const double buttonDepth = 4;
  static const double featureDepth = 6;
  static const double dialogWidth = 600;
  static const double wideDialogWidth = 860;
  static const double resultWidth = 500;
  static const double disabledOpacity = .45;
  static const pressDuration = Duration(milliseconds: 70);
  static const fastDuration = Duration(milliseconds: 120);
  static const transitionDuration = Duration(milliseconds: 220);
  static const overlayDuration = Duration(milliseconds: 260);

  /// Paw shutter between screens, drawn in [pageTransitionColor].
  static const pageTransitionDuration = Duration(milliseconds: 380);
  static const pageTransitionColor = Color(0xFF24170D);

  /// Loading cover fading away once a game is ready.
  static const loadingFadeDuration = Duration(milliseconds: 200);
  static const cardShadow = [
    BoxShadow(color: shadowColor, blurRadius: 8, offset: Offset(0, 4)),
  ];
  static const controlShadow = [
    BoxShadow(color: controlShadowColor, blurRadius: 5, offset: Offset(0, 3)),
  ];

  /// Dim layer behind modal cards.
  static const scrim = Color(0x99302010);

  // Typography uses design units; UiScaleBox handles screen/font scaling.
  static const double fontTitle = 16;
  static const double fontHeading = 14;
  static const double fontBody = 12;
  static const double fontButton = 12;
  static const double fontCaption = 10;

  /// Compact text: chat lines, chip labels, small hints.
  static const double fontSmall = 11;

  /// Big numbers / hero labels.
  static const double fontLarge = 22;
  static const double fontMicro = 9;
  static const double fontValue = 16;
  static const double fontDisplay = 18;

  // Compact cards (e.g. the herd region picker, ~190 wide): one step down
  // so names and labels fit the narrower card without crowding.
  static const double fontCardTitle = 13;
  static const double fontCardButton = 11;
  static const double fontCardBadge = 9;

  // Artwork sizes are separate from readable interface text.
  static const double fontSymbol = 28;

  static const fontBodyFamily = 'Nunito';
  static const fontTitleFamily = 'Baloo2';

  static const title = TextStyle(
      fontFamily: fontTitleFamily,
      color: ink,
      fontSize: fontTitle,
      fontWeight: FontWeight.w900,
      letterSpacing: .6);
  static const headingText = TextStyle(
      fontFamily: fontTitleFamily,
      color: ink,
      fontSize: fontHeading,
      fontWeight: FontWeight.w900);
  static const bodyText = TextStyle(
      fontFamily: fontBodyFamily,
      color: ink,
      fontSize: fontBody,
      fontWeight: FontWeight.w600);
  static const buttonText = TextStyle(
      fontFamily: fontTitleFamily,
      fontSize: fontButton,
      fontWeight: FontWeight.w900,
      letterSpacing: .3);
  static const captionText = TextStyle(
      fontFamily: fontBodyFamily,
      color: soft,
      fontSize: fontCaption,
      fontWeight: FontWeight.w600);
  static const microText = TextStyle(
      fontFamily: fontBodyFamily,
      color: soft,
      fontSize: fontMicro,
      fontWeight: FontWeight.w700);
  static const valueText = TextStyle(
      fontFamily: fontTitleFamily,
      color: ink,
      fontSize: fontValue,
      fontWeight: FontWeight.w900);
  static const displayText = TextStyle(
      fontFamily: fontTitleFamily,
      color: ink,
      fontSize: fontDisplay,
      fontWeight: FontWeight.w900);

  /// Also covers labels that do not specify a local TextStyle.
  static const textTheme = TextTheme(
    displayLarge: displayText,
    displayMedium: displayText,
    displaySmall: title,
    headlineLarge: displayText,
    headlineMedium: title,
    headlineSmall: title,
    titleLarge: title,
    titleMedium: headingText,
    titleSmall: bodyText,
    bodyLarge: bodyText,
    bodyMedium: bodyText,
    bodySmall: captionText,
    labelLarge: buttonText,
    labelMedium: captionText,
    labelSmall: microText,
  );

  /// Cream card with a wooden border, as used by the chapter cards.
  static final card = BoxDecoration(
    color: surfaceGlass,
    borderRadius: BorderRadius.circular(radiusLg),
    border: Border.all(color: wood, width: borderStrong),
    boxShadow: cardShadow,
  );

  static final insetCard = BoxDecoration(
    color: surfaceRaised,
    borderRadius: BorderRadius.circular(radiusMd),
    border: Border.all(color: borderSoft, width: borderThin),
  );

  static final dialogShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radiusLg),
      side: const BorderSide(color: wood, width: borderStrong));

  /// Gold action button (playable rows, confirm, buy).
  static final primary = ElevatedButton.styleFrom(
    backgroundColor: gold,
    foregroundColor: ink,
    disabledBackgroundColor: mutedFill,
    disabledForegroundColor: mutedText,
    elevation: 2,
    textStyle: buttonText,
    shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radiusMd),
        side: const BorderSide(color: goldEdge, width: borderStrong)),
  );

  /// Cream secondary button with a wooden border.
  static final secondary = ElevatedButton.styleFrom(
    backgroundColor: cream,
    foregroundColor: ink,
    disabledBackgroundColor: mutedFill,
    disabledForegroundColor: mutedText,
    elevation: 2,
    textStyle: buttonText,
    shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radiusMd),
        side: const BorderSide(color: wood, width: borderStrong)),
  );

  static final outlined = OutlinedButton.styleFrom(
    foregroundColor: ink,
    disabledForegroundColor: mutedText,
    textStyle: buttonText,
    side: const BorderSide(color: wood, width: borderMd),
    shape:
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(radiusMd)),
  );

  /// Material controls and custom game controls share the same foundation.
  static final theme = ThemeData(
    useMaterial3: true,
    pageTransitionsTheme: const PageTransitionsTheme(builders: {
      TargetPlatform.android: PawPageTransitionsBuilder(),
      TargetPlatform.iOS: PawPageTransitionsBuilder(),
    }),
    textTheme: textTheme,
    colorScheme: const ColorScheme.light(
      primary: primaryColor,
      onPrimary: ink,
      secondary: secondaryColor,
      onSecondary: cream,
      tertiary: brand,
      onTertiary: cream,
      surface: cream,
      onSurface: ink,
      error: danger,
      onError: cream,
    ),
    scaffoldBackgroundColor: cream,
    // Gold is too light for thin lines on cream: cursors and focus rings
    // use the darker gold edge.
    textSelectionTheme: const TextSelectionThemeData(
        cursorColor: goldEdge,
        selectionColor: Color(0x66FFC24D),
        selectionHandleColor: goldEdge),
    inputDecorationTheme: const InputDecorationTheme(
        focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: goldEdge, width: 2))),
    disabledColor: mutedText,
    dividerColor: borderSoft,
    elevatedButtonTheme: ElevatedButtonThemeData(style: primary),
    outlinedButtonTheme: OutlinedButtonThemeData(style: outlined),
    textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
      foregroundColor: goldEdge,
      disabledForegroundColor: mutedText,
      textStyle: buttonText,
      shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(radiusMd)),
    )),
    iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
      foregroundColor: ink,
      disabledForegroundColor: mutedText,
      minimumSize: const Size.square(touchTarget),
      iconSize: iconMd,
    )),
    dialogTheme: ThemeData().dialogTheme.copyWith(
          backgroundColor: cream,
          surfaceTintColor: Colors.transparent,
          shape: dialogShape,
          titleTextStyle: title,
          contentTextStyle: bodyText,
          insetPadding: const EdgeInsets.all(spaceLg),
        ),
    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(
          color: ink, borderRadius: BorderRadius.circular(radiusSm)),
      textStyle: captionText.copyWith(color: cream),
      padding:
          const EdgeInsets.symmetric(horizontal: spaceSm, vertical: spaceXs),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: cream,
      selectedColor: gold,
      disabledColor: mutedFill,
      labelStyle: bodyText,
      secondaryLabelStyle: bodyText,
      side: const BorderSide(color: wood, width: borderMd),
      shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(radiusMd)),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.disabled)
              ? mutedText
              : states.contains(WidgetState.selected)
                  ? goldEdge
                  : surfaceRaised),
      trackColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.disabled)
              ? mutedFill
              : states.contains(WidgetState.selected)
                  ? gold
                  : mutedBorder),
    ),
    sliderTheme: const SliderThemeData(
      activeTrackColor: goldEdge,
      inactiveTrackColor: mutedFill,
      thumbColor: goldEdge,
      trackHeight: 5,
      thumbShape: RoundSliderThumbShape(enabledThumbRadius: 8),
      overlayShape: RoundSliderOverlayShape(overlayRadius: 16),
      valueIndicatorTextStyle: buttonText,
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(color: goldEdge),
  );
}

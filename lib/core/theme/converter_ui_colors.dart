import 'package:flutter/material.dart';

import 'palette_colors.dart';

/// Feature-specific colors that follow light/dark theme (not Material defaults).
@immutable
class ConverterUiColors extends ThemeExtension<ConverterUiColors> {
  const ConverterUiColors({
    required this.pageBackground,
    required this.decorOrb,
    required this.card,
    required this.cardShadow,
    required this.ring,
    required this.swapFab,
    required this.onSwapFab,
    required this.button,
    required this.onButton,
    required this.buttonDisabled,
    required this.inputPrefix,
    required this.labelMuted,
    required this.bodyText,
    required this.titleText,
    required this.inputText,
    required this.iconMuted,
    required this.switchInactiveTrack,
  });

  final Color pageBackground;
  final Color decorOrb;
  final Color card;
  final Color cardShadow;
  final Color ring;
  final Color swapFab;
  final Color onSwapFab;
  final Color button;
  final Color onButton;
  final Color buttonDisabled;
  final Color inputPrefix;
  final Color labelMuted;
  final Color bodyText;
  final Color titleText;
  final Color inputText;
  final Color iconMuted;
  final Color switchInactiveTrack;

  static const light = ConverterUiColors(
    pageBackground: LagoonPalette.lightCyan,
    decorOrb: Color(0x6644FFD2),
    card: Color(0xFFF7FDFF),
    cardShadow: Color(0x33000000),
    ring: Color(0xFF2EC4A8),
    swapFab: LagoonPalette.aquamarine,
    onSwapFab: Color(0xFF04332E),
    button: Color(0xFF4A4A4C),
    onButton: Color(0xFFFFFFFF),
    buttonDisabled: Color(0xFFBCC5CA),
    inputPrefix: Color(0xFF3D6B63),
    labelMuted: LagoonPalette.dimGrey,
    bodyText: Color(0xFF1C1C1E),
    titleText: Color(0xFF121416),
    inputText: Color(0xFF121416),
    iconMuted: LagoonPalette.dimGrey,
    switchInactiveTrack: Color(0xFFB8E0ED),
  );

  static const dark = ConverterUiColors(
    pageBackground: MidnightPalette.black,
    decorOrb: Color(0x4D0D00A4),
    card: Color(0xFF05051A),
    cardShadow: Color(0x88000000),
    ring: MidnightPalette.navyElectric,
    swapFab: MidnightPalette.navyElectric,
    onSwapFab: LagoonPalette.lightCyan,
    button: MidnightPalette.navyElectric,
    onButton: LagoonPalette.lightCyan,
    buttonDisabled: Color(0xFF2A2A48),
    inputPrefix: Color(0xFF9FD4FF),
    labelMuted: Color(0xFF9C9CB0),
    bodyText: Color(0xFFECEAFA),
    titleText: Color(0xFFF5F4FF),
    inputText: Color(0xFFF5F4FF),
    iconMuted: Color(0xFF7D7D92),
    switchInactiveTrack: Color(0xFF2A2F45),
  );

  @override
  ConverterUiColors copyWith({
    Color? pageBackground,
    Color? decorOrb,
    Color? card,
    Color? cardShadow,
    Color? ring,
    Color? swapFab,
    Color? onSwapFab,
    Color? button,
    Color? onButton,
    Color? buttonDisabled,
    Color? inputPrefix,
    Color? labelMuted,
    Color? bodyText,
    Color? titleText,
    Color? inputText,
    Color? iconMuted,
    Color? switchInactiveTrack,
  }) {
    return ConverterUiColors(
      pageBackground: pageBackground ?? this.pageBackground,
      decorOrb: decorOrb ?? this.decorOrb,
      card: card ?? this.card,
      cardShadow: cardShadow ?? this.cardShadow,
      ring: ring ?? this.ring,
      swapFab: swapFab ?? this.swapFab,
      onSwapFab: onSwapFab ?? this.onSwapFab,
      button: button ?? this.button,
      onButton: onButton ?? this.onButton,
      buttonDisabled: buttonDisabled ?? this.buttonDisabled,
      inputPrefix: inputPrefix ?? this.inputPrefix,
      labelMuted: labelMuted ?? this.labelMuted,
      bodyText: bodyText ?? this.bodyText,
      titleText: titleText ?? this.titleText,
      inputText: inputText ?? this.inputText,
      iconMuted: iconMuted ?? this.iconMuted,
      switchInactiveTrack: switchInactiveTrack ?? this.switchInactiveTrack,
    );
  }

  @override
  ThemeExtension<ConverterUiColors> lerp(
    covariant ThemeExtension<ConverterUiColors>? other,
    double t,
  ) {
    if (other is! ConverterUiColors) return this;
    return ConverterUiColors(
      pageBackground: Color.lerp(pageBackground, other.pageBackground, t)!,
      decorOrb: Color.lerp(decorOrb, other.decorOrb, t)!,
      card: Color.lerp(card, other.card, t)!,
      cardShadow: Color.lerp(cardShadow, other.cardShadow, t)!,
      ring: Color.lerp(ring, other.ring, t)!,
      swapFab: Color.lerp(swapFab, other.swapFab, t)!,
      onSwapFab: Color.lerp(onSwapFab, other.onSwapFab, t)!,
      button: Color.lerp(button, other.button, t)!,
      onButton: Color.lerp(onButton, other.onButton, t)!,
      buttonDisabled: Color.lerp(buttonDisabled, other.buttonDisabled, t)!,
      inputPrefix: Color.lerp(inputPrefix, other.inputPrefix, t)!,
      labelMuted: Color.lerp(labelMuted, other.labelMuted, t)!,
      bodyText: Color.lerp(bodyText, other.bodyText, t)!,
      titleText: Color.lerp(titleText, other.titleText, t)!,
      inputText: Color.lerp(inputText, other.inputText, t)!,
      iconMuted: Color.lerp(iconMuted, other.iconMuted, t)!,
      switchInactiveTrack: Color.lerp(
        switchInactiveTrack,
        other.switchInactiveTrack,
        t,
      )!,
    );
  }
}

extension ConverterUiColorsX on BuildContext {
  ConverterUiColors get converterColors {
    final ext = Theme.of(this).extension<ConverterUiColors>();
    if (ext != null) return ext;
    return Theme.of(this).brightness == Brightness.dark
        ? ConverterUiColors.dark
        : ConverterUiColors.light;
  }
}

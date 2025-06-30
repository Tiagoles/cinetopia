part of 'app_theme.dart';

Gradient getGradientPrimaryLight(ColorScheme scheme){
  return LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [scheme.primaryContainer, scheme.secondaryContainer],
  );
}

Gradient getGradientPrimary(ColorScheme scheme){
  return LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [scheme.primary, scheme.secondary],
  );
}

Gradient getGradientError(ColorScheme scheme){
  return LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [scheme.errorContainer, scheme.error],
  );
}

ColorFamily getThemeColor(BuildContext context, ExtendedColor color) {
  final brightness = Theme.of(context).brightness;
  final map = {
    Brightness.light: color.light,
    Brightness.dark: color.dark,
  };
  return map[brightness]!;
}

Color lightColor(Color color){
  return Color.alphaBlend(Colors.white.withValues(alpha: 0.5), color);
}

Color hoverColor(Color color){
  return Color.alphaBlend(Colors.white.withValues(alpha: 0.2), color);
}

ElevatedButtonThemeData _getElevatedButtonTheme(ColorScheme scheme){
  return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
          textStyle: TextStyle(color: scheme.surface, fontWeight: FontWeight.normal, fontSize: 14.0),
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(3.2)),
          ),
          backgroundColor: scheme.primary
      )
  );
}

InputDecorationTheme _getInputDecorationTheme(ColorScheme scheme){
  return InputDecorationTheme(
      filled: true,
      fillColor: scheme.surfaceContainerLowest,
      iconColor: scheme.outline,
      disabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
              width: 1,
              color: scheme.outlineVariant
          )
      ),
      labelStyle: TextStyle(color: scheme.outline, fontWeight: FontWeight.normal, fontSize: 4),
      hintStyle: TextStyle(
        color: scheme.outline,
      ),
      contentPadding: EdgeInsets.fromLTRB(12,6,12,6)
  );
}

(ColorScheme, CustomThemeExtension) getNormalAndCustomColors(BuildContext context){
  final colors = Theme.of(context).colorScheme;
  final customColors = Theme.of(context).extension<CustomThemeExtension>()!;
  return (colors, customColors);
}

TextTheme createTextTheme(
    BuildContext context, String bodyFontString, String displayFontString) {
  TextTheme baseTextTheme = Theme.of(context).textTheme;
  TextTheme bodyTextTheme = GoogleFonts.getTextTheme(bodyFontString, baseTextTheme);
  TextTheme displayTextTheme =
  GoogleFonts.getTextTheme(displayFontString, baseTextTheme);
  TextTheme textTheme = displayTextTheme.copyWith(
    bodyLarge: bodyTextTheme.bodyLarge,
    bodyMedium: bodyTextTheme.bodyMedium,
    bodySmall: bodyTextTheme.bodySmall,
    labelLarge: bodyTextTheme.labelLarge,
    labelMedium: bodyTextTheme.labelMedium,
    labelSmall: bodyTextTheme.labelSmall,
  );
  return textTheme;
}

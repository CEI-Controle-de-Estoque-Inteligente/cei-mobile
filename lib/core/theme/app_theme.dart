import 'package:flutter/material.dart';

import 'app_tokens.dart';

/// Cores semânticas de status de estoque, disponíveis nos dois temas.
/// Mesma escala do CEI SaaS: OK, Atenção, Baixo e Crítico.
@immutable
class StockStatusColors extends ThemeExtension<StockStatusColors> {
  const StockStatusColors({
    required this.ok,
    required this.attention,
    required this.low,
    required this.critical,
  });

  final Color ok;
  final Color attention;
  final Color low;
  final Color critical;

  @override
  StockStatusColors copyWith({Color? ok, Color? attention, Color? low, Color? critical}) {
    return StockStatusColors(
      ok: ok ?? this.ok,
      attention: attention ?? this.attention,
      low: low ?? this.low,
      critical: critical ?? this.critical,
    );
  }

  @override
  StockStatusColors lerp(ThemeExtension<StockStatusColors>? other, double t) {
    if (other is! StockStatusColors) return this;
    return StockStatusColors(
      ok: Color.lerp(ok, other.ok, t)!,
      attention: Color.lerp(attention, other.attention, t)!,
      low: Color.lerp(low, other.low, t)!,
      critical: Color.lerp(critical, other.critical, t)!,
    );
  }
}

abstract final class AppTheme {
  static ThemeData get light => _build(Brightness.light);
  static ThemeData get dark => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final isDark = brightness == Brightness.dark;

    // Parte das cores do SaaS e fixa os papéis principais, para o Material
    // não "inventar" tons diferentes da marca.
    final base = ColorScheme.fromSeed(seedColor: AppColors.brand, brightness: brightness);
    final colorScheme = isDark
        ? base.copyWith(
            primary: const Color(0xFF6FD1B4),
            onPrimary: const Color(0xFF00382D),
            primaryContainer: AppColors.brandDark,
            onPrimaryContainer: const Color(0xFFCFF3E7),
            secondary: AppColors.accent,
            onSecondary: AppColors.ink,
            secondaryContainer: const Color(0xFF4A3D00),
            onSecondaryContainer: const Color(0xFFFFEFB3),
            surface: AppColors.darkBackground,
            onSurface: const Color(0xFFE6EFEB),
            onSurfaceVariant: const Color(0xFFA9BDB5),
            surfaceContainerLowest: const Color(0xFF081613),
            surfaceContainerLow: const Color(0xFF102823),
            surfaceContainer: AppColors.darkSurface,
            surfaceContainerHigh: const Color(0xFF183A33),
            surfaceContainerHighest: const Color(0xFF1E453D),
            outline: const Color(0xFF5E7A72),
            outlineVariant: const Color(0xFF2E4B44),
            error: const Color(0xFFFF8A80),
            onError: const Color(0xFF5A0D08),
            errorContainer: const Color(0xFF7A1A12),
            onErrorContainer: const Color(0xFFFDECEA),
          )
        : base.copyWith(
            primary: AppColors.brand,
            onPrimary: Colors.white,
            primaryContainer: const Color(0xFFCFE8DF),
            onPrimaryContainer: AppColors.brandDark,
            secondary: AppColors.accent,
            onSecondary: AppColors.ink,
            secondaryContainer: const Color(0xFFFFF1BF),
            onSecondaryContainer: AppColors.ink,
            tertiaryContainer: AppColors.successBackground,
            onTertiaryContainer: const Color(0xFF14532D),
            surface: AppColors.lightBackground,
            onSurface: AppColors.ink,
            onSurfaceVariant: AppColors.inkSoft,
            surfaceContainerLowest: AppColors.lightSurface,
            surfaceContainerLow: AppColors.lightSurface,
            surfaceContainer: const Color(0xFFF4F7F5),
            surfaceContainerHigh: const Color(0xFFEEF3F0),
            surfaceContainerHighest: const Color(0xFFDDE6E2),
            outline: AppColors.inkSoft,
            outlineVariant: AppColors.line,
            error: AppColors.error,
            onError: Colors.white,
            errorContainer: AppColors.errorBackground,
            onErrorContainer: AppColors.error,
          );

    final baseText = isDark
        ? Typography.material2021().white
        : Typography.material2021().black;

    final textTheme = baseText.copyWith(
      headlineMedium: baseText.headlineMedium?.copyWith(
        fontWeight: FontWeight.w700,
      ),
      titleLarge: baseText.titleLarge?.copyWith(fontWeight: FontWeight.w600),
      labelLarge: baseText.labelLarge?.copyWith(fontWeight: FontWeight.w600),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      textTheme: textTheme,
      scaffoldBackgroundColor: colorScheme.surface,
      appBarTheme: AppBarTheme(
        centerTitle: false,
        elevation: AppElevation.none,
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        surfaceTintColor: Colors.transparent,
      ),
      cardTheme: CardThemeData(
        elevation: AppElevation.none,
        color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.mdAll,
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
        margin: EdgeInsets.zero,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        indicatorColor: AppColors.accent,
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected) ? AppColors.ink : colorScheme.onSurfaceVariant,
          ),
        ),
      ),
      // Item selecionado com o amarelo da etiqueta, como o menu do SaaS.
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        indicatorColor: AppColors.accent,
        selectedIconTheme: const IconThemeData(color: AppColors.ink),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.accent,
        foregroundColor: AppColors.ink,
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(color: colorScheme.primary),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isDark ? colorScheme.surfaceContainerHighest : AppColors.lightSurface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.md,
        ),
        border: OutlineInputBorder(
          borderRadius: AppRadius.mdAll,
          borderSide: BorderSide(color: colorScheme.outlineVariant, width: 1.5),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppRadius.mdAll,
          borderSide: BorderSide(color: colorScheme.outlineVariant, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadius.mdAll,
          borderSide: BorderSide(color: colorScheme.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: AppRadius.mdAll,
          borderSide: BorderSide(color: colorScheme.error),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(64, AppSizes.minTouchTarget),
          shape: const RoundedRectangleBorder(borderRadius: AppRadius.mdAll),
        ),
      ),
      // Botão secundário com borda de 2px na cor do texto, igual ao SaaS.
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(64, AppSizes.minTouchTarget),
          shape: const RoundedRectangleBorder(borderRadius: AppRadius.mdAll),
          foregroundColor: colorScheme.onSurface,
          side: BorderSide(color: colorScheme.onSurface, width: 2),
        ),
      ),
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
      ),
      extensions: const [
        StockStatusColors(
          ok: AppColors.success,
          attention: AppColors.attention,
          low: AppColors.warning,
          critical: AppColors.danger,
        ),
      ],
    );
  }
}

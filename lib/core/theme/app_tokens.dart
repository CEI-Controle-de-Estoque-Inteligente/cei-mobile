import 'package:flutter/material.dart';

/// Tokens do Design System CEI.
/// Nenhuma tela deve usar valores "soltos": tudo vem daqui ou do Theme.
///
/// As cores são as mesmas do CEI SaaS (apps/web/src/estilos.css), para que o
/// app e o sistema web pareçam o mesmo produto.
abstract final class AppColors {
  // Identidade CEI: verde-escuro + etiqueta amarela de preço
  static const Color brand = Color(0xFF0F6B58); // primaria
  static const Color brandDark = Color(0xFF0A4F41); // primaria-escura
  static const Color accent = Color(0xFFFFD23F); // etiqueta

  // Texto e linhas
  static const Color ink = Color(0xFF14231E); // tinta
  static const Color inkSoft = Color(0xFF4B5D57); // tinta-suave
  static const Color line = Color(0xFFC9D6D0); // linha

  // Semânticas de estoque (mesma escala do SaaS)
  static const Color success = Color(0xFF2E9E5B); // estoque-ok
  static const Color attention = Color(0xFFE8B400); // estoque-atencao
  static const Color warning = Color(0xFFE07B1F); // estoque-baixo
  static const Color danger = Color(0xFFC8352B); // estoque-critico

  // Erros de formulário
  static const Color error = Color(0xFFB42318); // erro
  static const Color errorBackground = Color(0xFFFDECEA); // erro-fundo
  static const Color successBackground = Color(0xFFE3F4EA); // sucesso-fundo

  // Superfícies
  static const Color lightBackground = Color(0xFFE9EFEC); // fundo
  static const Color lightSurface = Color(0xFFFFFFFF); // superficie
  static const Color darkBackground = Color(0xFF0C1F1B);
  static const Color darkSurface = Color(0xFF13302A);
}

abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;
}

abstract final class AppRadius {
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 20;

  static const BorderRadius smAll = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius mdAll = BorderRadius.all(Radius.circular(md));
  static const BorderRadius lgAll = BorderRadius.all(Radius.circular(lg));
}

abstract final class AppElevation {
  static const double none = 0;
  static const double low = 1;
  static const double medium = 3;
}

abstract final class AppSizes {
  /// Alvo de toque mínimo (acessibilidade - C1.5).
  static const double minTouchTarget = 48;
  static const double maxContentWidth = 480;
}

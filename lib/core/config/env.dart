/// Configuração lida em tempo de build via --dart-define-from-file=.env
/// (as chaves NUNCA ficam no código nem no repositório - C5.5).
abstract final class Env {
  static const String supabaseUrl = String.fromEnvironment('SUPABASE_URL');
  static const String supabaseKey = String.fromEnvironment('SUPABASE_KEY');

  /// Endereço público da versão web (GitHub Pages).
  static const String webUrl = 'https://cei-controle-de-estoque-inteligente.github.io/cei-mobile/';

  /// Link que abre o app Android/iOS a partir do e-mail (deep link).
  static const String deepLinkAuth = 'br.senai.cei://login-callback';

  static bool get isConfigured =>
      supabaseUrl.isNotEmpty && supabaseKey.isNotEmpty;
}

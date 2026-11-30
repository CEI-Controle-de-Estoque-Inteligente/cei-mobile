import 'package:flutter/foundation.dart';

import '../../../core/errors/app_exception.dart';
import '../../../data/repositories/auth_repository.dart';

/// Pede o e-mail de recuperação de senha (link enviado pelo Supabase).
class RecuperacaoViewModel extends ChangeNotifier {
  RecuperacaoViewModel(this._auth);

  final AuthRepository _auth;

  bool _carregando = false;
  String? _erro;
  String? _emailEnviado;
  bool _disposed = false;

  bool get carregando => _carregando;
  String? get erro => _erro;

  /// Preenchido depois que o e-mail foi enviado.
  String? get emailEnviado => _emailEnviado;

  Future<bool> enviar(String email) async {
    _carregando = true;
    _erro = null;
    _notify();
    try {
      await _auth.enviarLinkRecuperacao(email);
      _emailEnviado = email.trim();
      return true;
    } on AppException catch (e) {
      _erro = e.message;
      return false;
    } finally {
      _carregando = false;
      _notify();
    }
  }

  void usarOutroEmail() {
    _emailEnviado = null;
    _notify();
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

/// Define a nova senha depois que o usuário abre o link do e-mail.
class NovaSenhaViewModel extends ChangeNotifier {
  NovaSenhaViewModel(this._auth);

  final AuthRepository _auth;

  bool _salvando = false;
  String? _erro;
  bool _disposed = false;

  bool get salvando => _salvando;
  String? get erro => _erro;

  Future<bool> salvar(String novaSenha) async {
    _salvando = true;
    _erro = null;
    _notify();
    try {
      await _auth.definirNovaSenha(novaSenha);
      return true;
    } on AppException catch (e) {
      _erro = e.message;
      return false;
    } finally {
      _salvando = false;
      _notify();
    }
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

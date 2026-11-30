import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/router/app_routes.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/utils/validators.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../shared/widgets/app_feedback.dart';
import '../../../shared/widgets/cei_button.dart';
import '../../../shared/widgets/cei_text_field.dart';
import '../../../shared/widgets/responsive_body.dart';
import '../viewmodels/recuperacao_viewmodel.dart';
import '../viewmodels/session_viewmodel.dart';

/// Aberta pelo link de recuperação de senha do e-mail.
class NovaSenhaView extends StatelessWidget {
  const NovaSenhaView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => NovaSenhaViewModel(context.read<AuthRepository>()),
      child: const _NovaSenhaForm(),
    );
  }
}

class _NovaSenhaForm extends StatefulWidget {
  const _NovaSenhaForm();

  @override
  State<_NovaSenhaForm> createState() => _NovaSenhaFormState();
}

class _NovaSenhaFormState extends State<_NovaSenhaForm> {
  final _formKey = GlobalKey<FormState>();
  final _senha = TextEditingController();
  final _confirmar = TextEditingController();

  @override
  void dispose() {
    _senha.dispose();
    _confirmar.dispose();
    super.dispose();
  }

  Future<void> _salvar() async {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final vm = context.read<NovaSenhaViewModel>();
    final session = context.read<SessionViewModel>();
    final ok = await vm.salvar(_senha.text);
    if (!mounted) return;
    if (!ok) {
      AppFeedback.error(context, vm.erro!);
      return;
    }
    AppFeedback.success(context, 'Senha alterada. Você já está conectado.');
    session.novaSenhaDefinida();
    context.go(AppRoutes.inicio);
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<NovaSenhaViewModel>();
    final textTheme = Theme.of(context).textTheme;

    return PopScope(
      canPop: false, // a senha precisa ser definida (ou o usuário sai da conta)
      child: Scaffold(
        appBar: AppBar(title: const Text('Criar nova senha'), automaticallyImplyLeading: false),
        body: ResponsiveBody(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('Escolha a nova senha da sua conta.', style: textTheme.bodyLarge),
                const SizedBox(height: AppSpacing.lg),
                CeiTextField(
                  controller: _senha,
                  label: 'Nova senha',
                  helper: 'Mínimo de 8 caracteres, com letras e números',
                  prefixIcon: Icons.lock_reset,
                  obscureText: true,
                  autofillHints: const [AutofillHints.newPassword],
                  validator: Validators.strongPassword,
                ),
                const SizedBox(height: AppSpacing.md),
                CeiTextField(
                  controller: _confirmar,
                  label: 'Confirmar nova senha',
                  prefixIcon: Icons.lock_reset,
                  obscureText: true,
                  validator: Validators.confirmPassword(() => _senha.text),
                  onFieldSubmitted: (_) => _salvar(),
                ),
                const SizedBox(height: AppSpacing.lg),
                CeiButton(label: 'Salvar nova senha', icon: Icons.check, isLoading: vm.salvando, onPressed: _salvar),
                const SizedBox(height: AppSpacing.sm),
                CeiButton(
                  label: 'Cancelar e sair da conta',
                  variant: CeiButtonVariant.text,
                  onPressed: vm.salvando ? null : () => context.read<SessionViewModel>().sair(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_tokens.dart';
import '../../../core/utils/validators.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../shared/widgets/app_feedback.dart';
import '../../../shared/widgets/cei_button.dart';
import '../../../shared/widgets/cei_text_field.dart';
import '../../../shared/widgets/responsive_body.dart';
import '../viewmodels/recuperacao_viewmodel.dart';

class RecuperarSenhaView extends StatelessWidget {
  const RecuperarSenhaView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => RecuperacaoViewModel(context.read<AuthRepository>()),
      child: const _RecuperarSenhaBody(),
    );
  }
}

class _RecuperarSenhaBody extends StatefulWidget {
  const _RecuperarSenhaBody();

  @override
  State<_RecuperarSenhaBody> createState() => _RecuperarSenhaBodyState();
}

class _RecuperarSenhaBodyState extends State<_RecuperarSenhaBody> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _enviar() async {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final vm = context.read<RecuperacaoViewModel>();
    final ok = await vm.enviar(_email.text);
    if (!mounted) return;
    ok ? AppFeedback.success(context, 'E-mail enviado para ${vm.emailEnviado}') : AppFeedback.error(context, vm.erro!);
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<RecuperacaoViewModel>();
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Recuperar senha')),
      body: ResponsiveBody(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: vm.emailEnviado == null
              ? Form(
                  key: _formKey,
                  child: Column(
                    key: const ValueKey('pedir'),
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Icon(Icons.lock_reset, size: 56),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        'Informe o e-mail da sua conta. Vamos enviar um link para você criar uma nova senha.',
                        style: textTheme.bodyLarge,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      CeiTextField(
                        controller: _email,
                        label: 'E-mail',
                        prefixIcon: Icons.email_outlined,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.send,
                        autofillHints: const [AutofillHints.email],
                        validator: Validators.email,
                        onFieldSubmitted: (_) => _enviar(),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      CeiButton(
                        label: 'Enviar link',
                        icon: Icons.send_outlined,
                        isLoading: vm.carregando,
                        onPressed: _enviar,
                      ),
                    ],
                  ),
                )
              : Column(
                  key: const ValueKey('enviado'),
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Icon(Icons.mark_email_read_outlined, size: 56),
                    const SizedBox(height: AppSpacing.md),
                    Text('Confira seu e-mail', style: textTheme.titleLarge, textAlign: TextAlign.center),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'Enviamos um link para ${vm.emailEnviado}. Abra o e-mail neste mesmo aparelho e toque em '
                      '"Reset password": o CEI abre direto na tela para criar a nova senha.',
                      style: textTheme.bodyLarge,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'Não chegou? Veja a caixa de spam ou aguarde alguns minutos antes de pedir de novo.',
                      style: textTheme.bodySmall,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    CeiButton(label: 'Voltar ao login', icon: Icons.login, onPressed: () => context.pop()),
                    const SizedBox(height: AppSpacing.sm),
                    CeiButton(
                      label: 'Usar outro e-mail',
                      variant: CeiButtonVariant.text,
                      onPressed: vm.usarOutroEmail,
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

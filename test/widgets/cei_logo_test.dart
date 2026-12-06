import 'package:cei_mobile/core/theme/app_theme.dart';
import 'package:cei_mobile/shared/widgets/cei_logo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _emCaixa(double altura, {double size = 96}) => MaterialApp(
  theme: AppTheme.light,
  home: Scaffold(
    body: Center(
      child: SizedBox(width: 293, height: altura, child: CeiLogo(size: size)),
    ),
  ),
);

void main() {
  testWidgets('logo diminui sem estourar quando falta altura (animação Hero)', (tester) async {
    for (final altura in [158.0, 120.0, 80.0]) {
      await tester.pumpWidget(_emCaixa(altura));
      expect(tester.takeException(), isNull, reason: 'overflow com altura $altura');
    }
  });

  testWidgets('logo mantém o tamanho normal quando há espaço', (tester) async {
    await tester.pumpWidget(_emCaixa(600, size: 72));
    expect(tester.takeException(), isNull);
    final etiqueta = tester.getSize(find.byType(EtiquetaCei));
    expect(etiqueta, const Size(72 * CeiLogo.proporcao, 72));
  });

  testWidgets('logo usa a etiqueta amarela do CEI SaaS e é anunciado por leitores de tela', (tester) async {
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(_emCaixa(600, size: 72));
    expect(find.byType(EtiquetaCei), findsOneWidget);
    expect(find.bySemanticsLabel('Logotipo CEI - Controle de Estoque Inteligente'), findsOneWidget);
    semantics.dispose();
  });
}

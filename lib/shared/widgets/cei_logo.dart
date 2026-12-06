import 'package:flutter/material.dart';

import '../../core/theme/app_tokens.dart';

/// Marca do CEI: a etiqueta amarela de preço com "CEI", a mesma do CEI SaaS
/// (componente `Etiqueta` do apps/web). Componente reutilizável (C1.3).
///
/// [size] é a altura da etiqueta; a largura acompanha a proporção da marca.
class CeiLogo extends StatelessWidget {
  const CeiLogo({super.key, this.size = 72, this.showName = true});

  final double size;
  final bool showName;

  /// Largura da etiqueta em relação à altura (mesma proporção do SaaS).
  static const double proporcao = 2.1;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    // FittedBox: quando falta altura (ex.: durante a animação Hero entre a
    // splash e o login), o logo diminui em vez de estourar o layout.
    return Semantics(
      label: 'Logotipo CEI - Controle de Estoque Inteligente',
      excludeSemantics: true,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            EtiquetaCei(altura: size),
            if (showName) ...[
              const SizedBox(height: AppSpacing.md),
              Text(
                'Controle de Estoque Inteligente',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: colors.onSurface,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Só a etiqueta (sem o nome por extenso). O furo é vazado de verdade, então
/// funciona sobre qualquer fundo (claro, escuro ou verde da marca).
class EtiquetaCei extends StatelessWidget {
  const EtiquetaCei({super.key, this.altura = 40});

  final double altura;

  @override
  Widget build(BuildContext context) {
    final largura = altura * CeiLogo.proporcao;
    return SizedBox(
      width: largura,
      height: altura,
      child: CustomPaint(
        painter: const _EtiquetaPainter(),
        child: Padding(
          // Espaço à direita para a ponta e o furo da etiqueta.
          padding: EdgeInsets.only(left: altura * 0.3, right: altura * 0.72),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              'CEI',
              maxLines: 1,
              style: TextStyle(
                color: AppColors.ink,
                fontSize: altura * 0.6,
                fontWeight: FontWeight.w900,
                letterSpacing: -altura * 0.012,
                height: 1,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _EtiquetaPainter extends CustomPainter {
  const _EtiquetaPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final h = size.height;
    final w = size.width;
    final ponta = h * 0.45; // comprimento da ponta triangular
    final raio = h * 0.125; // cantos arredondados do lado esquerdo

    final corpo = Path()
      ..moveTo(raio, 0)
      ..lineTo(w - ponta, 0)
      ..lineTo(w, h / 2)
      ..lineTo(w - ponta, h)
      ..lineTo(raio, h)
      ..arcToPoint(Offset(0, h - raio), radius: Radius.circular(raio))
      ..lineTo(0, raio)
      ..arcToPoint(Offset(raio, 0), radius: Radius.circular(raio))
      ..close();

    // Furo vazado com preenchimento par-ímpar (funciona igual no Android,
    // iOS e web; o Path.combine não aparecia na versão web).
    final etiqueta = corpo
      ..addOval(
        Rect.fromCircle(center: Offset(w - h * 0.44, h / 2), radius: h * 0.09),
      )
      ..fillType = PathFillType.evenOdd;

    canvas.drawPath(etiqueta, Paint()..color = AppColors.accent);
  }

  @override
  bool shouldRepaint(_EtiquetaPainter oldDelegate) => false;
}

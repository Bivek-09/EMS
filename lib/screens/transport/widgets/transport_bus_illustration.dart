import 'package:flutter/material.dart';

/// Flat vector recreation of the school bus shown in the Stitch reference.
/// The illustration uses the same fixed brand colours as the original SVG, so
/// it intentionally does not follow the active app theme.
class TransportBusIllustration extends StatelessWidget {
  const TransportBusIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 280,
      height: 120,
      child: CustomPaint(painter: _BusPainter()),
    );
  }
}

class _BusPainter extends CustomPainter {
  const _BusPainter();

  static const Color _body = Color(0xFF1E3A8A);
  static const Color _crimson = Color(0xFF7B1123);
  static const Color _window = Color(0xFFDBEAFE);
  static const Color _windshield = Color(0xFF93C5FD);
  static const Color _wheel = Color(0xFF352F31);
  static const Color _rim = Color(0xFFEAE0E2);
  static const Color _shadow = Color(0xFFEAE0E2);
  static const Color _yellow = Color(0xFFFACC15);
  static const Color _roofLight = Color(0xFFEAB308);
  static const Color _rearLight = Color(0xFFBA1A1A);
  static const Color _badge = Color(0xFFF6EBED);

  @override
  void paint(Canvas canvas, Size size) {
    final scaleX = size.width / 280;
    final scaleY = size.height / 120;
    canvas.save();
    canvas.scale(scaleX, scaleY);

    canvas.drawOval(Rect.fromLTWH(30, 106, 220, 12), Paint()..color = _shadow);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(25, 24, 220, 72),
        const Radius.circular(14),
      ),
      Paint()..color = _body,
    );

    final trim = Path()
      ..moveTo(25, 68)
      ..lineTo(245, 68)
      ..lineTo(245, 82)
      ..cubicTo(245, 89.73, 238.73, 96, 231, 96)
      ..lineTo(39, 96)
      ..cubicTo(31.27, 96, 25, 89.73, 25, 82)
      ..close();
    canvas.drawPath(trim, Paint()..color = Colors.white);

    canvas.drawRect(Rect.fromLTWH(25, 62, 220, 6), Paint()..color = _crimson);

    for (final x in [36.0, 66.0, 96.0, 126.0, 156.0]) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x, 32, 24, 26),
          const Radius.circular(4),
        ),
        Paint()..color = _window,
      );
    }

    final windshield = Path()
      ..moveTo(205, 32)
      ..lineTo(232, 32)
      ..cubicTo(237, 32, 242, 36, 244, 42)
      ..lineTo(245, 58)
      ..lineTo(205, 58)
      ..close();
    canvas.drawPath(windshield, Paint()..color = _windshield);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(110, 74, 60, 12),
        const Radius.circular(3),
      ),
      Paint()..color = _badge,
    );
    _drawText(
      canvas,
      'GURAS EMS',
      offset: const Offset(140, 83),
      fontSize: 8,
      fontWeight: FontWeight.w700,
      color: _crimson,
      textAlign: TextAlign.center,
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(242, 72, 4, 10),
        const Radius.circular(1),
      ),
      Paint()..color = _yellow,
    );
    canvas.drawCircle(
      const Offset(242, 85),
      4,
      Paint()..color = const Color(0xFFFFDADA),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(24, 74, 3, 8),
        const Radius.circular(1),
      ),
      Paint()..color = _rearLight,
    );

    for (final x in [68.0, 198.0]) {
      canvas.drawCircle(Offset(x, 96), 16, Paint()..color = _wheel);
      canvas.drawCircle(Offset(x, 96), 8, Paint()..color = _rim);
      canvas.drawCircle(Offset(x, 96), 3, Paint()..color = _crimson);
    }

    for (final x in [45.0, 225.0]) {
      canvas.drawCircle(Offset(x, 22), 2.5, Paint()..color = _roofLight);
    }

    canvas.restore();
  }

  void _drawText(
    Canvas canvas,
    String text, {
    required Offset offset,
    required double fontSize,
    required FontWeight fontWeight,
    required Color color,
    TextAlign textAlign = TextAlign.left,
  }) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          fontFamily: 'PlusJakartaSans',
          fontSize: fontSize,
          fontWeight: fontWeight,
          color: color,
        ),
      ),
      textAlign: textAlign,
      textDirection: TextDirection.ltr,
    )..layout();
    painter.paint(
      canvas,
      offset - Offset(painter.width / 2, painter.height / 2),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

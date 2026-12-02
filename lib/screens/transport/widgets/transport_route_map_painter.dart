import 'package:flutter/material.dart';

/// Stylised map canvas behind the live route card. It intentionally mirrors the
/// inline SVG from the Stitch reference instead of depending on a map SDK.
class TransportRouteMapPainter extends CustomPainter {
  const TransportRouteMapPainter({required this.trafficOn});

  final bool trafficOn;

  static const Color _land = Color(0xFFF1F5F3);
  static const Color _park = Color(0xFFD8EDD9);
  static const Color _river = Color(0xFFBFDBFE);
  static const Color _road = Colors.white;
  static const Color _route = Color(0xFF7B1123);
  static const Color _routeGlow = Color(0xFFFFDADA);
  static const Color _muted = Color(0xFF574142);
  static const Color _dot = Color(0xFF8B7171);
  static const Color _error = Color(0xFFBA1A1A);

  @override
  void paint(Canvas canvas, Size size) {
    final scaleX = size.width / 360;
    final scaleY = size.height / 280;
    canvas.save();
    canvas.scale(scaleX, scaleY);

    canvas.drawRect(Rect.fromLTWH(0, 0, 360, 280), Paint()..color = _land);

    _drawParks(canvas);

    final roadPaint = Paint()
      ..color = _road
      ..strokeWidth = 3;
    for (final y in [60.0, 140.0, 210.0]) {
      canvas.drawLine(Offset(0, y), Offset(360, y), roadPaint);
    }
    for (final x in [60.0, 170.0, 270.0]) {
      canvas.drawLine(Offset(x, 0), Offset(x, 280), roadPaint);
    }
    canvas.drawLine(
      const Offset(20, 230),
      const Offset(340, 90),
      Paint()
        ..color = _road
        ..strokeWidth = 4,
    );

    final river = Path()
      ..moveTo(-10, 190)
      ..cubicTo(100, 180, 160, 260, 370, 240);
    canvas.drawPath(
      river,
      Paint()
        ..color = _river.withValues(alpha: 0.7)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 10
        ..strokeCap = StrokeCap.round,
    );

    _dashedLine(
      canvas,
      const Offset(40, 45),
      const Offset(90, 90),
      Paint()
        ..color = _routeGlow
        ..strokeWidth = 5
        ..strokeCap = StrokeCap.round,
    );

    final routePath = Path()
      ..moveTo(90, 90)
      ..quadraticBezierTo(140, 100, 175, 140)
      ..quadraticBezierTo(210, 170, 260, 180)
      ..quadraticBezierTo(290, 200, 310, 230);

    canvas.drawPath(
      routePath,
      Paint()
        ..color = _route
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
    canvas.drawPath(
      routePath,
      Paint()
        ..color = _routeGlow
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
    if (trafficOn) {
      canvas.drawPath(
        routePath,
        Paint()
          ..color = const Color(0xFFF59E0B).withValues(alpha: 0.55)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 10
          ..strokeCap = StrokeCap.round,
      );
    }

    _stop(canvas, const Offset(40, 45), _muted, 5, whiteCenter: true);
    _label(
      canvas,
      'City Center',
      const Offset(48, 42),
      9,
      _muted,
      fontWeight: FontWeight.w600,
    );

    const busPosition = Offset(125, 105);
    canvas.drawCircle(
      busPosition,
      16,
      Paint()..color = _route.withValues(alpha: 0.3),
    );
    canvas.drawCircle(busPosition, 11, Paint()..color = _route);
    canvas.drawCircle(
      busPosition,
      11,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
    _label(
      canvas,
      'BUS',
      busPosition,
      8,
      Colors.white,
      fontWeight: FontWeight.w700,
      center: true,
    );

    _tag(canvas, const Offset(130, 84), '34 km/h');

    _stop(canvas, const Offset(175, 140), _error, 7, whiteStroke: true);
    canvas.drawCircle(
      const Offset(175, 140),
      14,
      Paint()..color = _route.withValues(alpha: 0.25),
    );
    _label(
      canvas,
      'Ratna Park [YOU]',
      const Offset(187, 144),
      10,
      _error,
      fontWeight: FontWeight.w700,
    );

    for (final stop in [
      (const Offset(215, 160), 'New Baneshwor'),
      (const Offset(260, 180), 'Maitighar'),
      (const Offset(285, 205), 'Koteshwor'),
    ]) {
      _stop(canvas, stop.$1, _dot, 5, whiteStroke: true, radiusStroke: 1.5);
      if (stop.$2.isNotEmpty) {
        _label(
          canvas,
          stop.$2,
          stop.$1 + const Offset(9, 3),
          8,
          _muted,
          fontWeight: FontWeight.w500,
        );
      }
    }

    const campus = Offset(310, 230);
    canvas.drawCircle(campus, 8, Paint()..color = _route);
    canvas.drawCircle(
      campus,
      8,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
    _label(
      canvas,
      'SCHOOL',
      const Offset(310, 230),
      7,
      Colors.white,
      fontWeight: FontWeight.w700,
      center: true,
    );
    _label(
      canvas,
      'School Campus',
      const Offset(322, 234),
      9,
      _route,
      fontWeight: FontWeight.w700,
    );

    canvas.restore();
  }

  void _drawParks(Canvas canvas) {
    final paint = Paint()..color = _park.withValues(alpha: 0.8);

    final topLeft = Path()
      ..moveTo(10, 20)
      ..quadraticBezierTo(50, 15, 70, 50)
      ..quadraticBezierTo(90, 85, 40, 100)
      ..quadraticBezierTo(15, 80, 15, 60)
      ..close();

    final topRight = Path()
      ..moveTo(260, 40)
      ..quadraticBezierTo(320, 20, 340, 70)
      ..quadraticBezierTo(360, 110, 310, 130)
      ..quadraticBezierTo(260, 110, 250, 80)
      ..close();

    final bottom = Path()
      ..moveTo(130, 180)
      ..quadraticBezierTo(180, 170, 190, 220)
      ..quadraticBezierTo(200, 260, 140, 260)
      ..quadraticBezierTo(110, 240, 110, 210)
      ..close();

    canvas
      ..drawPath(topLeft, paint)
      ..drawPath(topRight, paint)
      ..drawPath(bottom, paint);
  }

  void _dashedLine(Canvas canvas, Offset start, Offset end, Paint paint) {
    const dash = 4.0;
    const gap = 4.0;
    final distance = (end - start).distance;
    final direction = (end - start) / distance;
    var travelled = 0.0;
    while (travelled < distance) {
      final dashEnd = (travelled + dash).clamp(0.0, distance);
      canvas.drawLine(
        start + direction * travelled,
        start + direction * dashEnd,
        paint,
      );
      travelled += dash + gap;
    }
  }

  void _stop(
    Canvas canvas,
    Offset center,
    Color color,
    double radius, {
    bool whiteCenter = false,
    bool whiteStroke = false,
    double radiusStroke = 0,
  }) {
    canvas.drawCircle(center, radius, Paint()..color = color);
    if (whiteStroke || radiusStroke > 0) {
      canvas.drawCircle(
        center,
        radius,
        Paint()
          ..color = Colors.white
          ..style = PaintingStyle.stroke
          ..strokeWidth = whiteStroke ? 2 : radiusStroke,
      );
    }
    if (whiteCenter) {
      canvas.drawCircle(center, 2, Paint()..color = Colors.white);
    }
  }

  void _tag(Canvas canvas, Offset position, String text) {
    final rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(position.dx - 23, position.dy, 46, 15),
      const Radius.circular(4),
    );
    canvas.drawRRect(rect, Paint()..color = const Color(0xFF1F1A1C));
    _label(
      canvas,
      text,
      position + const Offset(0, 11),
      8,
      Colors.white,
      fontWeight: FontWeight.w700,
      center: true,
    );
  }

  void _label(
    Canvas canvas,
    String text,
    Offset position,
    double fontSize,
    Color color, {
    FontWeight fontWeight = FontWeight.w400,
    bool center = false,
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
      textDirection: TextDirection.ltr,
    )..layout();
    final offset = center
        ? position - Offset(painter.width / 2, painter.height / 2)
        : position;
    painter.paint(canvas, offset);
  }

  @override
  bool shouldRepaint(covariant TransportRouteMapPainter oldDelegate) =>
      oldDelegate.trafficOn != trafficOn;
}

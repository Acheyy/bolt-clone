import 'package:flutter/material.dart';
import '../../core/theme/bolt_colors.dart';

class MapPlaceholder extends StatelessWidget {
  final Widget? overlay;
  final bool showPickupPin;
  final bool showRoute;
  final bool showDriverMarker;
  final double driverProgress;

  const MapPlaceholder({
    super.key,
    this.overlay,
    this.showPickupPin = false,
    this.showRoute = false,
    this.showDriverMarker = false,
    this.driverProgress = 0.0,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: BoltColors.mapBackground,
      child: CustomPaint(
        painter: _MapPainter(
          showPickupPin: showPickupPin,
          showRoute: showRoute,
          showDriverMarker: showDriverMarker,
          driverProgress: driverProgress,
        ),
        child: overlay,
      ),
    );
  }
}

class _MapPainter extends CustomPainter {
  final bool showPickupPin;
  final bool showRoute;
  final bool showDriverMarker;
  final double driverProgress;

  _MapPainter({
    this.showPickupPin = false,
    this.showRoute = false,
    this.showDriverMarker = false,
    this.driverProgress = 0.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final roadPaint = Paint()
      ..color = BoltColors.mapRoad
      ..strokeWidth = 8
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final thinRoadPaint = Paint()
      ..color = BoltColors.mapRoad.withValues(alpha: 0.7)
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final parkPaint = Paint()
      ..color = BoltColors.mapPark.withValues(alpha: 0.5);

    final waterPaint = Paint()
      ..color = BoltColors.mapWater.withValues(alpha: 0.4);

    // Water body (top-right)
    canvas.drawOval(
      Rect.fromLTWH(size.width * 0.6, -size.height * 0.1,
          size.width * 0.6, size.height * 0.35),
      waterPaint,
    );

    // Parks
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width * 0.1, size.height * 0.15,
            size.width * 0.12, size.height * 0.1),
        const Radius.circular(8),
      ),
      parkPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width * 0.65, size.height * 0.55,
            size.width * 0.15, size.height * 0.12),
        const Radius.circular(8),
      ),
      parkPaint,
    );

    // Horizontal roads
    for (var i = 0; i < 5; i++) {
      final y = size.height * (0.15 + i * 0.18);
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        i % 2 == 0 ? roadPaint : thinRoadPaint,
      );
    }

    // Vertical roads
    for (var i = 0; i < 4; i++) {
      final x = size.width * (0.2 + i * 0.22);
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        i % 2 == 0 ? roadPaint : thinRoadPaint,
      );
    }

    // Diagonal road
    canvas.drawLine(
      Offset(size.width * 0.1, size.height * 0.8),
      Offset(size.width * 0.9, size.height * 0.2),
      thinRoadPaint,
    );

    if (showRoute) {
      _drawRoute(canvas, size);
    }

    if (showPickupPin) {
      _drawPickupPin(canvas, size);
    }

    if (showDriverMarker) {
      _drawDriverMarker(canvas, size);
    }
  }

  void _drawRoute(Canvas canvas, Size size) {
    final routePaint = Paint()
      ..color = BoltColors.primary
      ..strokeWidth = 5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path()
      ..moveTo(size.width * 0.5, size.height * 0.55)
      ..quadraticBezierTo(
        size.width * 0.65, size.height * 0.45,
        size.width * 0.64, size.height * 0.35,
      )
      ..quadraticBezierTo(
        size.width * 0.63, size.height * 0.28,
        size.width * 0.55, size.height * 0.25,
      );

    canvas.drawPath(path, routePaint);

    // Destination pin
    final destPaint = Paint()..color = BoltColors.dark;
    canvas.drawCircle(
      Offset(size.width * 0.55, size.height * 0.25),
      8,
      destPaint,
    );
    final destInnerPaint = Paint()..color = Colors.white;
    canvas.drawCircle(
      Offset(size.width * 0.55, size.height * 0.25),
      4,
      destInnerPaint,
    );
  }

  void _drawPickupPin(Canvas canvas, Size size) {
    final pinCenter = Offset(size.width * 0.5, size.height * 0.55);

    // Pulse ring
    final pulsePaint = Paint()
      ..color = BoltColors.primary.withValues(alpha: 0.15)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(pinCenter, 28, pulsePaint);

    // Outer circle
    final outerPaint = Paint()..color = BoltColors.primary;
    canvas.drawCircle(pinCenter, 14, outerPaint);

    // Inner circle
    final innerPaint = Paint()..color = Colors.white;
    canvas.drawCircle(pinCenter, 7, innerPaint);
  }

  void _drawDriverMarker(Canvas canvas, Size size) {
    final startX = size.width * 0.3;
    final startY = size.height * 0.7;
    final endX = size.width * 0.5;
    final endY = size.height * 0.55;

    final x = startX + (endX - startX) * driverProgress;
    final y = startY + (endY - startY) * driverProgress;

    // Car shadow
    final shadowPaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.2);
    canvas.drawOval(
      Rect.fromCenter(center: Offset(x, y + 4), width: 24, height: 10),
      shadowPaint,
    );

    // Car body
    final carPaint = Paint()..color = BoltColors.dark;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(x, y), width: 22, height: 14),
        const Radius.circular(4),
      ),
      carPaint,
    );

    // Windshield
    final glassPaint = Paint()..color = Colors.lightBlueAccent.withValues(alpha: 0.5);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(x + 4, y), width: 8, height: 10),
        const Radius.circular(2),
      ),
      glassPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _MapPainter oldDelegate) {
    return oldDelegate.showPickupPin != showPickupPin ||
        oldDelegate.showRoute != showRoute ||
        oldDelegate.showDriverMarker != showDriverMarker ||
        oldDelegate.driverProgress != driverProgress;
  }
}

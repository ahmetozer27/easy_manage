import 'dart:math';

import 'package:flutter/material.dart';

class FinanceBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFCCCCCC) // Açık gri ton
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final hexRadius = 40.0; // Daha büyük ve sade altıgenler
    final hexHeight = hexRadius * sqrt(3); // Altıgenin yüksekliği
    final hexWidth = hexRadius * 2;

    for (double y = 0; y < size.height + hexHeight; y += hexHeight * 0.75) {
      for (double x = 0; x < size.width + hexWidth; x += hexWidth) {
        final offsetX = (y / hexHeight).floor().isEven ? x : x + hexWidth / 2;
        _drawHexagon(canvas, paint, Offset(offsetX, y), hexRadius);
      }
    }
  }

  void _drawHexagon(Canvas canvas, Paint paint, Offset center, double radius) {
    final path = Path();
    for (int i = 0; i < 6; i++) {
      final angle = (i * 60.0) * (pi / 180.0); // Radyan cinsinden açı
      final x = center.dx + radius * cos(angle);
      final y = center.dy + radius * sin(angle);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
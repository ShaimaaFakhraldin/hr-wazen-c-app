import 'package:flutter/material.dart';

/// Custom painter for dotted bottom line
class DottedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const double dashWidth = 5;
    const double dashSpace = 4;
    double startX = 0;

    final paint = Paint()
      ..color = Colors.grey.withValues(alpha: 0.6)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    // Draw dotted line
    while (startX < size.width) {
      canvas.drawLine(
        Offset(startX, size.height - 1),
        Offset(startX + dashWidth, size.height - 1),
        paint,
      );
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

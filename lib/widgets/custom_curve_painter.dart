import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class CustomCurvePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = AppColors.brightGreen.withOpacity(0.8)
      ..style = PaintingStyle.fill;

    Path path = Path();
    path.moveTo(0, size.height); // Start bottom left
    path.lineTo(0, size.height * 0.4); // Go up left side slightly

    // Create the "Hill" curve
    path.quadraticBezierTo(
      size.width * 0.5, // Control point X (center)
      -size.height * 0.5, // Control point Y (way up to make the peak)
      size.width, // End point X
      size.height * 0.4, // End point Y
    );

    path.lineTo(size.width, size.height); // Bottom right
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

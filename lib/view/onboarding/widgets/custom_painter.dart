// ignore_for_file: deprecated_member_use

import 'package:artistic_exploration/resources/app_colors.dart';
import 'package:flutter/material.dart';

class FadedEllipsePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Rect rect = Rect.fromLTWH(0, 2, size.width, size.height);
    final Paint paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..shader = LinearGradient(
        colors: [
          AppColors.kWhiteColor.withOpacity(0.5), // Solid/glowing on the left
          Colors.transparent, // Faded out on the right
        ],
        stops: const [0.0, 0.7], // Controls where the fade happens
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
      ).createShader(rect);

    // Draw the oval
    canvas.drawOval(rect, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

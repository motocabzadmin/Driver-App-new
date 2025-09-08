import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SpeechBubble extends StatelessWidget {
  final String text;
  final bool isLeft;
  final double topPadding;

  const SpeechBubble(
      {super.key,
      required this.text,
      this.isLeft = true,
      this.topPadding = 10});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: CustomShapePainter(isLeft: isLeft),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 6.h),
        child: text.toText(
          color: AppColors.isDarkMode()
              ? AppColors.whitePrimary
              : AppColors.darkPrimary,
          fontSize: 13,
          fontWeight: w400,
          textAlign: TextAlign.center,
        ),
      ),
    ).paddingOnly(top: topPadding);
  }
}

class CustomShapePainter extends CustomPainter {
  final bool isLeft;

  CustomShapePainter({required this.isLeft});

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = AppColors.isDarkMode()
          ? AppColors.darkTertiary
          : AppColors.black.withValues(alpha: 0.1);

    // Create the rounded rectangle
    final RRect roundedRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Radius.circular(8),
    );

    // Define the triangle path
    final Path trianglePath = Path();
    if (isLeft) {
      // Triangle on the left side, adjusted to overlap with the rectangle
      trianglePath
        ..moveTo(2, size.height / 2 - 8) // Top point of the triangle
        ..lineTo(-8, size.height / 2) // Bottom-left corner of the triangle
        ..lineTo(0, size.height / 2 + 8) // Bottom-right corner of the triangle
        ..close();
    } else {
      // Triangle on the right side, adjusted to overlap with the rectangle
      trianglePath
        ..moveTo(
            size.width - 2, size.height / 2 - 8) // Top point of the triangle
        ..lineTo(size.width + 8, size.height / 2) // Bottom-right corner
        ..lineTo(size.width, size.height / 2 + 8) // Bottom-left corner
        ..close();
    }

    // Draw the rectangle
    canvas.drawRRect(roundedRect, paint);

    // Draw the triangle
    canvas.drawPath(trianglePath, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false; // Repaint only if explicitly required
  }
}

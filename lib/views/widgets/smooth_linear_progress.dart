import 'package:driver/controllers/driver_negotiation_controller.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SmoothLinearProgress extends StatefulWidget {
  const SmoothLinearProgress({super.key});

  @override
  State<SmoothLinearProgress> createState() => _SmoothLinearProgressState();
}

class _SmoothLinearProgressState extends State<SmoothLinearProgress>
    with SingleTickerProviderStateMixin {
  final driverNegotiationController = Get.find<DriverNegotiationController>();
  @override
  void initState() {
    super.initState();
    _initializeAnimationController();
  }

  void _initializeAnimationController() {
    if (driverNegotiationController.timerController == null) {
      driverNegotiationController.timerController = AnimationController(
        vsync: this,
        duration:
            Duration(seconds: driverNegotiationController.timeCountInSeconds()),
      )..addListener(() {
          setState(() {});
          debugPrint(
              "timerControllerValue : ${driverNegotiationController.timerController?.value}");
        });
      driverNegotiationController.timerController?.forward();
      Future.delayed(Duration.zero, () => driverNegotiationController.update());
    }
  }

  @override
  void dispose() {
    if (driverNegotiationController.timerController != null) {
      if (driverNegotiationController.timerController!.isAnimating ||
          driverNegotiationController.timerController!.status !=
              AnimationStatus.dismissed) {
        driverNegotiationController.timerController?.stop();
      }
      driverNegotiationController.timerController?.dispose();
      driverNegotiationController.timerController =
          null; // Set to null after disposing
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(double.infinity, 5.h), // Set the size of the progress bar
      painter: ProgressBarPainter(
          driverNegotiationController.timerController?.value ?? 0,
          "${driverNegotiationController.timeCountInSeconds()}s"),
    );
  }
}

class ProgressBarPainter extends CustomPainter {
  final double progress;
  final String timeleft;

  ProgressBarPainter(this.progress, this.timeleft);

  @override
  void paint(Canvas canvas, Size size) {
    final Paint progressPaint = Paint()
      ..color = Colors.green
      ..style = PaintingStyle.fill;

    final Paint backgroundPaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.1)
      ..style = PaintingStyle.fill;

    // Draw the background of the progress bar
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, size.height),
        Radius.circular(10),
      ),
      backgroundPaint,
    );

    // Draw the progress bar
    double progressWidth = size.width * progress;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, progressWidth, size.height),
        Radius.circular(10),
      ),
      progressPaint,
    );

    // Ensure the progress indicator stays within bounds
    if (progress > 0) {
      double indicatorSize = 12; // Adjust size of the indicator circle
      double indicatorX = progressWidth; // Position at end of progress
      double indicatorY = size.height / 2; // Center vertically

      // Paint for white circle
      final Paint circleFillPaint = Paint()
        ..color = Colors.white
        ..style = PaintingStyle.fill;

      // Paint for green border
      final Paint circleBorderPaint = Paint()
        ..color = Colors.green
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2;

      // Draw white circle
      canvas.drawCircle(
          Offset(indicatorX, indicatorY), indicatorSize / 2, circleFillPaint);

      // Draw green border around the circle
      canvas.drawCircle(
          Offset(indicatorX, indicatorY), indicatorSize / 2, circleBorderPaint);

      // Draw text inside the circle
      _drawText(canvas, indicatorX, indicatorY, timeleft);
    }
  }

  void _drawText(Canvas canvas, double x, double y, String text) {
    final textSpan = TextSpan(
      text: text,
      style: TextStyle(
        color: AppColors.greenPrimary, // Change text color as needed
        fontSize: 6.fsp(), // Adjust font size to fit inside the circle
        fontWeight: w400,
      ),
    );

    final textPainter = TextPainter(
      text: textSpan,
      textDirection: TextDirection.ltr,
    );

    textPainter.layout();

    final textX = x - (textPainter.width / 2);
    final textY = y - (textPainter.height / 2);

    textPainter.paint(canvas, Offset(textX, textY));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true; // Repaint whenever the progress value changes
  }
}

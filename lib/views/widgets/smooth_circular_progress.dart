import 'package:driver/controllers/bidding_controller.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SmoothCircularProgress extends StatefulWidget {
  const SmoothCircularProgress({
    super.key,
    // required this.duration,
    required this.height,
    required this.width,
  });

  // final int duration;
  final double height;
  final double width;

  @override
  State<SmoothCircularProgress> createState() => _SmoothCircularProgressState();
}

class _SmoothCircularProgressState extends State<SmoothCircularProgress> {
  final biddingController = Get.find<BiddingController>();

  @override
  void initState() {
    super.initState();
    // _initializeAnimationController();
  }

  // void _initializeAnimationController() {
  //   biddingController.timerController = AnimationController(
  //     vsync: this,
  //     duration: Duration(seconds: widget.duration),
  //   )..addListener(() {
  //       setState(() {});
  //       debugPrint(
  //           "timerControllerValue : ${biddingController.timerController?.value}");
  //     });
  //   biddingController.timerController?.forward();
  // }

  @override
  void dispose() {
    // biddingController.timerController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      width: widget.width,
      child: CustomPaint(
        size: Size(widget.width, widget.height),
        painter: CircularTimerPainter(
          progress: 1 -
              (biddingController.timerController?.value ??
                  0.0), // Use animation value
          // progress: ((double.parse((15 -
          //                 DateTime.now()
          //                     .difference(biddingController
          //                         .orderModel.leastCurrentBid!.updatedAt!
          //                         .toDate())
          //                     .inSeconds)
          //             .toString()) *
          //         1) /
          //     15),
          color: biddingController.timeCountInSeconds() <= 5
              ? AppColors.redPrimary
              : AppColors.greenPrimary,
        ),
      ),
    );
  }
}

class CircularTimerPainter extends CustomPainter {
  final double progress; // From 1 (full) to 0 (empty)
  final Color color;

  CircularTimerPainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..strokeWidth = 5 // Adjust stroke width
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.butt // Sharp edges
      ..color = color;

    final backgroundPaint = Paint()
      ..strokeWidth = 5
      ..style = PaintingStyle.stroke
      ..color = AppColors.isDarkMode()
          ? AppColors.darkQuinary
          : AppColors.black.withValues(alpha: 0.1);

    // Draw the background circle
    canvas.drawCircle(
      size.center(Offset.zero),
      size.width / 2,
      backgroundPaint,
    );

    // Draw the progress arc
    final sweepAngle = -2 * 3.141592653589793 * progress; // Counterclockwise
    canvas.drawArc(
      Rect.fromCircle(center: size.center(Offset.zero), radius: size.width / 2),
      0, // Start at 3 o'clock
      sweepAngle,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true; // Repaint when progress changes
  }
}

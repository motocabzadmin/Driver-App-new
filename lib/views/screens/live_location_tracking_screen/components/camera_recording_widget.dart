// import 'dart:async';

// import 'package:camera/camera.dart';
// import 'package:driver/controllers/live_tracking_controller.dart';
// import 'package:driver/themes/app_colors.dart';
// import 'package:driver/utils/font_style.dart';
// import 'package:driver/utils/images.dart';
// import 'package:driver/views/widgets/extention/int_extension.dart';
// import 'package:driver/views/widgets/extention/string_extension.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:lottie/lottie.dart';

// class CameraRecordingWidget extends StatefulWidget {
//   const CameraRecordingWidget({super.key});

//   @override
//   State<CameraRecordingWidget> createState() => _CameraRecordingWidgetState();
// }

// class _CameraRecordingWidgetState extends State<CameraRecordingWidget> {
//   final liveTrackingController = Get.find<LiveTrackingController>();
//   int seconds = 0;
//   int minutes = 0;
//   Timer? _timer;

//   void _startTimer() {
//     _timer = Timer.periodic(Duration(seconds: 1), (timer) {
//       setState(() {
//         seconds++;
//         if (seconds == 60) {
//           seconds = 0;
//           minutes++;
//         }
//       });
//     });
//   }

//   void _stopTimer() {
//     if (_timer != null) {
//       _timer!.cancel();
//       _timer = null;
//     }
//   }

//   @override
//   void initState() {
//     super.initState();
//     _startTimer();
//     liveTrackingController.initializeCamera().then((value) {
//       liveTrackingController.startRecording();
//     });
//   }

//   @override
//   void dispose() {
//     _stopTimer();
//     Future.delayed(Duration(milliseconds: 500), () {
//       liveTrackingController.cameraController?.dispose();
//     });

//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return liveTrackingController.cameraController == null
//         ? SizedBox()
//         : Container(
//             height: 175.h,
//             width: 135.h,
//             margin: EdgeInsets.only(top: 100.h, right: 16.w),
//             decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
//             child: AspectRatio(
//               aspectRatio:
//                   liveTrackingController.cameraController?.value.aspectRatio ?? 0.0,
//               child: Stack(
//                 alignment: Alignment.topRight,
//                 children: [
//                   ClipRRect(
//                     borderRadius: BorderRadius.circular(8),
//                     child: CameraPreview(liveTrackingController.cameraController!),
//                   ),
//                   Container(
//                     alignment: Alignment.center,
//                     height: 20.h,
//                     width: 60.w,
//                     margin:
//                         EdgeInsets.symmetric(horizontal: 5.w, vertical: 10.h),
//                     padding:
//                         EdgeInsets.symmetric(horizontal: 3.w, vertical: 4.h),
//                     decoration: BoxDecoration(
//                         color: AppColors.darkQuaternary,
//                         borderRadius: BorderRadius.circular(12)),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
//                         Lottie.asset(Images.iconRecording,
//                             height: 20.h, width: 20.h),
//                         2.width,
//                         SizedBox(
//                           width: 30.w,
//                           child: liveTrackingController
//                               .timeFormate(minutes, seconds)
//                               .toText(
//                                 fontSize: 12,
//                                 color: AppColors.isDarkMode()
                      // ? AppColors.whitePrimary
                      // : AppColors.darkPrimary,
//                                 fontWeight: w700,
//                               ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           );
//   }
// }

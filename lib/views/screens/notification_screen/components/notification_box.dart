// import 'package:driver/controllers/notification_controller.dart';
// import 'package:driver/themes/app_colors.dart';
// import 'package:driver/views/widgets/extention/int_extension.dart';
// import 'package:driver/views/widgets/extention/string_extension.dart';
// import 'package:driver/views/widgets/extention/widget_extension.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class NotificationBox extends StatefulWidget {
//   final int? index;
//   const NotificationBox({super.key, this.index});

//   @override
//   State<NotificationBox> createState() => _NotificationBoxState();
// }

// class _NotificationBoxState extends State<NotificationBox> {
//   @override
//   Widget build(BuildContext context) {
//     return GetBuilder<NotificationController>(
//       builder: (controller) {
//         return Row(
//           mainAxisAlignment: MainAxisAlignment.start,
//           children: [
//             CircleAvatar(
//               radius: 4,
//               backgroundColor: widget.index! % 2 == 0
//                   ? AppColors.greenPrimary
//                   : AppColors.darkQuaternary,
//             ),
//             12.width,
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 SizedBox(
//                     width: 325.w,
//                     child: "Driver arrived".toText(
//                         fontSize: 16,
//                         fontWeight: FontWeight.w700,
//                         color: widget.index! % 2 == 0
//                             ? AppColors.greenPrimary
//                             : AppColors.isDarkMode()
//                                 ? AppColors.whitePrimary
//                                 : AppColors.darkPrimary,
//                         maxLine: 5)),
//                 4.height,
//                 SizedBox(
//                     width: 325.w,
//                     child: "100 points transferred as per your admin requested"
//                         .toText(
//                             fontSize: 16,
//                             fontWeight: FontWeight.w400,
//                             color: widget.index! % 2 == 0
//                                 ? AppColors.isDarkMode()
//                                     ? AppColors.whitePrimary
//                                     : AppColors.darkPrimary
//                                 : AppColors.darkQuaternary,
//                             maxLine: 5)),
//               ],
//             ),
//             const Spacer(),
//             controller.formatNotificationTime(DateTime.now()).toText(
//                 fontSize: 16,
//                 color: widget.index! % 2 == 0
//                     ? AppColors.isDarkMode()
//                         ? AppColors.whitePrimary
//                         : AppColors.darkPrimary
//                     : AppColors.darkQuaternary,
//                 maxLine: 5),
//           ],
//         ).onPress(() {});
//       },
//     );
//   }
// }

// import 'package:driver/controllers/notification_controller.dart';
// import 'package:driver/themes/app_colors.dart';
// import 'package:driver/views/screens/notification_screen/components/notification_box.dart';
// import 'package:driver/views/screens/side_menu/side_menu.dart';
// import 'package:driver/views/widgets/extention/int_extension.dart';
// import 'package:driver/views/widgets/extention/widget_extension.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class NotificationScreen extends StatefulWidget {
//   const NotificationScreen({super.key});

//   @override
//   State<NotificationScreen> createState() => _NotificationScreenState();
// }

// class _NotificationScreenState extends State<NotificationScreen> {
//   @override
//   void initState() {
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return GetBuilder<NotificationController>(
//       init: Get.put(NotificationController()),
//       builder: (controller) {
//         return Scaffold(
//             key: controller.scaffoldKey,
//             backgroundColor: AppColors.darkPrimary,
//             drawer: const SideMenu(),
//             drawerScrimColor: (AppColors.isDarkMode()
//                     ? AppColors.whitePrimary
//                     : AppColors.darkPrimary)
//                 .withValues(alpha:0.13),
//             body: Column(
//               children: [
//                 20.height,
//                 ListView.separated(
//                     itemCount: 20,
//                     shrinkWrap: true,
//                     padding: EdgeInsets.zero,
//                     itemBuilder: (context, index) {
//                       return NotificationBox(
//                         index: index,
//                       );
//                     },
//                     separatorBuilder: (context, index) {
//                       return 20.height;
//                     }).paddingSymmetric(horizontal: 16.w).expanded,
//               ],
//             ));
//       },
//     );
//   }
// }

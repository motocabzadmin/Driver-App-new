import 'package:driver/main.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

loaderDialog() {
  return showDialog(
    context: navigatorKey.currentContext!,
    barrierDismissible: false,
    builder: (context) {
      return Center(
        child: Material(
          color: AppColors.transparent,
          child: Container(
            width: 90.w,
            height: 90.w,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.isDarkMode()
                  ? AppColors.darkTertiary
                  : AppColors.whitePrimary,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: (AppColors.isDarkMode()
                          ? AppColors.darkTertiary
                          : AppColors.whitePrimary)
                      .withValues(alpha: 0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Wrap(
              alignment: WrapAlignment.center,
              children: [
                Lottie.asset(
                  Images.iconLoader,
                  fit: BoxFit.fill,
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

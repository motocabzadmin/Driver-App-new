import 'package:driver/themes/app_colors.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:flutter/material.dart';

extension TooltipExtension on Widget {
  Widget tooltip(String message,
      {TooltipTriggerMode? triggerMode,
      double? height,
      double? verticalOffset}) {
    return Tooltip(
      message: message,
      textStyle: TextStyle(color: AppColors.greyQuaternary),
      showDuration: const Duration(seconds: 5),
      triggerMode: triggerMode ?? TooltipTriggerMode.tap,
      constraints: BoxConstraints(minHeight: height ?? 24.h),
      margin: EdgeInsets.symmetric(horizontal: 30.w),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5),
          color: AppColors.darkQuaternary),
      child: this,
    );
  }
}

import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RideDetailHistoryTile extends StatelessWidget {
  const RideDetailHistoryTile(
      {super.key, required this.title, required this.value});
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        "$title:".toText(
          fontSize: 16,
          color: AppColors.isDarkMode()
              ? AppColors.whitePrimary
              : AppColors.darkPrimary,
          fontWeight: w400,
        ),
        value.toText(
          fontSize: 14,
          color: (AppColors.isDarkMode()
                  ? AppColors.whitePrimary
                  : AppColors.black)
              .withValues(alpha: 0.5),
          fontWeight: w300,
        ),
      ],
    ).paddingOnly(bottom: 16.h);
  }
}

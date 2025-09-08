import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomListTile extends StatelessWidget {
  const CustomListTile(
      {super.key, required this.name, this.vehicleColor, required this.onTap});
  final String name;
  final Color? vehicleColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
      decoration: BoxDecoration(
        color: AppColors.isDarkMode()
            ? AppColors.darkQuaternary
            : AppColors.greyQuaternary.withValues(alpha: 0.2),
        border: AppColors.isDarkMode()
            ? null
            : Border.all(
                color: AppColors.black.withValues(alpha: 0.1),
              ),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          vehicleColor == null
              ? name.toText(
                  fontSize: 16,
                  fontWeight: w400,
                  color: (AppColors.isDarkMode()
                      ? AppColors.whitePrimary.withValues(alpha: 0.5)
                      : AppColors.darkPrimary),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      height: 24.h,
                      width: 24.h,
                      decoration: BoxDecoration(
                          color: vehicleColor, shape: BoxShape.circle),
                    ),
                    12.width,
                    name.toText(
                      fontSize: 16,
                      fontWeight: w400,
                      color: (AppColors.isDarkMode()
                          ? AppColors.whitePrimary.withValues(alpha: 0.5)
                          : AppColors.darkPrimary),
                    )
                  ],
                ),
          svgAssetImage(Images.iconListArrowRight,
              color: AppColors.isDarkMode()
                  ? AppColors.whitePrimary
                  : AppColors.black),
        ],
      ),
    ).onPress(onTap).paddingOnly(bottom: 16.h);
  }
}

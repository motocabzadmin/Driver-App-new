import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CrossButton extends StatelessWidget {
  final Color? backgroundColor;
  final Color? iconColor;
  const CrossButton(
      {super.key, this.onTap, this.backgroundColor, this.iconColor});
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          height: 30.h,
          width: 30.h,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: backgroundColor ??
                (AppColors.isDarkMode()
                    ? AppColors.darkSecondary
                    : AppColors.black.withValues(alpha: 0.1)),
            borderRadius: BorderRadius.circular(8),
          ),
          child: svgAssetImage(Images.iconCross,
              color: iconColor ??
                  (AppColors.isDarkMode()
                      ? AppColors.whitePrimary
                      : AppColors.darkSecondary)),
        ).onPress(onTap ?? () => Get.back()),
      ],
    );
  }
}

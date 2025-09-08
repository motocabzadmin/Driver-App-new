import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PaymentMethodTile extends StatelessWidget {
  const PaymentMethodTile(
      {super.key,
      required this.icon,
      required this.title,
      // this.isDone = false,
      required this.onTap});
  final String icon;
  final String title;
  // final bool isDone;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.isDarkMode()
            ? AppColors.darkSecondary
            : AppColors.greyPrimary,
        borderRadius: BorderRadius.circular(8),
        // border: isDone ? Border.all(color: AppColors.greenPrimary) : null,
      ),
      child:
          //  Row(
          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //   children: [
          Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            height: 52.h,
            width: 52.h,
            alignment: Alignment.center,
            decoration: BoxDecoration(
                color: AppColors.isDarkMode()
                    ? AppColors.darkQuaternary
                    : AppColors.black.withValues(alpha: 0.1),
                shape: BoxShape.circle),
            child: svgAssetImage(icon),
          ),
          12.width,
          title.toText(
            fontSize: 18,
            fontWeight: w400,
            color: AppColors.isDarkMode()
                ? AppColors.whitePrimary
                : AppColors.darkPrimary,
          ),
        ],
      ).paddingSymmetric(horizontal: 16.w, vertical: 16.h),
      // isDone ?
      // svgAssetImage(Images.iconPencil, ).onPress(onTap),
      // : const SizedBox(),
      //   ],
      // ),
    ).onPress(onTap).paddingOnly(bottom: 8.h);
  }
}

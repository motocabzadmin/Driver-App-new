import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CardDetailTile extends StatelessWidget {
  const CardDetailTile(
      {super.key, required this.titleWidget, required this.onTap});
  final Widget titleWidget;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: AppColors.isDarkMode()
            ? AppColors.darkSecondary
            : AppColors.greyPrimary,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              svgAssetImage(Images.iconCard),
              8.width,
              titleWidget,
            ],
          ),
          svgAssetImage(Images.iconDeleteAccount,
                  color: AppColors.redPrimary, height: 22.w, width: 22.w)
              .onPress(onTap)
        ],
      ),
    ).paddingOnly(bottom: 10.h);
  }
}

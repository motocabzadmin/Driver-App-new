import 'package:driver/models/custom_models/setting_model.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SettingTile extends StatelessWidget {
  const SettingTile(
      {super.key,
      required this.settingItem,
      this.endWidget,
      required this.isDarkMode});
  final SettingModel settingItem;
  final Widget? endWidget;
  final bool isDarkMode;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Container(
          height: 42.h,
          width: 42.h,
          alignment: Alignment.center,
          decoration: BoxDecoration(
              gradient: AppColors.transactionGradient, shape: BoxShape.circle),
          child: svgAssetImage(settingItem.icon),
        ),
        10.width,
        settingItem.title.tr
            .toText(
                fontSize: 16,
                fontWeight: w700,
                color: AppColors.isDarkMode()
                    ? AppColors.whitePrimary
                    : AppColors.darkPrimary)
            .expanded,
        endWidget == null ? SizedBox() : endWidget!.paddingOnly(left: 10.w),
      ],
    ).paddingSymmetric(horizontal: 32.w, vertical: 12.h);
  }
}

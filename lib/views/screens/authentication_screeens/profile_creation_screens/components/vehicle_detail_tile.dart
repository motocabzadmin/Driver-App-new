import 'package:driver/models/custom_models/vehicle_detail_model.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class VehicleDetailTile extends StatelessWidget {
  const VehicleDetailTile(
      {super.key, required this.vehicleDetailModel, required this.onTap});
  final VehicleDetailModel vehicleDetailModel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: AppColors.isDarkMode()
            ? AppColors.darkSecondary
            : AppColors.greyQuaternary.withValues(alpha: 0.2),
        border: Border.all(
            color: (AppColors.isDarkMode()
                ? AppColors.whitePrimary
                : AppColors.black.withValues(alpha: 0.1)),
            width: 1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.isDarkMode()
                      ? AppColors.greenPrimary
                      : AppColors.greenPrimary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: svgAssetImage(vehicleDetailModel.svgIcon,
                    height: 24.h,
                    width: 24.h,
                    color:
                        AppColors.isDarkMode() ? null : AppColors.greenPrimary),
              ),
              12.width,
              SizedBox(
                width: vehicleDetailModel.isDone ? 240.w : null,
                child: vehicleDetailModel.title.tr.toText(
                    fontSize: 16,
                    fontWeight: w400,
                    color: AppColors.isDarkMode()
                        ? AppColors.whitePrimary
                        : AppColors.darkPrimary),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              vehicleDetailModel.isDone
                  ? svgAssetImage(Images.iconVerificationDone)
                  : const SizedBox(),
              12.width,
              svgAssetImage(Images.iconListArrowRight,
                  color: AppColors.isDarkMode()
                      ? AppColors.whitePrimary
                      : AppColors.black),
            ],
          ),
        ],
      ),
    ).onPress(onTap).paddingOnly(bottom: 16.h);
  }
}

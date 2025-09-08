import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/widgets/custom_divider.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FeaturesListWidgets extends StatelessWidget {
  const FeaturesListWidgets(
      {super.key, required this.title, required this.pointsList});
  final String title;
  final List<String> pointsList;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 20.h),
      decoration: BoxDecoration(
        color: AppColors.isDarkMode()
            ? AppColors.darkTertiary
            : AppColors.whitePrimary,
        border: AppColors.isDarkMode()
            ? null
            : Border.all(color: AppColors.greyPrimary),
        borderRadius: BorderRadius.circular(10),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            title
                .toText(
                  fontSize: 16,
                  fontWeight: w400,
                  color: AppColors.isDarkMode()
                      ? AppColors.whitePrimary
                      : AppColors.darkQuaternary,
                )
                .paddingSymmetric(horizontal: 20.w),
            5.height,
            ListDivider(),
            20.height,
            ListView.separated(
              itemCount: pointsList.length,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              separatorBuilder: (BuildContext context, int index) {
                return 20.height;
              },
              itemBuilder: (BuildContext context, int index) {
                final item = pointsList[index];
                return Row(
                  children: <Widget>[
                    svgAssetImage(Images.iconPointDone),
                    10.width,
                    item.tr.toText(
                      fontSize: 14,
                      fontWeight: w400,
                      color: AppColors.isDarkMode()
                          ? AppColors.whitePrimary
                          : AppColors.darkQuaternary,
                    ),
                  ],
                );
              },
            ).paddingSymmetric(horizontal: 20.w),
          ],
        ),
      ),
    );
  }
}

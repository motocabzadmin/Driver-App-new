import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/dimension.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:driver/views/widgets/round_top_container.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GreenTopBar extends StatelessWidget {
  const GreenTopBar(
      {super.key, required this.topBarWidgetsinColumn, this.isBack = false});
  final List<Widget> topBarWidgetsinColumn;
  final bool isBack;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: screenWidth,
      decoration: BoxDecoration(color: AppColors.greenPrimary),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          44.height,
          isBack
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    svgAssetImage(Images.iconArrowBackWhite)
                        .onPress(() => Get.back()),
                    6.width,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: topBarWidgetsinColumn,
                    ),
                  ],
                ).paddingSymmetric(horizontal: 16.w)
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: topBarWidgetsinColumn,
                ).paddingSymmetric(horizontal: 16.w),
          16.height,
          RoundTopContainer(),
        ],
      ),
    );
  }
}

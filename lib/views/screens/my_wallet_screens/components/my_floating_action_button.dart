import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:flutter/material.dart';

class MyFloatingActionButton extends StatelessWidget {
  final GestureTapCallback? onTap;
  const MyFloatingActionButton({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70.w,
      height: 70.w,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.greenPrimary,
      ),
      child: svgAssetImage(Images.iconAdd, width: 24.w, height: 24.w).center,
    ).onPress(onTap!);
  }
}

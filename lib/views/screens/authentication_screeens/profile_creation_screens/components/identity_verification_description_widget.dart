import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/dimension.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class IdentityVerificationDescriptionWidget extends StatelessWidget {
  const IdentityVerificationDescriptionWidget({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 10.h,
          width: 10.h,
          decoration: BoxDecoration(
            color: AppColors.greenPrimary,
            shape: BoxShape.circle,
          ),
        ),
        8.width,
        SizedBox(
          width: screenWidth * 0.87,
          child: text.tr.toText(
            fontSize: 16,
            fontWeight: w400,
            overflow: TextOverflow.visible,
            color: AppColors.greyQuaternary,
          ),
        ),
      ],
    ).paddingOnly(bottom: 24.h);
  }
}

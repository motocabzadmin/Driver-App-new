import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:flutter/material.dart';

class DocumentDisplay extends StatelessWidget {
  const DocumentDisplay(
      {super.key,
      required this.name,
      required this.documentImage,
      required this.onPressed});
  final String name;
  final Widget documentImage;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            text: name,
            style: TextStyle(
              fontSize: 16.fsp(),
              fontWeight: w400,
              color: AppColors.isDarkMode()
                  ? AppColors.whitePrimary
                  : AppColors.darkPrimary,
            ),
            children: <InlineSpan>[
              TextSpan(
                text: " *",
                style: TextStyle(
                  fontSize: 16.fsp(),
                  fontWeight: w400,
                  color: AppColors.redPrimary,
                ),
              ),
            ],
          ),
        ),
        16.height,
        Container(
          alignment: Alignment.center,
          padding:
              EdgeInsetsDirectional.symmetric(vertical: 20.h, horizontal: 57.w),
          decoration: BoxDecoration(
            color: AppColors.isDarkMode()
                ? AppColors.darkSecondary
                : AppColors.greySecondary,
            borderRadius: BorderRadius.circular(8),
          ),
          child: documentImage,
        ).onPress(onPressed),
        24.height,
      ],
    );
  }
}

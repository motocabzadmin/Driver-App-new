import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:flutter/material.dart';

class RidesDistanceDetail extends StatelessWidget {
  const RidesDistanceDetail(
      {super.key, required this.number, required this.title});
  final String number;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          number.toText(
            color: AppColors.isDarkMode()
                ? AppColors.whitePrimary
                : AppColors.darkPrimary,
            fontSize: 16,
            fontWeight: w400,
          ),
          2.height,
          title.toText(
            color: (AppColors.isDarkMode()
                    ? AppColors.whitePrimary
                    : AppColors.darkPrimary)
                .withValues(alpha: 0.5),
            fontSize: 16,
            fontWeight: w300,
          ),
        ],
      ),
    );
  }
}

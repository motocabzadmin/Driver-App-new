import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NoRideIncomeWidget extends StatelessWidget {
  const NoRideIncomeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Constants.noRideIncomeAvailable.tr
        .toText(
          fontSize: 14,
          color: AppColors.isDarkMode()
              ? AppColors.whitePrimary
              : AppColors.darkPrimary,
          fontWeight: w600,
          textAlign: TextAlign.center,
        )
        .center;
  }
}

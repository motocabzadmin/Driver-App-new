import 'package:driver/themes/app_colors.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:flutter/material.dart';

class RoundTopContainer extends StatelessWidget {
  const RoundTopContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 34.h,
      decoration: BoxDecoration(
        color:
            AppColors.isDarkMode() ? AppColors.black : AppColors.whitePrimary,
        border: Border(
            bottom: BorderSide(
          color:
              AppColors.isDarkMode() ? AppColors.black : AppColors.whitePrimary,
        )),
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30), topRight: Radius.circular(30)),
      ),
    );
  }
}

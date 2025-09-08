import 'package:driver/themes/app_colors.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:flutter/material.dart';

class CustomDivider extends StatelessWidget {
  const CustomDivider({super.key, this.gradient, this.thickness});
  final Gradient? gradient;
  final double? thickness;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: thickness ?? 1.h,
      decoration: BoxDecoration(
        gradient: gradient ??
            (AppColors.isDarkMode()
                ? AppColors.darkGradient
                : AppColors.lightGradient),
      ),
    );
  }
}

class ListDivider extends StatelessWidget {
  const ListDivider({super.key, this.thickness});
  final double? thickness;

  @override
  Widget build(BuildContext context) {
    return Divider(
      thickness: thickness ?? 1.h,
      color: (AppColors.isDarkMode() ? AppColors.whitePrimary : AppColors.black)
          .withValues(alpha: 0.1),
    );
  }
}

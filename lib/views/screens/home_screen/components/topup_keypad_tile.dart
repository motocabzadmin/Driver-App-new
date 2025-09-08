import 'package:driver/themes/app_colors.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:flutter/material.dart';

class TopUpKeypadTile extends StatelessWidget {
  const TopUpKeypadTile({super.key, required this.title, required this.onTap});
  final Widget title;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      splashColor: AppColors.greenPrimary,
      highlightColor: AppColors.greenPrimary,
      child: Container(
        padding: EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          border: AppColors.isDarkMode()
              ? null
              : Border.all(
                  color: AppColors.black.withValues(alpha: 0.1),
                ),
          color: AppColors.isDarkMode()
              ? AppColors.darkSecondary
              : AppColors.whitePrimary,
        ),
        child: title.center,
      ),
    );
  }
}

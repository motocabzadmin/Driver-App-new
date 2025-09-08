import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/currency_string.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:flutter/material.dart';

class AmountTypeWidget extends StatelessWidget {
  const AmountTypeWidget(
      {super.key,
      required this.amount,
      required this.amountType,
      required this.color});
  final String amount;
  final String amountType;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          height: 8.h,
          width: 8.h,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        4.width,
        "$amountType: ${currencyString(amount)}".toText(
          fontSize: 18.fsp(),
          color: AppColors.isDarkMode()
              ? AppColors.whitePrimary
              : AppColors.darkPrimary,
          fontWeight: w400,
        ),
      ],
    );
  }
}

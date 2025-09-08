import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/currency_string.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TransactionHistoryTile extends StatelessWidget {
  const TransactionHistoryTile(
      {super.key,
      required this.amount,
      required this.payBy,
      required this.time});
  final String amount;
  final String payBy;
  final String time;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
          alignment: Alignment.center,
          decoration: BoxDecoration(
              color: AppColors.greenPrimary, shape: BoxShape.circle),
          child: svgAssetImage(
            Images.iconTopUpHistory,
          ),
        ),
        10.width,
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              '${Constants.payBy.tr} $payBy'.toText(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: AppColors.isDarkMode()
                      ? AppColors.whitePrimary
                      : AppColors.black),
              4.height,
              time.toText(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: (AppColors.isDarkMode()
                          ? AppColors.whitePrimary
                          : AppColors.darkPrimary)
                      .withValues(alpha: 0.5)),
            ],
          ),
        ),
        currencyString(amount).toText(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: AppColors.isDarkMode()
                ? AppColors.whitePrimary
                : AppColors.darkPrimary),
      ],
    ).paddingSymmetric(horizontal: 16.w, vertical: 16.h);
  }
}

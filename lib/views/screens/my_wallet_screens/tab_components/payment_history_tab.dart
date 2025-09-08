import 'package:driver/controllers/wallets_controller.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/currency_string.dart';
import 'package:driver/utils/date_and_time_formate.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/widgets/custom_divider.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PaymentHistoryTab extends StatefulWidget {
  const PaymentHistoryTab({super.key});

  @override
  State<PaymentHistoryTab> createState() => _PaymentHistoryTabState();
}

class _PaymentHistoryTabState extends State<PaymentHistoryTab> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<WalletsController>(
      builder: (controller) {
        return controller.paymentHistoryModel.isEmpty
            ? Constants.noResultfound.tr
                .toText(
                  fontSize: 14,
                  color: AppColors.isDarkMode()
                      ? AppColors.whitePrimary
                      : AppColors.darkPrimary,
                  fontWeight: w600,
                  textAlign: TextAlign.center,
                )
                .center
            : ListView.separated(
                itemCount: controller.paymentHistoryModel.length,
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                itemBuilder: (context, index) {
                  final item = controller.paymentHistoryModel[index];
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 6.w, vertical: 6.w),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                            color: AppColors.greenPrimary,
                            shape: BoxShape.circle),
                        child: svgAssetImage(
                          Images.iconTopUpHistory,
                          height: 28.w,
                          width: 28.w,
                        ),
                      ),
                      10.width,
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        // mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            children: [
                              "${item.paymentType?.tr}: ".toText(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.isDarkMode()
                                      ? AppColors.whitePrimary
                                      : AppColors.black),
                              (item.paymentType!.toLowerCase() != 'card'
                                      ? "_"
                                      : item.cardNumber!)
                                  .toText(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                      color: AppColors.greenPrimary),
                            ],
                          ),
                          4.height,
                          item.transactionId == ""
                              ? SizedBox()
                              : Row(
                                  children: [
                                    "${Constants.tidText.tr}: ".toText(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                        color: AppColors.isDarkMode()
                                            ? AppColors.whitePrimary
                                            : AppColors.black),
                                    (item.transactionId != null
                                            ? "***${item.transactionId!.substring(item.transactionId!.length - 6)}"
                                            : "_")
                                        .toText(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w300,
                                            overflow: TextOverflow.visible,
                                            color: (AppColors.isDarkMode()
                                                    ? AppColors.whitePrimary
                                                    : AppColors.darkPrimary)
                                                .withValues(alpha: 0.5)),
                                  ],
                                ).paddingOnly(bottom: 4.h),
                          Row(
                            children: [
                              "${Constants.dateText.tr}: ".toText(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.isDarkMode()
                                      ? AppColors.whitePrimary
                                      : AppColors.black),
                              "${DateAndTimeFormate.formatTimestampMMMDDYYY(item.createdDate!, isTime: true)}"
                                  .toText(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w300,
                                      color: (AppColors.isDarkMode()
                                              ? AppColors.whitePrimary
                                              : AppColors.darkPrimary)
                                          .withValues(alpha: 0.5)),
                            ],
                          ),
                        ],
                      ),
                      Spacer(),
                      currencyString(double.parse(item.amount ?? '0')
                              .toStringAsFixed(0))
                          .toText(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: AppColors.isDarkMode()
                                  ? AppColors.whitePrimary
                                  : AppColors.darkPrimary),
                    ],
                  ).paddingSymmetric(horizontal: 16.w);
                },
                separatorBuilder: (context, index) {
                  return ListDivider()
                      .paddingSymmetric(vertical: 5.h, horizontal: 16.w);
                },
              ).paddingSymmetric(vertical: 15.h);
      },
    );
  }
}

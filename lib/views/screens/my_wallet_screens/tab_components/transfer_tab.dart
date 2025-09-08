import 'package:driver/controllers/wallets_controller.dart';
import 'package:driver/helper/router_helper.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/currency_string.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/utils/static_strings.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TransferTab extends StatefulWidget {
  const TransferTab({super.key});

  @override
  State<TransferTab> createState() => _TransferTabState();
}

class _TransferTabState extends State<TransferTab> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<WalletsController>(
      builder: (controller) {
        return controller.transferAmountModel.isEmpty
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
                itemCount: controller.transferAmountModel.length,
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                itemBuilder: (context, index) {
                  return Container(
                    height: 90.h,
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: AppColors.isDarkMode()
                            ? null
                            : Border.all(
                                color: AppColors.black.withValues(alpha: 0.1)),
                        color: AppColors.isDarkMode()
                            ? AppColors.darkSecondary
                            : AppColors.whitePrimary),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 8.w, vertical: 8.h),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              color: AppColors.greenPrimary,
                              shape: BoxShape.circle),
                          child: svgAssetImage(
                            Images.iconTopUpHistory,
                          ),
                        ),
                        10.width,
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              "${controller.transferAmountModel[index].driverName}"
                                  .toText(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.isDarkMode()
                                          ? AppColors.whitePrimary
                                          : AppColors.darkPrimary),
                              3.height,
                              currencyString(
                                      "${controller.transferAmountModel[index].amount}")
                                  .toText(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w300,
                                      color: (AppColors.isDarkMode()
                                              ? AppColors.whitePrimary
                                              : AppColors.darkPrimary)
                                          .withValues(alpha: 0.5)),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            controller
                                .formatDateTime(controller
                                    .transferAmountModel[index].createdDate!
                                    .toDate())
                                .toText(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w400,
                                  overflow: TextOverflow.visible,
                                  maxLine: 2,
                                  color: AppColors.isDarkMode()
                                      ? AppColors.whitePrimary
                                      : AppColors.darkPrimary,
                                ),
                            4.height,
                            Container(
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5),
                                  border: Border.all(
                                      color: controller
                                                  .transferAmountModel[index]
                                                  .status!
                                                  .toLowerCase() ==
                                              StaticStrings.rejected.toLowerCase()
                                          ? AppColors.redPrimary
                                          : controller
                                                      .transferAmountModel[
                                                          index]
                                                      .status!
                                                      .toLowerCase() ==
                                                  StaticStrings.approved
                                                      .toLowerCase()
                                              ? AppColors.greenPrimary
                                              : AppColors.yellowPrimary)),
                              child: (controller.transferAmountModel[index]
                                              .status!
                                              .toLowerCase() ==
                                          StaticStrings.rejected.toLowerCase()
                                      ? Constants.rejected.tr
                                      : controller.transferAmountModel[index]
                                                  .status!
                                                  .toLowerCase() ==
                                              StaticStrings.approved.toLowerCase()
                                          ? Constants.approved.tr
                                          : controller
                                                      .transferAmountModel[
                                                          index]
                                                      .status!
                                                      .toLowerCase() ==
                                                  StaticStrings.pendingText
                                                      .toLowerCase()
                                              ? Constants.pendingText.tr
                                              : "")
                                  .toText(
                                      fontSize: 12,
                                      color: controller
                                                  .transferAmountModel[index]
                                                  .status!
                                                  .toLowerCase() ==
                                              StaticStrings.rejected.toLowerCase()
                                          ? AppColors.redPrimary
                                          : controller.transferAmountModel[index]
                                                      .status!
                                                      .toLowerCase() ==
                                                  StaticStrings.approved.toLowerCase()
                                              ? AppColors.greenPrimary
                                              : AppColors.yellowPrimary)
                                  .center
                                  .paddingSymmetric(horizontal: 7.w, vertical: 2.h),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ).onPress(() {
                    controller.selectedTransferAmountRequest =
                        controller.transferAmountModel[index];
                    Get.toNamed(RouterHelper.transferAmountRequestDetailScreen);
                  });
                },
                separatorBuilder: (context, index) {
                  return 10.height;
                },
              ).paddingSymmetric(vertical: 15.h, horizontal: 20.w);
      },
    );
  }
}

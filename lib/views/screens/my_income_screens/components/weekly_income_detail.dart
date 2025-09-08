import 'package:driver/controllers/my_incomes_controller.dart';
import 'package:driver/helper/router_helper.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/currency_string.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/views/screens/my_income_screens/components/components/amount_type_widget.dart';
import 'package:driver/views/screens/my_income_screens/components/components/no_ride_income_widget.dart';
import 'package:driver/views/screens/my_income_screens/components/components/rides_distance_detail.dart';
import 'package:driver/views/screens/my_income_screens/components/components/speech_bubble.dart';
import 'package:driver/views/screens/my_income_screens/components/components/transaction_history_tile.dart';
import 'package:driver/views/widgets/custom_divider.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WeeklyIncomeDetail extends StatelessWidget {
  const WeeklyIncomeDetail({super.key});

  @override
  Widget build(BuildContext context) {
    // Get.put(controller);
    return GetBuilder<MyIncomesController>(
      builder: (controller) {
        return controller.weeklyEarningModel.totalEarnings != null
            ? (controller.weeklyEarningModel.transactionHistory?.length ?? 0) ==
                    0
                ? NoRideIncomeWidget()
                : SingleChildScrollView(
                    child: Column(
                      children: [
                        // Pie Chatrt
                        Column(
                          children: [
                            SizedBox(
                              height: 320.h,
                              width: 320.h,
                              child: Stack(
                                alignment: Alignment.topCenter,
                                children: [
                                  PieChart(
                                    PieChartData(
                                      sections: [
                                        PieChartSectionData(
                                          value: (controller.weeklyEarningModel
                                                  .cashEarnings! /
                                              controller.weeklyEarningModel
                                                  .totalEarnings!),
                                          color: AppColors.yellowTertiary,
                                          radius: 35.h,
                                          title: '',
                                          badgePositionPercentageOffset: 1.6,
                                          badgeWidget: SpeechBubble(
                                            text: currencyString(
                                                "${controller.weeklyEarningModel.cashEarnings}"),
                                            isLeft: false,
                                            topPadding: 0,
                                          ),
                                        ),
                                        PieChartSectionData(
                                          value: (controller.weeklyEarningModel
                                                  .otherEarnings! /
                                              controller.weeklyEarningModel
                                                  .totalEarnings!),
                                          color: AppColors.redSecondary,
                                          radius: 35.h,
                                          title: '',
                                          badgePositionPercentageOffset: 1.6,
                                          badgeWidget: SpeechBubble(
                                            text: currencyString(
                                                "${controller.weeklyEarningModel.otherEarnings}"),
                                            topPadding: 20.h,
                                            isLeft: (controller
                                                        .weeklyEarningModel
                                                        .cardEarnings !=
                                                    0 &&
                                                controller.weeklyEarningModel
                                                        .cashEarnings !=
                                                    0),
                                          ),
                                        ),
                                        PieChartSectionData(
                                          value: (controller.weeklyEarningModel
                                                  .cardEarnings! /
                                              controller.weeklyEarningModel
                                                  .totalEarnings!),
                                          color: AppColors.yellowPrimary,
                                          radius: 35.h,
                                          title: '',
                                          badgePositionPercentageOffset: 1.6,
                                          badgeWidget: SpeechBubble(
                                            text: currencyString(
                                                "${controller.weeklyEarningModel.cardEarnings}"),
                                            isLeft: (controller
                                                        .weeklyEarningModel
                                                        .cashEarnings !=
                                                    0 &&
                                                controller.weeklyEarningModel
                                                        .otherEarnings !=
                                                    0),
                                          ),
                                        ),
                                      ],
                                      centerSpaceRadius: 80,
                                      sectionsSpace: 0,
                                    ),
                                  ),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      currencyString(
                                              "${controller.weeklyEarningModel.totalEarnings}")
                                          .toText(
                                        color: AppColors.isDarkMode()
                                            ? AppColors.whitePrimary
                                            : AppColors.darkPrimary,
                                        fontSize: 30,
                                        fontWeight: w700,
                                      ),
                                      Constants.weeklyEarning.tr.toText(
                                          color: (AppColors.isDarkMode()
                                                  ? AppColors.whitePrimary
                                                  : AppColors.darkPrimary)
                                              .withValues(alpha: 0.5),
                                          fontSize: 14,
                                          fontWeight: w300),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            // Earnig Detail
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                AmountTypeWidget(
                                    amount:
                                        "${controller.weeklyEarningModel.cashEarnings}",
                                    amountType: Constants.cashText.tr,
                                    color: AppColors.yellowTertiary),
                                Container(
                                  height: 20.h,
                                  width: 0.8,
                                  color: AppColors.isDarkMode()
                                      ? AppColors.darkQuaternary
                                      : AppColors.black.withValues(alpha: 0.1),
                                ),
                                AmountTypeWidget(
                                    amount:
                                        "${controller.weeklyEarningModel.cardEarnings}",
                                    amountType: Constants.cardText.tr,
                                    color: AppColors.yellowPrimary),
                                Container(
                                  height: 20.h,
                                  width: 0.8,
                                  color: AppColors.isDarkMode()
                                      ? AppColors.darkQuaternary
                                      : AppColors.black.withValues(alpha: 0.1),
                                ),
                                AmountTypeWidget(
                                    amount:
                                        "${controller.weeklyEarningModel.otherEarnings}",
                                    amountType: Constants.otherText.tr,
                                    color: AppColors.redPrimary),
                              ],
                            ),
                            20.height,
                            // Ride & Distance Detail
                            Container(
                              alignment: Alignment.center,
                              padding: EdgeInsets.symmetric(
                                  horizontal: 16.w, vertical: 16.h),
                              decoration: BoxDecoration(
                                color: AppColors.isDarkMode()
                                    ? AppColors.darkSecondary
                                    : AppColors.black.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                children: [
                                  RidesDistanceDetail(
                                      number:
                                          '${controller.weeklyEarningModel.totalRides}',
                                      title: Constants.totalRides.tr),
                                  RidesDistanceDetail(
                                      number:
                                          '${controller.weeklyEarningModel.totalDistance}',
                                      title:
                                          Constants.distanceType.toUpperCase()),
                                  RidesDistanceDetail(
                                    number:
                                        '${controller.weeklyEarningModel.totalPoints ?? 0}',
                                    title: Constants.pointsEarned.tr,
                                  ),
                                ],
                              ),
                            ),
                            16.height,
                            Constants.transactionHistory.tr
                                .toText(
                                  color: AppColors.isDarkMode()
                                      ? AppColors.whitePrimary
                                      : AppColors.darkPrimary,
                                  fontSize: 16,
                                  fontWeight: w400,
                                )
                                .centerLeft,
                            12.height,
                          ],
                        ).paddingSymmetric(horizontal: 16.w),
                        // Transaction History
                        ListView.separated(
                            physics: NeverScrollableScrollPhysics(),
                            padding: EdgeInsets.zero,
                            shrinkWrap: true,
                            itemCount: controller.weeklyEarningModel
                                    .transactionHistory?.length ??
                                0,
                            separatorBuilder: (context, index) {
                              return ListDivider();
                            },
                            itemBuilder: (context, index) {
                              final transaction = controller.weeklyEarningModel
                                  .transactionHistory?[index];
                              return TransactionHistoryTile(
                                amount: "${transaction?.orderAmount}",
                                payBy: '${transaction?.paymentType}',
                                time: '${transaction?.createdDate}',
                              ).onPress(() => Get.toNamed(
                                  RouterHelper.tripDetailScreen,
                                  arguments: transaction));
                            }),
                      ],
                    ),
                  )
            : SizedBox();
      },
    );
  }
}

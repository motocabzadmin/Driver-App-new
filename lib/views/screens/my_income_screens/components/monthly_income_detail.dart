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

class MonthlyIncomeDetail extends StatefulWidget {
  const MonthlyIncomeDetail({super.key});

  @override
  State<MonthlyIncomeDetail> createState() => _MonthlyIncomeDetailState();
}

class _MonthlyIncomeDetailState extends State<MonthlyIncomeDetail> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<MyIncomesController>(
      builder: (controller) {
        return controller.monthlyEarningModel.totalEarnings != null
            ? (controller.monthlyEarningModel.transactionHistory?.length ??
                        0) ==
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
                                          value: (controller.monthlyEarningModel
                                                  .cashEarnings! /
                                              controller.monthlyEarningModel
                                                  .totalEarnings!),
                                          color: AppColors.yellowTertiary,
                                          radius: 35.h,
                                          title: '',
                                          badgePositionPercentageOffset: 1.6,
                                          badgeWidget: SpeechBubble(
                                            text: currencyString(
                                                "${controller.monthlyEarningModel.cashEarnings}"),
                                            isLeft: false,
                                            topPadding: 0,
                                          ),
                                        ),
                                        PieChartSectionData(
                                          value: (controller.monthlyEarningModel
                                                  .otherEarnings! /
                                              controller.monthlyEarningModel
                                                  .totalEarnings!),
                                          color: AppColors.redSecondary,
                                          radius: 35.h,
                                          title: '',
                                          badgePositionPercentageOffset: 1.6,
                                          badgeWidget: SpeechBubble(
                                            text: currencyString(
                                                "${controller.monthlyEarningModel.otherEarnings}"),
                                            topPadding: 20.h,
                                            isLeft: (controller
                                                        .monthlyEarningModel
                                                        .cardEarnings !=
                                                    0 &&
                                                controller.monthlyEarningModel
                                                        .cashEarnings !=
                                                    0),
                                          ),
                                        ),
                                        PieChartSectionData(
                                          value: (controller.monthlyEarningModel
                                                  .cardEarnings! /
                                              controller.monthlyEarningModel
                                                  .totalEarnings!),
                                          color: AppColors.yellowPrimary,
                                          radius: 35.h,
                                          title: '',
                                          badgePositionPercentageOffset: 1.6,
                                          badgeWidget: SpeechBubble(
                                            text: currencyString(
                                                "${controller.monthlyEarningModel.cardEarnings}"),
                                            isLeft: (controller
                                                        .monthlyEarningModel
                                                        .cashEarnings !=
                                                    0 &&
                                                controller.monthlyEarningModel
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
                                              "${controller.monthlyEarningModel.totalEarnings}")
                                          .toText(
                                        color: AppColors.isDarkMode()
                                            ? AppColors.whitePrimary
                                            : AppColors.darkPrimary,
                                        fontSize: 30,
                                        fontWeight: w700,
                                      ),
                                      Constants.monthlyEarning.tr.toText(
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
                                        "${controller.monthlyEarningModel.cashEarnings}",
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
                                        "${controller.monthlyEarningModel.cardEarnings}",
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
                                        "${controller.monthlyEarningModel.otherEarnings}",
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
                                          '${controller.monthlyEarningModel.totalRides}',
                                      title: Constants.totalRides.tr),
                                  RidesDistanceDetail(
                                      number:
                                          '${controller.monthlyEarningModel.totalDistance}',
                                      title:
                                          Constants.distanceType.toUpperCase()),
                                  RidesDistanceDetail(
                                    number:
                                        '${controller.monthlyEarningModel.totalPoints ?? 0}',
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
                            itemCount: controller.monthlyEarningModel
                                    .transactionHistory?.length ??
                                0,
                            separatorBuilder: (context, index) {
                              return ListDivider();
                            },
                            itemBuilder: (context, index) {
                              final transaction = controller.monthlyEarningModel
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

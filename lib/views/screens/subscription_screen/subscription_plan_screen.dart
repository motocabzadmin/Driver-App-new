import 'package:driver/constant/collection_name.dart';
import 'package:driver/controllers/subscription_controller.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/currency_string.dart';
import 'package:driver/utils/dimension.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/screens/subscription_screen/components/features_list_widgets.dart';
import 'package:driver/views/screens/subscription_screen/components/subscription_botttom_button.dart';
import 'package:driver/views/screens/subscription_screen/components/subscription_plans_widget.dart';
import 'package:driver/views/widgets/custom_appbars.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/primary_button.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:driver/views/widgets/show_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class SubscriptionPlanScreen extends StatelessWidget {
  const SubscriptionPlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SubscriptionController controller = Get.find<SubscriptionController>();
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppColors.transparentStatusBar(),
      child: GetBuilder<SubscriptionController>(
        builder: (_) {
          return SafeArea(
            top: false,
            child: PopScope(
              canPop: true,
              onPopInvokedWithResult: (didPop, result) =>
                  controller.selectedSubscriptionTab = 0,
              child: Stack(
                children: [
                  Positioned(
                    top: 0,
                    child: Container(
                      height: screenHeight * 0.2,
                      width: screenWidth,
                      decoration: BoxDecoration(color: AppColors.greenPrimary),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    child: Container(
                      height: screenHeight * 0.8,
                      width: screenWidth,
                      decoration: BoxDecoration(
                          color: AppColors.isDarkMode()
                              ? AppColors.black
                              : AppColors.whitePrimary),
                    ),
                  ),
                  Scaffold(
                    backgroundColor: AppColors.transparent,
                    appBar: DrawerAppBar(
                      title: controller.selectedSubscriptionTab == 1
                          ? Constants.commissionBasedPlan.tr
                          : Constants.chooseYourSubscriptionPlan.tr,
                      isBack: true,
                      isProfileShown: false,
                    ),
                    body: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        // controller.selectedSubscriptionTab == 0
                        //     ? Constants.aSimpleWayToEarnWithoutUpfrontCost.tr
                        //         .toText(
                        //           fontSize: 14,
                        //           fontWeight: w400,
                        //           color: AppColors.whitePrimary,
                        //         )
                        //         .paddingSymmetric(horizontal: 20.w)
                        //     : SizedBox(),
                        // 14.height,
                        Expanded(
                          child: Container(
                            width: screenWidth,
                            padding: EdgeInsets.symmetric(
                                horizontal: 20.w, vertical: 20.h),
                            decoration: BoxDecoration(
                              color: AppColors.isDarkMode()
                                  ? AppColors.black
                                  : AppColors.whitePrimary,
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(33),
                                topRight: Radius.circular(33),
                              ),
                            ),
                            child: SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  Row(
                                    children: <Widget>[
                                      PrimaryButton(
                                        buttonName: Constants.subscriptionText,
                                        buttonColor: controller
                                                    .selectedSubscriptionTab ==
                                                0
                                            ? null
                                            : (AppColors.isDarkMode()
                                                ? AppColors.darkTertiary
                                                : AppColors.greyPrimary),
                                        borderColor: controller
                                                    .selectedSubscriptionTab ==
                                                0
                                            ? null
                                            : (AppColors.isDarkMode()
                                                ? AppColors.darkTertiary
                                                : AppColors.greyPrimary),
                                        buttonTextColor: controller
                                                    .selectedSubscriptionTab ==
                                                0
                                            ? (AppColors.isDarkMode()
                                                ? AppColors.darkQuinary
                                                    .withValues(alpha: 0.8)
                                                : null)
                                            : (AppColors.isDarkMode()
                                                ? AppColors.whitePrimary
                                                : AppColors.darkQuinary),
                                        radius: 10,
                                        onPressed: () => controller
                                            .setSelectedSubscriptionTab(0),
                                      ).expanded,
                                      12.width,
                                      PrimaryButton(
                                        buttonName: Constants.commissionText,
                                        buttonColor: controller
                                                    .selectedSubscriptionTab ==
                                                1
                                            ? null
                                            : (AppColors.isDarkMode()
                                                ? AppColors.darkTertiary
                                                : AppColors.greyPrimary),
                                        borderColor: controller
                                                    .selectedSubscriptionTab ==
                                                1
                                            ? null
                                            : (AppColors.isDarkMode()
                                                ? AppColors.darkTertiary
                                                : AppColors.greyPrimary),
                                        buttonTextColor: controller
                                                    .selectedSubscriptionTab ==
                                                1
                                            ? (AppColors.isDarkMode()
                                                ? AppColors.darkQuinary
                                                    .withValues(alpha: 0.8)
                                                : null)
                                            : (AppColors.isDarkMode()
                                                ? AppColors.whitePrimary
                                                : AppColors.darkQuinary),
                                        radius: 10,
                                        onPressed: () => controller
                                            .setSelectedSubscriptionTab(1),
                                      ).expanded,
                                    ],
                                  ),
                                  20.height,
                                  controller.selectedSubscriptionTab == 0
                                      ? Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Constants.chooseYourPlan.tr.toText(
                                              fontSize: 16,
                                              fontWeight: w400,
                                              color: AppColors.isDarkMode()
                                                  ? AppColors.whitePrimary
                                                  : AppColors.darkQuaternary,
                                            ),
                                            12.height,
                                            SubscriptionPlansWidget(
                                              subscriptionModelList: controller
                                                  .subscrptionPlansList,
                                              onTap: (subscriptionModel) =>
                                                  controller
                                                      .setSelectedSubscriptionIndex(
                                                          subscriptionModel),
                                            ),
                                            // Features/Benifits
                                            controller
                                                        .getActiveSubscriptionModel()
                                                        ?.isSelected ==
                                                    true
                                                ? FeaturesListWidgets(
                                                    title: Constants
                                                        .planFeatures.tr,
                                                    pointsList: controller
                                                            .getActiveSubscriptionModel()
                                                            ?.planFeatures ??
                                                        [],
                                                  ).paddingOnly(top: 20.h)
                                                : SizedBox(),
                                          ],
                                        )
                                      : Column(
                                          children: <Widget>[
                                            Container(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 20.w,
                                                  vertical: 15.h),
                                              decoration: BoxDecoration(
                                                color: AppColors.isDarkMode()
                                                    ? AppColors.darkTertiary
                                                    : AppColors.whitePrimary,
                                                border: AppColors.isDarkMode()
                                                    ? null
                                                    : Border.all(
                                                        color: AppColors
                                                            .greyPrimary),
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: <Widget>[
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: <Widget>[
                                                      Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: <Widget>[
                                                          Constants.planType.tr
                                                              .toText(
                                                            fontSize: 14,
                                                            fontWeight: w400,
                                                            color: AppColors
                                                                .greyQuinary,
                                                          ),
                                                          10.height,
                                                          Constants
                                                              .commissionText.tr
                                                              .toText(
                                                            fontSize: 18,
                                                            fontWeight: w600,
                                                            color: AppColors
                                                                    .isDarkMode()
                                                                ? AppColors
                                                                    .whitePrimary
                                                                : AppColors
                                                                    .darkQuaternary,
                                                          )
                                                        ],
                                                      ),
                                                      Container(
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                                vertical: 12.w,
                                                                horizontal:
                                                                    12.w),
                                                        alignment:
                                                            Alignment.center,
                                                        decoration:
                                                            BoxDecoration(
                                                          color: AppColors
                                                                  .isDarkMode()
                                                              ? AppColors.black
                                                              : AppColors
                                                                  .greyTertiary,
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(10),
                                                        ),
                                                        child: svgAssetImage(
                                                          Images.iconCommission,
                                                          color: AppColors
                                                                  .isDarkMode()
                                                              ? AppColors
                                                                  .whitePrimary
                                                              : AppColors
                                                                  .greenPrimary,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  15.height,
                                                  Container(
                                                    height: 50.h,
                                                    width: screenWidth,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              50),
                                                      border:
                                                          AppColors.isDarkMode()
                                                              ? Border.all(
                                                                  color: AppColors
                                                                      .darkSecondary,
                                                                )
                                                              : null,
                                                    ),
                                                    child: Container(
                                                      alignment:
                                                          Alignment.center,
                                                      decoration: BoxDecoration(
                                                        color: AppColors
                                                                .isDarkMode()
                                                            ? AppColors.black
                                                            : AppColors
                                                                .greyTertiary,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(50),
                                                        border: AppColors
                                                                .isDarkMode()
                                                            ? Border.all(
                                                                color: AppColors
                                                                    .darkSecondary,
                                                              )
                                                            : null,
                                                        boxShadow: AppColors
                                                                .isDarkMode()
                                                            ? [
                                                                BoxShadow(
                                                                  color: AppColors
                                                                      .whitePrimary
                                                                      .withValues(
                                                                          alpha:
                                                                              0.25),
                                                                  spreadRadius:
                                                                      -0.8,
                                                                  blurRadius: 4,
                                                                  offset:
                                                                      Offset(
                                                                          -0.8,
                                                                          0.8),
                                                                ),
                                                              ]
                                                            : null,
                                                      ),
                                                      child:
                                                          "${Constants.commissionRate.tr} ${controller.adminCommission.type == 'fix' ? currencyStringInInteger(controller.adminCommission.amount ?? '') : "${controller.adminCommission.amount}%"}"
                                                              .toText(
                                                        color: AppColors
                                                                .isDarkMode()
                                                            ? AppColors
                                                                .whitePrimary
                                                            : AppColors
                                                                .greenPrimary,
                                                        fontSize: 16,
                                                        fontWeight: w400,
                                                      ),
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ),
                                            // Features/Benifits
                                            FeaturesListWidgets(
                                              title: Constants.benefits.tr,
                                              pointsList: controller
                                                      .adminCommisionListModel
                                                      .planFeatures ??
                                                  [],
                                            ).paddingOnly(top: 20.h),
                                          ],
                                        ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    bottomNavigationBar: SubscriptionBotttomButton(
                      title: controller.selectedSubscriptionTab == 0
                          ? (controller.getSelectedSubscriptionModel() == null
                              ? Constants.chooseYourPlan.tr
                              : "${Constants.subscribeNow.tr} - ${formatAmountandAddSymbols(controller.getSelectedSubscriptionModel()?.amount ?? '')}/${controller.getSelectedSubscriptionModel()?.duration?.tr.toLowerCase()}")
                          : Constants.subscribeNow.tr,
                      buttonColor: controller.selectedSubscriptionTab == 0
                          ? null
                          : controller.currentSubscribedPlan.id !=
                                  CollectionName.adminCommission
                              ? null
                              : (AppColors.isDarkMode()
                                  ? AppColors.darkSecondary
                                  : AppColors.black.withValues(alpha: 0.1)),
                      onTap: () async {
                        // Pay for Subscription
                        if (controller.selectedSubscriptionTab == 1) {
                          // Subscribe Admin Commission
                          if (controller.currentSubscribedPlan.id !=
                              CollectionName.adminCommission) {
                            controller.setLoading(true);
                            await controller
                                .updateDriverAdminCommission()
                                .then((_) async {
                              await controller.getSubscriptionPlans();
                              controller.setLoading(false);
                              Get.back();
                            });
                          }
                        } else if (controller.getSelectedSubscriptionModel() ==
                            null) {
                          showToast(Constants.pleaseSelectSubscriptionPlan.tr);
                        } else {
                          controller.makePayment();
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

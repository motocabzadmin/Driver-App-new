import 'package:driver/controllers/wallets_controller.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/dimension.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/screens/my_income_screens/components/trip_detail_row.dart';
import 'package:driver/views/widgets/custom_appbars.dart';
import 'package:driver/views/widgets/extention/border_extension.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class TransferAmountRequestDetailScreen extends StatelessWidget {
  const TransferAmountRequestDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppColors.transparentStatusBar(),
      child: GetBuilder<WalletsController>(
        builder: (controller) {
          return SafeArea(
            top: false,
            child: Scaffold(
              backgroundColor: AppColors.greenPrimary,
              appBar: DrawerAppBar(
                title: Constants.transfer,
                isBack: true,
                isProfileShown: false,
              ),
              body: Container(
                height: screenHeight,
                width: screenWidth,
                padding: EdgeInsetsDirectional.symmetric(
                    horizontal: 16.w, vertical: 20.h),
                decoration: BoxDecoration(
                  color: AppColors.isDarkMode()
                      ? AppColors.darkPrimary
                      : AppColors.whitePrimary,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(33),
                    topRight: Radius.circular(33),
                  ),
                ),
                child: Wrap(
                  children: [
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Column(
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 16.w, vertical: 50.h),
                              decoration: BoxDecoration(
                                color: AppColors.isDarkMode()
                                    ? AppColors.darkSecondary
                                    : AppColors.whitePrimary,
                                border: AppColors.isDarkMode()
                                    ? null
                                    : Border.all(
                                        color: AppColors.black
                                            .withValues(alpha: 0.1)),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Column(
                                children: [
                                  Container(
                                    height: 100.h,
                                    width: 100.h,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: AppColors.greenPrimary,
                                    ),
                                    child: svgAssetImage(Images.iconTripRecipt),
                                  ),
                                  10.height,
                                  Constants.transferDetail.tr.toText(
                                    fontSize: 18,
                                    fontWeight: w400,
                                    color: (AppColors.isDarkMode()
                                            ? AppColors.whitePrimary
                                            : AppColors.darkPrimary)
                                        .withValues(alpha: 0.8),
                                  ),
                                  30.height,
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 15.w, vertical: 15.h),
                                    decoration: BoxDecoration(
                                      borderRadius: borderRadiusCircular(10),
                                      border: Border.all(
                                        color: (AppColors.isDarkMode()
                                                ? AppColors.whitePrimary
                                                : AppColors.darkPrimary)
                                            .withValues(alpha: 0.5),
                                      ),
                                    ),
                                    child: Column(
                                      children: [
                                        TripDetailRow(
                                            title: Constants.hintDriverName.tr,
                                            value: controller
                                                .selectedTransferAmountRequest!
                                                .driverName!),
                                        TripDetailRow(
                                            title: Constants.driverEmail.tr,
                                            value: controller
                                                .selectedTransferAmountRequest!
                                                .driverEmail!),
                                        TripDetailRow(
                                            title: Constants.driverNumber.tr,
                                            value: controller
                                                .selectedTransferAmountRequest!
                                                .driverPhoneNumber!),
                                        TripDetailRow(
                                            title: Constants
                                                .hintDriverVehicleName.tr,
                                            value: controller
                                                .selectedTransferAmountRequest!
                                                .vehicleName!),
                                        TripDetailRow(
                                            title:
                                                Constants.vehiclePlateNumber.tr,
                                            value: controller
                                                .selectedTransferAmountRequest!
                                                .vehiclePlateNumber!),
                                        TripDetailRow(
                                            title: Constants.transferAmount.tr,
                                            value: controller
                                                .selectedTransferAmountRequest!
                                                .amount!),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            20.height,
                          ],
                        ),
                        Positioned(
                          bottom: 0,
                          child: Container(
                            height: 42.h,
                            width: 138.w,
                            // alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: borderRadiusCircular(50),
                              color: AppColors.greenPrimary,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                svgAssetImage(Images.iconBackTripDetail,
                                    height: 24.h, width: 24.h),
                                5.width,
                                Constants.goBack.tr.toText(
                                  fontSize: 16,
                                  color: AppColors.whitePrimary,
                                  fontWeight: w400,
                                )
                              ],
                            ),
                          ).onPress(() => Get.back()),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

import 'package:driver/controllers/my_wallet_controller.dart';
import 'package:driver/main.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/currency_string.dart';
import 'package:driver/utils/dimension.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/screens/home_screen/components/payment_methods_bottomsheets.dart';
import 'package:driver/views/screens/home_screen/components/topup_keypad_tile.dart';
import 'package:driver/views/widgets/cross_button.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

showEnterTopUpAmountBottomSheet() {
  showModalBottomSheet(
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(33),
        topRight: Radius.circular(33),
      ),
    ),
    isScrollControlled: true,
    backgroundColor: AppColors.darkPrimary,
    context: navigatorKey.currentContext!,
    builder: (BuildContext context) {
      return GetBuilder<MyWalletController>(
        init: MyWalletController(),
        builder: (controller) {
          return SafeArea(
            child: Wrap(
              children: [
                Stack(
                  children: [
                    Positioned(
                      top: -110.h,
                      right: -30.w,
                      child: Image.asset(
                        height: 350.h,
                        width: screenWidth,
                        Images.topUpBackgroundimage,
                        fit: BoxFit.fill,
                      ),
                    ),
                    Column(
                      children: [
                        CrossButton().paddingOnly(top: 24.h),
                        Constants.enterTopUpAmount.tr
                            .toText(
                              fontSize: 18,
                              fontWeight: w300,
                              color: (AppColors.isDarkMode()
                                      ? AppColors.whitePrimary
                                      : AppColors.darkPrimary)
                                  .withValues(alpha: 0.5),
                            )
                            .center
                            .paddingSymmetric(vertical: 8.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              height: 48.h,
                              width: 48.h,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: AppColors.darkTertiary,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: svgAssetImage(Images.iconMinus),
                            ).onPress(() => controller.substractAmount()),
                            currencyString(controller.enteredAmount).toText(
                              fontSize: 28,
                              fontWeight: w700,
                              color: AppColors.isDarkMode()
                                  ? AppColors.whitePrimary
                                  : AppColors.darkPrimary,
                            ),
                            Container(
                              height: 48.h,
                              width: 48.h,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: AppColors.greenPrimary,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: svgAssetImage(Images.iconPlus),
                            ).onPress(() => controller.addAmount()),
                          ],
                        ).paddingOnly(bottom: 30.h),
                        Container(
                          height: 80.h,
                          width: 80.h,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: AppColors.greenPrimary,
                            shape: BoxShape.circle,
                          ),
                          child: svgAssetImage(Images.iconNextArrowRight),
                        )
                            .onPress(() {
                              controller.getValidAmountIsValidStatus();
                              if (controller.enterAmountValueIsValid) {
                                showPaymentMethodsBottomSheet();
                              }
                            })
                            .paddingOnly(bottom: 30.h)
                            .center,
                      ],
                    ).paddingSymmetric(horizontal: 16.w),
                  ],
                ),
                SizedBox(
                  height: 400.h,
                  child: GridView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      childAspectRatio:
                          1.4, // Adjust the aspect ratio for height
                    ),
                    itemCount: 12,
                    itemBuilder: (context, index) {
                      return TopUpKeypadTile(
                        title: index == 11
                            ? svgAssetImage(Images.iconKeypadBack).center
                            : controller.getAmountButtons(index).toText(
                                  fontSize: 28,
                                  color: AppColors.darkQuinary,
                                  textAlign: TextAlign.center,
                                  fontWeight: w700,
                                ),
                        onTap: () => controller.onKeypadTap(index),
                      );
                    },
                  ),
                ),
              ],
            ).paddingOnly(
              bottom: MediaQuery.viewInsetsOf(context).bottom,
            ),
          );
        },
      );
    },
  );
}

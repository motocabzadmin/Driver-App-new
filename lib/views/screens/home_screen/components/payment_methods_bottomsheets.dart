import 'package:driver/controllers/my_wallet_controller.dart';
import 'package:driver/main.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/screens/authentication_screeens/profile_creation_screens/components/payment_method_tile.dart';
import 'package:driver/views/widgets/cross_button.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:driver/views/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

showPaymentMethodsBottomSheet() {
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
                  alignment: Alignment.center,
                  children: [
                    Constants.paymentMethod.tr
                        .toText(
                          fontSize: 18,
                          fontWeight: w700,
                          color: AppColors.isDarkMode()
                              ? AppColors.whitePrimary
                              : AppColors.darkPrimary,
                        )
                        .center,
                    CrossButton(),
                  ],
                ),
                ListView.builder(
                  shrinkWrap: true,
                  physics: AlwaysScrollableScrollPhysics(),
                  itemCount: controller.paymentMethodList.length,
                  itemBuilder: (context, index) {
                    final item = controller.paymentMethodList[index];
                    return PaymentMethodTile(
                        icon: item.iconName,
                        title: item.title.tr,
                        onTap: () {
                          // On Tap Payment Method
                          if (item.title == Constants.bankAccount) {
                            // Go to Add Bank Detail Screen
                          }
                        });
                  },
                ).paddingSymmetric(vertical: 16.h),
                PrimaryButtonWithIcon(
                        height: 42.h,
                        width: 180.w,
                        radius: 24.h,
                        buttonName: Constants.addNewCard,
                        borderColor: AppColors.greenPrimary,
                        buttonTextColor: AppColors.greenPrimary,
                        buttonColor:
                            AppColors.greenPrimary.withValues(alpha: 0.2),
                        svgIcon: svgAssetImage(
                          Images.iconPlus,
                          height: 18.h,
                          width: 18.h,
                          color: AppColors.greenPrimary,
                        ),
                        onPressed: () {
                          // Add New Card
                        })
                    .paddingSymmetric(vertical: 8.h)
                    .center,
              ],
            ).paddingSymmetric(horizontal: 16.w, vertical: 24.h),
          ).paddingOnly(
            bottom: MediaQuery.viewInsetsOf(context).bottom,
          );
        },
      );
    },
  );
}

import 'package:driver/controllers/driver_negotiation_controller.dart';
import 'package:driver/helper/validation.dart';
import 'package:driver/main.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/currency_string.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/views/widgets/custom_text_field.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:driver/views/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

showQuickSelectBottomsheet() {
  showModalBottomSheet(
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(33),
        topRight: Radius.circular(33),
      ),
    ),
    isDismissible: true,
    isScrollControlled: true,
    backgroundColor:
        AppColors.isDarkMode() ? AppColors.darkPrimary : AppColors.whitePrimary,
    context: navigatorKey.currentContext!,
    useSafeArea: true,
    builder: (BuildContext context) {
      return GetBuilder<DriverNegotiationController>(builder: (controller) {
        return Wrap(
          alignment: WrapAlignment.center,
          children: [
            Form(
              key: controller.quickSelectFormKey,
              child: Column(
                children: [
                  CustomTextField(
                      controller: controller.quickSelectController,
                      textInputAction: TextInputAction.done,
                      textInputType: TextInputType.number,
                      autofocus: true,
                      isOutsideFocus: false,
                      textInputFormatterList: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(6),
                        FilteringTextInputFormatter.allow(
                            RegExp(r'^[1-9][0-9]*$')),
                      ],
                      fillColor: AppColors.isDarkMode()
                          ? AppColors.black
                          : AppColors.whitePrimary,
                      hintText: Constants.hintEnterAmount.tr,
                      onChanged: (value) =>
                          Validation.validateAndRestrictInputAmount(
                              value ?? '',
                              double.parse(controller
                                          .orderModel.systemGenratedFare ??
                                      "0")
                                  .toInt()),
                      validator: (value) =>
                          Validation.validateAndRestrictInputAmount(
                              value ?? '',
                              double.parse(controller
                                          .orderModel.systemGenratedFare ??
                                      "0")
                                  .toInt())),
                  12.height,
                  Constants.quickSelect.tr.toText(
                    fontSize: 12,
                    fontWeight: w400,
                    color: AppColors.isDarkMode()
                        ? AppColors.whitePrimary.withValues(alpha: 0.6)
                        : AppColors.darkQuaternary,
                  ),
                  12.height,
                  SizedBox(
                    height: 40.h,
                    child: ListView.separated(
                      padding: EdgeInsets.zero,
                      itemCount: controller.suggestedAmount.length,
                      shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      separatorBuilder: (context, index) => 10.width,
                      itemBuilder: (BuildContext context, int index) {
                        final item = controller.suggestedAmount[index];
                        return Container(
                          padding: EdgeInsets.symmetric(
                              vertical: 8.h, horizontal: 16.w),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: AppColors.isDarkMode()
                                  ? AppColors.whitePrimary
                                      .withValues(alpha: 0.2)
                                  : AppColors.greyPrimary,
                            ),
                            color: AppColors.isDarkMode()
                                ? AppColors.whitePrimary.withValues(alpha: 0.1)
                                : AppColors.quickSelectButtonBackgroundColor,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: currencyStringInInteger(item).toText(
                            fontSize: 18,
                            fontWeight: w400,
                            color: AppColors.isDarkMode()
                                ? AppColors.whitePrimary
                                : AppColors.black,
                          ),
                        ).onPress(() => controller.setSelectedAmount(item));
                      },
                    ),
                  ),
                  20.height,
                  controller.checkEnteredAmount()
                      ? PrimaryButton(
                          buttonName: Constants.continueText.tr.toUpperCase(),
                          onPressed: () {
                            if (controller.quickSelectFormKey.currentState!
                                .validate()) {
                              controller.onQuickSelectBottomSheeetClose();
                            }
                          })
                      : SizedBox(),
                ],
              ).paddingSymmetric(horizontal: 16.w, vertical: 24.h),
            ),
          ],
        ).paddingOnly(bottom: MediaQuery.of(context).viewInsets.bottom);
      });
    },
  );
}

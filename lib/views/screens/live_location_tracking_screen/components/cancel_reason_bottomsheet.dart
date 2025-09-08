import 'package:driver/controllers/live_tracking_controller.dart';
import 'package:driver/helper/validation.dart';
import 'package:driver/main.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/widgets/cross_button.dart';
import 'package:driver/views/widgets/custom_text_field.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:driver/views/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

showCancelReasonBottomsheet() {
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
      return GetBuilder<LiveTrackingController>(builder: (controller) {
        return PopScope(
          onPopInvokedWithResult: (didPop, result) =>
              controller.setSelectedReason(Constants.selectReason),
          child: Wrap(
            alignment: WrapAlignment.center,
            children: [
              Form(
                key: controller.otherReasonFormKey,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Constants.selectReason.tr.toText(
                          color: AppColors.isDarkMode()
                              ? AppColors.whitePrimary
                              : AppColors.darkPrimary,
                          fontSize: 18,
                          fontWeight: w700,
                        ),
                        CrossButton(),
                      ],
                    ),
                    28.height,
                    // Dropdown
                    Container(
                      decoration: BoxDecoration(
                          color: AppColors.isDarkMode()
                              ? AppColors.black
                              : AppColors.whitePrimary,
                          borderRadius: BorderRadius.circular(10)),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButtonFormField<String>(
                          menuMaxHeight: 300.h,
                          borderRadius: BorderRadius.circular(10),
                          decoration: InputDecoration(
                            fillColor: AppColors.isDarkMode()
                                ? AppColors.black
                                : AppColors.whitePrimary,
                            focusColor: AppColors.isDarkMode()
                                ? AppColors.black
                                : AppColors.whitePrimary,
                            contentPadding:
                                EdgeInsets.symmetric(horizontal: 16.w),
                            border: OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10)),
                              borderSide: BorderSide(
                                  color: AppColors.isDarkMode()
                                      ? AppColors.darkPrimary
                                      : AppColors.black.withValues(alpha: 0.2),
                                  width: 1),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10)),
                              borderSide: BorderSide(
                                  color: AppColors.redPrimary, width: 1),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10)),
                              borderSide: BorderSide(
                                  color: AppColors.redPrimary, width: 2),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10)),
                              borderSide: BorderSide(
                                  color: AppColors.isDarkMode()
                                      ? AppColors.darkPrimary
                                      : AppColors.black.withValues(alpha: 0.2),
                                  width: 1),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10)),
                              borderSide: BorderSide(
                                  color: AppColors.isDarkMode()
                                      ? AppColors.whitePrimary
                                      : AppColors.darkPrimary,
                                  width: 1),
                            ),
                          ),
                          isExpanded: true,
                          icon: svgAssetImage(Images.iconDropDown,
                              color: AppColors.isDarkMode()
                                  ? AppColors.whitePrimary
                                  : AppColors.black),
                          initialValue: controller.selectedReason,
                          items: controller.cancelRideReasonsList
                              .map<DropdownMenuItem<String>>((itemValue) {
                            return DropdownMenuItem<String>(
                              value: itemValue,
                              child: itemValue.tr.toText(
                                fontWeight: w400,
                                fontSize: 16,
                                color: AppColors.isDarkMode()
                                    ? (itemValue == Constants.selectReason
                                        ? AppColors.whitePrimary
                                            .withValues(alpha: 0.5)
                                        : AppColors.whitePrimary)
                                    : (itemValue == Constants.selectReason
                                        ? AppColors.black.withValues(alpha: 0.5)
                                        : AppColors.black),
                              ),
                            );
                          }).toList(),
                          onChanged: (reason) {
                            if (reason != null &&
                                reason != controller.selectedReason) {
                              Future.microtask(() {
                                controller.otherReasonFormKey.currentState
                                    ?.reset();
                                controller.setSelectedReason(reason);
                              });
                            }
                          },
                          validator: (value) {
                            return Validation.cancelReasonDropDownValidation(
                                value);
                          },
                        ),
                      ),
                    ),
                    20.height,
                    Constants.descriptionText.tr
                        .toText(
                          color: AppColors.isDarkMode()
                              ? AppColors.whitePrimary
                              : AppColors.darkPrimary,
                          fontSize: 18,
                          fontWeight: w400,
                        )
                        .centerLeft,
                    20.height,
                    CustomTextField(
                        controller: controller.otherReasonController,
                        textInputAction: TextInputAction.done,
                        textInputType: TextInputType.text,
                        fillColor: AppColors.isDarkMode()
                            ? AppColors.black
                            : AppColors.whitePrimary,
                        hintText:
                            controller.selectedReason == Constants.otherText
                                ? "${Constants.descriptionsText.tr} *"
                                : Constants.descriptionsText.tr,
                        maxLine: 5,
                        validator: (value) {
                          if (controller.selectedReason ==
                              Constants.otherText) {
                            return Validation.descriptionValidation(value);
                          } else {
                            return null;
                          }
                        }),
                    24.height,
                    PrimaryButton(
                        buttonName: Constants.submitText.tr.toUpperCase(),
                        onPressed: () async {
                          if (controller.otherReasonFormKey.currentState!
                              .validate()) {
                            await controller.cancelRide();
                          }
                        }),
                  ],
                ).paddingSymmetric(horizontal: 16.w, vertical: 24.h),
              ),
            ],
          ).paddingOnly(bottom: MediaQuery.of(context).viewInsets.bottom),
        );
      });
    },
  );
}

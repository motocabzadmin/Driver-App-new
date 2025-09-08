import 'package:driver/controllers/rating_controller.dart';
import 'package:driver/main.dart';
import 'package:driver/models/review_customer_model.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/views/widgets/add_rating_widget.dart';
import 'package:driver/views/widgets/cross_button.dart';
import 'package:driver/views/widgets/custom_text_field.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

showRateYourPassengerBottomSheet(ReviewCustomerModel reviewCustomerModel) {
  showModalBottomSheet(
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(33),
        topRight: Radius.circular(33),
      ),
    ),
    isScrollControlled: true,
    backgroundColor:
        AppColors.isDarkMode() ? AppColors.darkPrimary : AppColors.whitePrimary,
    context: navigatorKey.currentContext!,
    useSafeArea: true,
    builder: (BuildContext context) {
      return GetBuilder<RatingController>(
        init: RatingController(),
        builder: (controller) {
          controller.setReviewModel(reviewCustomerModel);
          return Wrap(
            alignment: WrapAlignment.center,
            children: [
              Column(
                children: [
                  CrossButton().paddingOnly(top: 24.h),
                  (controller.passengerRating == 1
                          ? Constants.awfulText.tr
                          : controller.passengerRating == 2
                              ? Constants.badText.tr
                              : controller.passengerRating == 3
                                  ? Constants.fineText.tr
                                  : controller.passengerRating == 4
                                      ? Constants.goodText.tr
                                      : controller.passengerRating == 5
                                          ? Constants.excellentText.tr
                                          : Constants.rateYourPassenger.tr)
                      .toText(
                        fontSize: 22,
                        fontWeight: w400,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.visible,
                        color: AppColors.isDarkMode()
                            ? AppColors.whitePrimary
                            : AppColors.darkPrimary,
                      )
                      .paddingOnly(top: 5.h, bottom: 10.h),
                  AddRatingWidget(
                    initialRating: controller.passengerRating,
                    onRatingUpdate: (value) =>
                        controller.setPassengerRating(value),
                  ).paddingOnly(bottom: 40.h),
                  CustomTextField(
                    hintText: Constants.reviewOptional.tr,
                    maxLine: 5,
                    textInputAction: TextInputAction.done,
                    controller: controller.commentController,
                  ).paddingOnly(
                      bottom: controller.passengerRating == 0 ? 100.h : 40.h),
                  controller.passengerRating == 0
                      ? SizedBox()
                      : PrimaryButton(
                          buttonColor: AppColors.greenPrimary,
                          buttonName: Constants.submitText.tr.toUpperCase(),
                          onPressed: () => controller.onRatingComplete(),
                        ).paddingOnly(bottom: 48.h),
                ],
              )
            ],
          ).paddingSymmetric(horizontal: 16.w);
        },
      ).paddingOnly(bottom: MediaQuery.of(context).viewInsets.bottom);
    },
  );
}

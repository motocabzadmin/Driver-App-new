import 'package:driver/controllers/payment_setting_controller.dart';
import 'package:driver/helper/validation.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/views/widgets/bottom_button.dart';
import 'package:driver/views/widgets/custom_text_field.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BankDetails extends StatelessWidget {
  const BankDetails({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PaymentSettingController>();
    return Form(
      key: controller.bankDetailFormKey,
      child: SingleChildScrollView(
        child: Column(
          children: [
            CustomTextField(
              hintText: Constants.bankName.tr,
              textInputAction: TextInputAction.next,
              controller: controller.bankNameController,
              validator: (value) {
                return Validation.bankNameValidation(value);
              },
            ),
            8.height,
            CustomTextField(
              hintText: Constants.branchName.tr,
              textInputAction: TextInputAction.next,
              controller: controller.branchNameController,
              validator: (value) {
                return Validation.branchNameValidation(value);
              },
            ),
            8.height,
            CustomTextField(
              hintText: Constants.holderName.tr,
              textInputAction: TextInputAction.next,
              controller: controller.holderNameController,
              validator: (value) {
                return Validation.holderNameValidation(value);
              },
            ),
            8.height,
            CustomTextField(
              hintText: Constants.accountNumber.tr,
              textInputAction: TextInputAction.next,
              controller: controller.accountNumberController,
              validator: (value) {
                return Validation.accountNumberValidation(value);
              },
            ),
            8.height,
            CustomTextField(
                hintText: Constants.otherInformation.tr,
                hintColor: (AppColors.isDarkMode()
                        ? AppColors.whitePrimary
                        : AppColors.darkPrimary)
                    .withValues(alpha: 0.5),
                textInputAction: TextInputAction.done,
                controller: controller.otherInformationController),
            BottomButton(
                title: Constants.updateText,
                borderColor: AppColors.greenPrimary,
                buttonColor: AppColors.greenPrimary,
                onTap: () {
                  if (controller.bankDetailFormKey.currentState!.validate()) {
                    controller.updateBankDetail();
                  }
                })
          ],
        ).paddingSymmetric(horizontal: 16.w, vertical: 24.h),
      ),
    );
  }
}

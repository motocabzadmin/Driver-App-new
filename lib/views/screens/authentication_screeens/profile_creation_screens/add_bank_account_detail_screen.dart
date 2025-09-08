import 'package:driver/controllers/authentication_controller.dart';
import 'package:driver/helper/validation.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/dimension.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/views/widgets/bottom_button.dart';
import 'package:driver/views/screens/authentication_screeens/profile_creation_screens/components/profile_status.dart';
import 'package:driver/views/widgets/custom_text_field.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/green_top_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class AddBankAccountDetailScreen extends StatefulWidget {
  const AddBankAccountDetailScreen({super.key});

  @override
  State<AddBankAccountDetailScreen> createState() =>
      _AddBankAccountDetailScreenState();
}

class _AddBankAccountDetailScreenState
    extends State<AddBankAccountDetailScreen> {
  @override
  void dispose() {
    // Get.delete<AuthenticationController>(force: true);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthenticationController>();
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppColors.transparentStatusBar(),
      child: GetBuilder<AuthenticationController>(
        builder: (_) {
          return SafeArea(
            top: false,
            child: Form(
              key: controller.bankDetailFormKey,
              child: Stack(
                children: [
                  Positioned(
                    top: 0,
                    child: Container(
                      height: screenHeight * 0.35,
                      width: screenWidth,
                      decoration: BoxDecoration(color: AppColors.greenPrimary),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    child: Container(
                      height: screenHeight * 0.6,
                      width: screenWidth,
                      decoration: BoxDecoration(
                          color: AppColors.isDarkMode()
                              ? AppColors.black
                              : AppColors.whitePrimary),
                    ),
                  ),
                  Scaffold(
                    backgroundColor: AppColors.isDarkMode()
                        ? AppColors.black
                        : AppColors.whitePrimary,
                    body: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GreenTopBar(isBack: true, topBarWidgetsinColumn: [
                            Constants.addBankDetails.tr.toText(
                              fontSize: 24,
                              fontWeight: w700,
                              color: AppColors.whitePrimary,
                            ),
                            8.height,
                            Constants.pleaseEnterYourBankValidInformation.tr
                                .toText(
                              fontSize: 18,
                              fontWeight: w400,
                              color: AppColors.whitePrimary,
                            ),
                          ]),
                          ProfileStatus(step: 4),
                          32.height,
                          Column(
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
                                  return Validation.accountNumberValidation(
                                      value);
                                },
                              ),
                              8.height,
                              CustomTextField(
                                  hintText: Constants.otherInformation.tr,
                                  textInputAction: TextInputAction.done,
                                  controller:
                                      controller.otherInformationController),
                            ],
                          ).paddingSymmetric(horizontal: 16.w, vertical: 24.h),
                        ],
                      ),
                    ),
                    bottomNavigationBar: BottomButton(
                        title: Constants.submitText,
                        isBackgroundBlack: true,
                        borderColor: AppColors.greenPrimary,
                        buttonColor: AppColors.greenPrimary,
                        onTap: () {
                          if (controller.bankDetailFormKey.currentState!
                              .validate()) {
                            controller.updateBankDetail();
                          }
                        }),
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

import 'package:driver/controllers/payment_setting_controller.dart';
import 'package:driver/helper/text_inputformaterr_extension.dart';
import 'package:driver/helper/validation.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/dimension.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/widgets/custom_appbars.dart';
import 'package:driver/views/widgets/custom_text_field.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class AddCardScreen extends StatelessWidget {
  const AddCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PaymentSettingController>();
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppColors.transparentStatusBar(),
      child: GetBuilder<PaymentSettingController>(
        builder: (_) {
          return SafeArea(
            top: false,
            child: PopScope(
              canPop: true,
              onPopInvokedWithResult: (didPop, result) {
                debugPrint("On Did Pop====================> $didPop");
                debugPrint("On Did Pop Result====================> $result");
                controller.clearAddCardField();
              },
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
                              ? AppColors.darkPrimary
                              : AppColors.whitePrimary),
                    ),
                  ),
                  Scaffold(
                    backgroundColor: AppColors.transparent,
                    appBar: DrawerAppBar(
                      title: Constants.addcardDetails,
                      isBack: true,
                      isProfileShown: false,
                    ),
                    body: Container(
                      height: screenHeight,
                      padding: EdgeInsets.symmetric(
                          horizontal: 16.w, vertical: 20.h),
                      decoration: BoxDecoration(
                        color: AppColors.isDarkMode()
                            ? AppColors.darkPrimary
                            : AppColors.whitePrimary,
                        borderRadius:
                            BorderRadius.vertical(top: Radius.circular(30.h)),
                      ),
                      child: Form(
                        key: controller.addCardFormKey,
                        child: SingleChildScrollView(
                          child: Column(
                            children: <Widget>[
                              svgAssetImage(
                                AppColors.isDarkMode()
                                    ? Images.iconBigCard
                                    : Images.iconBigCardLight,
                              ),
                              20.height,
                              CustomTextField(
                                controller: controller.cardNumberController,
                                hintText: "${Constants.cardNumber.tr} *",
                                textInputAction: TextInputAction.next,
                                textInputType: TextInputType.number,
                                inputFormatter: 16,
                                validator: (value) =>
                                    Validation.cardNumberValidation(value),
                              ),
                              20.height,
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: <Widget>[
                                  CustomTextField(
                                    controller: controller.dateController,
                                    width: screenWidth * 0.45,
                                    hintText: "${Constants.mmyy.tr} *",
                                    textInputAction: TextInputAction.next,
                                    textInputType: TextInputType.datetime,
                                    textInputFormatterList: [
                                      FilteringTextInputFormatter.digitsOnly,
                                      DateInputFormatter(),
                                    ],
                                    validator: (value) =>
                                        Validation.expiryDateValidation(value),
                                  ),
                                  CustomTextField(
                                    controller: controller.cvvController,
                                    width: screenWidth * 0.45,
                                    hintText: "${Constants.cvv} *",
                                    textInputAction: TextInputAction.next,
                                    textInputType: TextInputType.number,
                                    inputFormatter: 3,
                                    validator: (value) =>
                                        Validation.cvvValidation(value),
                                  ),
                                ],
                              ),
                              20.height,
                              CustomTextField(
                                controller: controller.nameController,
                                hintText: "${Constants.nameOnCard.tr} *",
                                textInputAction: TextInputAction.done,
                                textInputType: TextInputType.name,
                                validator: (value) =>
                                    Validation.cardNameValidation(value),
                              ),
                              50.height,
                              PrimaryButton(
                                  width: 200.w,
                                  buttonName: Constants.submit,
                                  onPressed: () async {
                                    if (controller.addCardFormKey.currentState!
                                        .validate()) {
                                      await controller.addPaymentMethod();
                                    }
                                  }),
                            ],
                          ),
                        ),
                      ),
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

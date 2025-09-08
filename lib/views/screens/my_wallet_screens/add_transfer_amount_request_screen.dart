import 'package:driver/controllers/wallets_controller.dart';
import 'package:driver/helper/validation.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/currency_string.dart';
import 'package:driver/utils/dimension.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/widgets/custom_appbars.dart';
import 'package:driver/views/widgets/custom_text_field.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/tooltip_extension.dart';
import 'package:driver/views/widgets/phone_textfield.dart';
import 'package:driver/views/widgets/primary_button.dart';
import 'package:driver/views/widgets/show_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class AddTransferAmountRequestScreen extends StatefulWidget {
  const AddTransferAmountRequestScreen({super.key});

  @override
  State<AddTransferAmountRequestScreen> createState() =>
      _AddTransferAmountRequestScreenState();
}

class _AddTransferAmountRequestScreenState
    extends State<AddTransferAmountRequestScreen> {
  @override
  void initState() {
    final walletController = Get.find<WalletsController>();
    Future.delayed(Duration.zero, () {
      walletController.setTopUpControllerValue();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<WalletsController>(
      builder: (controller) {
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: AppColors.transparentStatusBar(),
          child: SafeArea(
            top: false,
            child: Container(
              // height: screenHeight,
              // width: screenWidth,
              decoration: BoxDecoration(
                color: AppColors.black,
                image: DecorationImage(
                  alignment: Alignment.topCenter,
                  image: AssetImage(Images.topUpBackgroundimage),
                  fit: BoxFit.fitWidth,
                ),
              ),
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
                    backgroundColor: AppColors.transparent,
                    appBar: DrawerAppBar(
                      title: Constants.transferRequest,
                      isBack: true,
                      isProfileShown: false,
                    ),
                    body: Container(
                      height: Get.height,
                      width: Get.width,
                      decoration: BoxDecoration(
                        color: AppColors.isDarkMode()
                            ? AppColors.darkPrimary
                            : AppColors.whitePrimary,
                        borderRadius:
                            BorderRadius.vertical(top: Radius.circular(30.h)),
                      ),
                      child: SingleChildScrollView(
                        child: Form(
                          key: controller.formKey,
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Constants.requestInfo.tr.toText(
                                      color: AppColors.isDarkMode()
                                          ? AppColors.whitePrimary
                                          : AppColors.darkPrimary,
                                      fontSize: 24,
                                      fontWeight: FontWeight.w800),
                                  4.width,
                                  svgAssetImage(Images.iconInfo).tooltip(
                                      "${Constants.ifYouRequestAPaymentTransferToAnotherDriverTheAdminWillApplyA.tr} ${currencyString(Constants.transferAmountValue)} ${Constants.feePerTransaction.tr}."),
                                ],
                              ),
                              5.height,
                              Constants.requestInfoDescription.tr.toText(
                                  color: AppColors.greyQuaternary,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                  maxLine: 4),
                              12.height,
                              CustomTextField(
                                controller: controller.driverName,
                                hintText: Constants.hintDriverName.tr,
                                textInputAction: TextInputAction.next,
                                validator: (value) {
                                  return Validation.driverNameValidation(value);
                                },
                              ),
                              10.height,
                              CustomTextField(
                                controller: controller.driverEmail,
                                hintText: Constants.hintDriverEmail.tr,
                                textInputType: TextInputType.emailAddress,
                                textInputAction: TextInputAction.next,
                                validator: (value) {
                                  return Validation.driverEmailValidation(
                                      value);
                                },
                              ),
                              10.height,
                              PhoneTextField(
                                controller: controller.driverPhoneNumber,
                                initialSelection: controller.countryCode,
                                phonenumberCount:
                                    LengthLimitingTextInputFormatter(
                                        controller.getPhoneNumberCount(
                                            controller.countryCode)),
                                countryList: controller.customCountryList,
                                isReadOnly: false,
                                onChanged: (value) {
                                  controller.setCountryCode(
                                      value.dialCode.toString());
                                },
                                validator: (value) {
                                  return Validation.phoneValidation(
                                      value, controller.countryCode);
                                },
                              ),
                              10.height,
                              CustomTextField(
                                controller: controller.driverVehicleName,
                                hintText: Constants.hintDriverVehicleName.tr,
                                textInputAction: TextInputAction.next,
                                validator: (value) {
                                  return Validation.vehicleNameValidation(
                                      value);
                                },
                              ),
                              10.height,
                              CustomTextField(
                                controller: controller.driverVehiclePlateNumber,
                                hintText:
                                    Constants.hintDriverVehiclePlateNumber.tr,
                                textInputAction: TextInputAction.next,
                                textInputType: TextInputType.text,
                                validator: (value) {
                                  return Validation
                                      .vehiclePlateNumberValidation(value);
                                },
                              ),
                              10.height,
                              CustomTextField(
                                controller: controller.amountNumber,
                                hintText: Constants.hintEnterAmount.tr,
                                textInputAction: TextInputAction.done,
                                textInputType:
                                    TextInputType.numberWithOptions(),
                                validator: (value) {
                                  return controller.amountValidation(value);
                                },
                              ),
                              15.height,
                              PrimaryButton(
                                buttonName: Constants.sendRequestBtn,
                                onPressed: () {
                                  if (controller.formKey.currentState!
                                      .validate()) {
                                    if (double.parse(
                                            controller.amountNumber.text) >
                                        double.parse(
                                            Constants.transferAmountValue)) {
                                      controller.transferAmountRequest();
                                    } else {
                                      showToast(
                                          "${Constants.pleaseEnterAmountGreaterThan.tr} ${currencyString(Constants.transferAmountValue)}");
                                    }
                                  }
                                },
                              ),
                              15.height,
                            ],
                          ).paddingSymmetric(horizontal: 16.w, vertical: 10.h),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

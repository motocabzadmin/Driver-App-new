import 'package:driver/controllers/my_profile_controller.dart';
import 'package:driver/helper/image_picker.dart';
import 'package:driver/helper/router_helper.dart';
import 'package:driver/helper/validation.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/dimension.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/screens/my_profile_screens/components/rating_bottom_sheet.dart';
import 'package:driver/views/screens/side_menu/side_menu.dart';
import 'package:driver/views/widgets/custom_appbars.dart';
import 'package:driver/views/widgets/custom_text_field.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:driver/views/widgets/phone_textfield.dart';
import 'package:driver/views/widgets/primary_button.dart';
import 'package:driver/views/widgets/rating_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class MyProfileScreen extends StatefulWidget {
  const MyProfileScreen({super.key});

  @override
  State<MyProfileScreen> createState() => _MyProfileScreenState();
}

class _MyProfileScreenState extends State<MyProfileScreen> {
  bool isBack = Get.arguments as bool;
  DateTime? _lastPressedAt;
  // Tracks the last time the back button was pressed
  final _exitWarningDuration = const Duration(seconds: 2);
  // Time window for double back press
  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppColors.transparentStatusBar(),
      child: GetBuilder<MyProfileController>(
        init: MyProfileController(),
        builder: (controller) {
          return SafeArea(
            top: false,
            child: PopScope(
              canPop: isBack,
              onPopInvokedWithResult: (didPop, result) {
                debugPrint("On Did Pop====================> $didPop");
                debugPrint("On Did Pop Result====================> $result");
                if (!isBack) {
                  debugPrint(
                      "Is Back====================> ${DateTime.now().difference(_lastPressedAt ?? DateTime.now()) < _exitWarningDuration}");
                  final now = DateTime.now();
                  // Check if the last pressed time is within the exit window
                  if (_lastPressedAt == null ||
                      now.difference(_lastPressedAt!) > _exitWarningDuration) {
                    // _lastPressedAt = now;
                    // showExitToast(Constants.doublePressBackToExit.tr);
                    if (Get.currentRoute != RouterHelper.homeScreen) {
                      Get.offAllNamed(RouterHelper.homeScreen);
                    }
                  }
                  // else {
                  //   SystemNavigator.pop();
                  // }
                }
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
                    key: controller.myprofileScaffoldKey,
                    backgroundColor: AppColors.transparent,
                    drawer: const SideMenu(),
                    drawerScrimColor: (AppColors.isDarkMode()
                            ? AppColors.whitePrimary
                            : AppColors.darkPrimary)
                        .withValues(alpha: 0.08),
                    appBar: DrawerAppBar(
                      title: Constants.myProfile,
                      onDrawerTap: () => controller.onSideMenuTap(),
                      isBack: isBack,
                      isProfileShown: false,
                    ),
                    body: Container(
                      height: screenHeight,
                      decoration: BoxDecoration(
                        color: AppColors.isDarkMode()
                            ? AppColors.darkPrimary
                            : AppColors.whitePrimary,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(33),
                          topRight: Radius.circular(33),
                        ),
                      ),
                      child: SingleChildScrollView(
                        child: Form(
                          key: controller.updateProfileFormKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              20.height,
                              Stack(
                                alignment: Alignment.bottomRight,
                                children: [
                                  controller.driverUserModel.profilePic == null
                                      ? svgAssetImage(
                                          AppColors.isDarkMode()
                                              ? Images.iconBlankProfile
                                              : Images.iconBlankProfileLight,
                                          height: 155.h,
                                          width: 155.h,
                                        )
                                      : ClipOval(
                                          child: Image.network(
                                            controller
                                                .driverUserModel.profilePic!,
                                            height: 155.h,
                                            width: 155.h,
                                            fit: BoxFit.cover,
                                            loadingBuilder:
                                                (BuildContext context,
                                                    Widget child,
                                                    ImageChunkEvent?
                                                        loadingProgress) {
                                              if (loadingProgress == null) {
                                                return child;
                                              } else {
                                                return Container(
                                                  height: 155.h,
                                                  width: 155.h,
                                                  alignment: Alignment.center,
                                                  child:
                                                      CircularProgressIndicator(
                                                    value: loadingProgress
                                                                .expectedTotalBytes !=
                                                            null
                                                        ? loadingProgress
                                                                .cumulativeBytesLoaded /
                                                            loadingProgress
                                                                .expectedTotalBytes!
                                                        : null,
                                                  ),
                                                );
                                              }
                                            },
                                          ),
                                        ),
                                  svgAssetImage(
                                    Images.iconPencilwhite,
                                  ).onPress(() => PickImage.showPicker(
                                      (image) =>
                                          controller.setProfileImage(image))),
                                ],
                              ),
                              8.height,
                              (controller.driverUserModel.fullName ?? '')
                                  .toText(
                                color: AppColors.isDarkMode()
                                    ? AppColors.whitePrimary
                                    : AppColors.darkPrimary,
                                fontSize: 16,
                                fontWeight: w700,
                              ),
                              5.height,
                              // Rating
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.center,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  RatingWidget(
                                    rating:
                                        controller.driverUserModel.reviewsSum ??
                                            0.0,
                                  ),
                                  5.width,
                                  "${controller.driverUserModel.reviewsSum ?? 0.0} (${controller.driverUserModel.reviewsCount ?? 0})"
                                      .toText(
                                    fontSize: 14,
                                    fontWeight: w400,
                                    color: (AppColors.isDarkMode()
                                            ? AppColors.whitePrimary
                                            : AppColors.darkPrimary)
                                        .withValues(alpha: 0.5),
                                  ),
                                ],
                              ).onPress(() => controller
                                  .getDriverRating()
                                  .then((_) => ratingBottomsheet())),
                              44.height,

                              // First Name
                              CustomTextField(
                                hintText: "${Constants.firstName.tr} *",
                                controller: controller.firstNameController,
                                textInputAction: TextInputAction.next,
                                textInputType: TextInputType.name,
                                validator: (value) {
                                  Future.delayed(Duration.zero,
                                      () => controller.checkIsNameUpdated());
                                  return Validation.firstNameValidation(value);
                                },
                              ),
                              16.height,
                              // Last Name
                              CustomTextField(
                                hintText: "${Constants.lastName.tr} *",
                                controller: controller.lastNameController,
                                textInputAction: TextInputAction.next,
                                textInputType: TextInputType.name,
                                validator: (value) {
                                  Future.delayed(Duration.zero,
                                      () => controller.checkIsNameUpdated());
                                  return Validation.lastNameValidation(value);
                                },
                              ),
                              16.height,
                              // Phone Number
                              PhoneTextField(
                                controller: controller.phoneNumberController,
                                initialSelection:
                                    controller.driverUserModel.countryCode ??
                                        "+1",
                                phonenumberCount:
                                    LengthLimitingTextInputFormatter(controller
                                        .getPhoneNumberCount(controller
                                                .driverUserModel.countryCode ??
                                            "+1")),
                                countryList: controller.customCountryList,
                                isReadOnly: true,
                                suffixIcon: svgAssetImage(Images.iconLock,
                                        color: AppColors.isDarkMode()
                                            ? AppColors.darkQuinary
                                            : AppColors.greyQuaternary)
                                    .paddingSymmetric(
                                        vertical: 13.h, horizontal: 13.w),
                              ),
                              16.height,
                              // Email
                              CustomTextField(
                                hintText: "${Constants.emailAddress.tr} *",
                                controller: controller.emailController,
                                textInputAction: TextInputAction.done,
                                textInputType: TextInputType.emailAddress,
                                isReadOnly: true,
                              ),
                            ],
                          ).paddingSymmetric(horizontal: 16.w),
                        ),
                      ),
                    ),
                    bottomNavigationBar: Container(
                      color: AppColors.isDarkMode()
                          ? AppColors.darkPrimary
                          : AppColors.whitePrimary,
                      child: PrimaryButton(
                          buttonName: Constants.updateText.tr.toUpperCase(),
                          buttonColor: controller.isNameUpdated
                              ? null
                              : (AppColors.isDarkMode()
                                  ? AppColors.darkSecondary
                                  : AppColors.black.withValues(alpha: 0.3)),
                          borderColor: controller.isNameUpdated
                              ? null
                              : (AppColors.isDarkMode()
                                  ? AppColors.darkSecondary
                                  : AppColors.black.withValues(alpha: 0.3)),
                          onPressed: () async {
                            // Upedat Button
                            if (controller.isNameUpdated) {
                              if (controller.updateProfileFormKey.currentState!
                                  .validate()) {
                                await controller.updateDriver();
                                debugPrint(
                                    "Create Profile Form Validate====================================");
                              }
                            }
                          }).paddingSymmetric(horizontal: 16.w, vertical: 24.h),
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

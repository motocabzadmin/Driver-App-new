import 'package:driver/constant/constant.dart';
import 'package:driver/controllers/contact_us_controller.dart';
import 'package:driver/helper/router_helper.dart';
import 'package:driver/helper/validation.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/dimension.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/screens/side_menu/side_menu.dart';
import 'package:driver/views/widgets/custom_appbars.dart';
import 'package:driver/views/widgets/custom_text_field.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:driver/views/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class ContactUsScreen extends StatefulWidget {
  const ContactUsScreen({super.key});

  @override
  State<ContactUsScreen> createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsScreen> {
  DateTime? _lastPressedAt;
  // Tracks the last time the back button was pressed
  final _exitWarningDuration = const Duration(seconds: 2);
  // Time window for double back press
  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppColors.transparentStatusBar(),
      child: GetBuilder<ContactUsController>(
          init: ContactUsController(),
          builder: (controller) {
            return SafeArea(
              top: false,
              child: PopScope(
                canPop: false,
                onPopInvokedWithResult: (didPop, result) {
                  debugPrint("On Did Pop====================> $didPop");
                  debugPrint("On Did Pop Result====================> $result");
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
                },
                child: Stack(
                  children: [
                    Positioned(
                      top: 0,
                      child: Container(
                        height: screenHeight * 0.35,
                        width: screenWidth,
                        decoration:
                            BoxDecoration(color: AppColors.greenPrimary),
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
                      key: controller.contactUsScaffoldKey,
                      resizeToAvoidBottomInset: true,
                      drawer: const SideMenu(),
                      backgroundColor: AppColors.transparent,
                      appBar: DrawerAppBar(
                        title: Constants.contactUs,
                        isProfileShown: true,
                        onDrawerTap: () => controller.onSideMenuTap(),
                      ),
                      body: Container(
                          height: Get.height,
                          width: Get.width,
                          decoration: BoxDecoration(
                              color: AppColors.isDarkMode()
                                  ? AppColors.darkPrimary
                                  : AppColors.whitePrimary,
                              borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(33.w),
                                  topRight: Radius.circular(33.w))),
                          child: DefaultTabController(
                            length: 2,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                20.height,
                                Constants.contactUs.tr
                                    .toText(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.isDarkMode()
                                          ? AppColors.whitePrimary
                                          : AppColors.black,
                                    )
                                    .paddingSymmetric(horizontal: 16.w),
                                Constants.letUsKnowYourIssue.tr
                                    .toText(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                      color: (AppColors.isDarkMode()
                                              ? AppColors.whitePrimary
                                              : AppColors.black)
                                          .withValues(alpha: 0.5),
                                    )
                                    .paddingSymmetric(horizontal: 16.w),
                                20.height,
                                TabBar(
                                  indicatorColor: AppColors.greenPrimary
                                      .withValues(alpha: 0.9),
                                  indicatorSize: TabBarIndicatorSize.tab,
                                  indicatorWeight: 3,
                                  unselectedLabelStyle: TextStyle(
                                    color: AppColors.darkQuinary,
                                    fontSize: 16.fsp(),
                                    fontWeight: FontWeight.w400,
                                    fontStyle: FontStyle.normal,
                                  ),
                                  labelStyle: TextStyle(
                                      fontSize: 16.fsp(),
                                      fontWeight: FontWeight.w700,
                                      fontStyle: FontStyle.normal,
                                      color: AppColors.whitePrimary),
                                  tabs: [
                                    Tab(
                                      child: Constants.callUs.tr.toText(
                                        fontSize: 16.fsp(),
                                      ),
                                    ),
                                    Tab(
                                      child: Constants.emailUs.tr.toText(
                                        fontSize: 16.fsp(),
                                      ),
                                    ),
                                  ],
                                ),
                                Expanded(
                                  child: TabBarView(
                                    children: [
                                      Column(
                                        children: [
                                          Container(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 16.w,
                                              vertical: 18.h,
                                            ),
                                            decoration: BoxDecoration(
                                                color: AppColors.isDarkMode()
                                                    ? AppColors.darkSecondary
                                                    : AppColors.greyPrimary,
                                                borderRadius:
                                                    BorderRadius.circular(8.h)),
                                            child: Row(
                                              children: [
                                                Container(
                                                  height: 42.h,
                                                  width: 42.h,
                                                  decoration: BoxDecoration(
                                                      color: AppColors
                                                          .greenPrimary,
                                                      shape: BoxShape.circle),
                                                  child: SvgPicture.asset(
                                                    Images.iconPhone,
                                                    height: 20.h,
                                                    width: 20.h,
                                                  ).center,
                                                ),
                                                20.width,
                                                controller.phone.toText(
                                                  fontWeight: FontWeight.w400,
                                                  color: AppColors.isDarkMode()
                                                      ? AppColors.whitePrimary
                                                      : AppColors.black,
                                                  fontSize: 14,
                                                )
                                              ],
                                            ),
                                          ).onPress(() =>
                                              Constant.makePhoneCall(
                                                  controller.phone)),
                                        ],
                                      ).paddingSymmetric(
                                          horizontal: 16.w, vertical: 10.h),
                                      SingleChildScrollView(
                                        child: Form(
                                          key: controller.formKey,
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Constants.writeUs.tr.toText(
                                                fontSize: 22,
                                                fontWeight: FontWeight.w700,
                                                color: AppColors.isDarkMode()
                                                    ? AppColors.whitePrimary
                                                    : AppColors.black,
                                              ),
                                              Constants.describeYourIssue.tr
                                                  .toText(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w400,
                                                color: (AppColors.isDarkMode()
                                                        ? AppColors.whitePrimary
                                                        : AppColors.black)
                                                    .withValues(alpha: 0.5),
                                              ),
                                              20.height,
                                              CustomTextField(
                                                hintText:
                                                    "${Constants.emailAddress.tr} *",
                                                controller:
                                                    controller.emailController,
                                                textInputType:
                                                    TextInputType.emailAddress,
                                                validator: (value) {
                                                  return Validation
                                                      .emailValidation(value);
                                                },
                                              ),
                                              16.height,
                                              CustomTextField(
                                                hintText: Constants
                                                    .enterSubjectHere.tr,
                                                controller: controller
                                                    .subjectController,
                                                validator: (value) {
                                                  return Validation
                                                      .subjectValidation(value);
                                                },
                                              ),
                                              16.height,
                                              CustomTextField(
                                                hintText:
                                                    "${Constants.descriptionText.tr} *",
                                                controller: controller
                                                    .feedbackController,
                                                maxLine: 7,
                                                inputFormatter: 100000,
                                                validator: (value) {
                                                  return Validation
                                                      .descriptionValidation(
                                                          value);
                                                },
                                              ),
                                              100.height,
                                              PrimaryButton(
                                                buttonName: Constants.submit.tr,
                                                radius: 40.h,
                                                onPressed: () async {
                                                  if (controller
                                                      .formKey.currentState!
                                                      .validate()) {
                                                    debugPrint('all valid');
                                                    await controller
                                                        .contactUsApi();
                                                    controller.emailController
                                                        .clear();
                                                    controller.subjectController
                                                        .clear();
                                                    controller
                                                        .feedbackController
                                                        .clear();
                                                    await Future.delayed(
                                                        const Duration(
                                                            milliseconds: 10));
                                                    controller
                                                        .formKey.currentState!
                                                        .reset();
                                                  }
                                                },
                                              ),
                                              20.height,
                                            ],
                                          ).paddingSymmetric(
                                              horizontal: 16.w, vertical: 10.h),
                                        ),
                                      )
                                    ],
                                  ),
                                )
                              ],
                            ),
                          )),
                    ),
                  ],
                ),
              ),
            );
          }),
    );
  }
}

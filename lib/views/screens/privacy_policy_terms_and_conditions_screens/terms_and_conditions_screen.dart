import 'package:driver/controllers/pivacy_policy_terms_and_conditions_controller.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/dimension.dart';
import 'package:driver/views/widgets/custom_appbars.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';

class TermsAndConditionsScreen extends StatelessWidget {
  const TermsAndConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppColors.transparentStatusBar(),
      child: GetBuilder<PivacyPolicyTermsAndConditionsController>(
        init: PivacyPolicyTermsAndConditionsController(),
        builder: (controller) {
          return SafeArea(
            top: false,
            child: Scaffold(
              backgroundColor: AppColors.greenPrimary,
              appBar: DrawerAppBar(
                title: Constants.termsAndConditions,
                isProfileShown: false,
                isBack: true,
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
                  child: Html(
                    data: Constants.termsAndConditionsHTML,
                  ).paddingSymmetric(horizontal: 16.w, vertical: 20.h),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

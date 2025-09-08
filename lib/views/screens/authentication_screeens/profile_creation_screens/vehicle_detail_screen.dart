import 'package:driver/controllers/authentication_controller.dart';
import 'package:driver/helper/router_helper.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/dimension.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/views/widgets/bottom_button.dart';
import 'package:driver/views/screens/authentication_screeens/profile_creation_screens/components/profile_status.dart';
import 'package:driver/views/screens/authentication_screeens/profile_creation_screens/components/vehicle_detail_tile.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/green_top_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class VehicleDetailScreen extends StatelessWidget {
  const VehicleDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthenticationController>();
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppColors.transparentStatusBar(),
      child: GetBuilder<AuthenticationController>(
        builder: (_) {
          return SafeArea(
            top: false,
            child: Scaffold(
              backgroundColor: AppColors.isDarkMode()
                  ? AppColors.black
                  : AppColors.whitePrimary,
              body: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GreenTopBar(isBack: true, topBarWidgetsinColumn: [
                      '${Constants.welcomeText.tr}, ${controller.userModel.firstName}'
                          .toText(
                        fontSize: 24,
                        fontWeight: w700,
                        color: AppColors.whitePrimary,
                      ),
                      8.height,
                      SizedBox(
                        width: screenWidth * 0.8,
                        child: Constants
                            .heresWhatYouNeedToSetUpYourDriverAccount.tr
                            .toText(
                          fontSize: 18,
                          fontWeight: w400,
                          overflow: TextOverflow.visible,
                          color: AppColors.whitePrimary,
                        ),
                      ),
                    ]),
                    ProfileStatus(step: 3),
                    30.height,
                    ListView.builder(
                        shrinkWrap: true,
                        padding: EdgeInsets.zero,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: controller.vehicalDetailList.length,
                        itemBuilder: (context, index) {
                          final item = controller.vehicalDetailList[index];
                          return VehicleDetailTile(
                            vehicleDetailModel: item,
                            onTap: () =>
                                controller.onVehicleTileTap(item.screenName),
                          );
                        }).paddingSymmetric(horizontal: 16.w),
                  ],
                ),
              ),
              bottomNavigationBar: BottomButton(
                title: Constants.nextText,
                isBackgroundBlack: true,
                borderColor: controller.vehicalDetailList
                        .every((element) => element.isDone == true)
                    ? AppColors.greenPrimary
                    : null,
                buttonColor: controller.vehicalDetailList
                        .every((element) => element.isDone == true)
                    ? AppColors.greenPrimary
                    : null,
                isShadow: controller.vehicalDetailList
                        .every((element) => element.isDone == true)
                    ? false
                    : true,
                onTap: () {
                  // Next button
                  if (controller.vehicalDetailList
                      .every((element) => element.isDone == true)) {
                    Get.toNamed(RouterHelper.addBankAccountDetailScreen);
                  }
                },
              ),
            ),
          );
        },
      ),
    );
  }
}

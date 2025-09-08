import 'package:driver/controllers/authentication_controller.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/dimension.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/views/screens/authentication_screeens/profile_creation_screens/components/custom_list_tile.dart';
import 'package:driver/views/widgets/custom_appbars.dart';
import 'package:driver/views/widgets/custom_text_field.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class VehicleBrandScreen extends StatelessWidget {
  const VehicleBrandScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthenticationController>();
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppColors.transparentStatusBar(),
      child: GetBuilder<AuthenticationController>(
        builder: (_) {
          return SafeArea(
            top: false,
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
                  appBar: DrawerAppBar(
                    title: Constants.brandText,
                    isBack: true,
                    isProfileShown: false,
                  ),
                  backgroundColor: AppColors.transparent,
                  body: Container(
                    decoration: BoxDecoration(
                      color: AppColors.isDarkMode()
                          ? AppColors.darkPrimary
                          : AppColors.whitePrimary,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(33),
                        topRight: Radius.circular(33),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        20.height,
                        CustomTextField(
                          hintText: Constants.seearchBrand.tr,
                          fillColor: AppColors.isDarkMode()
                              ? AppColors.darkTertiary
                              : AppColors.whitePrimary,
                          controller: controller.searchBrandController,
                          textInputType: TextInputType.name,
                          textInputAction: TextInputAction.done,
                          onChanged: (value) {
                            controller
                                .onSearchingVehicleBrandsList(value ?? "");
                            return value;
                          },
                        ),
                        16.height,
                        controller.vehicleBrandsList.isEmpty
                            ? Column(
                                children: [
                                  Constants.noResultfound.tr
                                      .toText(
                                        fontSize: 18,
                                        fontWeight: w400,
                                        color: (AppColors.isDarkMode()
                                                ? AppColors.whitePrimary
                                                : AppColors.darkPrimary)
                                            .withValues(alpha: 0.5),
                                      )
                                      .center
                                      .paddingOnly(top: 20.h),
                                ],
                              )
                            : ListView.builder(
                                shrinkWrap: true,
                                physics: AlwaysScrollableScrollPhysics(),
                                itemCount: controller.vehicleBrandsList.length,
                                itemBuilder: (context, index) {
                                  final item =
                                      controller.vehicleBrandsList[index];
                                  return CustomListTile(
                                    name: item.name ?? "",
                                    onTap: () =>
                                        controller.onTapVehicleBrand(item),
                                  );
                                },
                              ).expanded,
                      ],
                    ).paddingSymmetric(horizontal: 16.w),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

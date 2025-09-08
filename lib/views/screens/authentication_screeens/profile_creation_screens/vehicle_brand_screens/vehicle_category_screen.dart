import 'package:driver/controllers/authentication_controller.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/views/screens/authentication_screeens/profile_creation_screens/components/custom_list_tile.dart';
import 'package:driver/views/widgets/custom_appbars.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class VehicleCategoryScreen extends StatelessWidget {
  const VehicleCategoryScreen({super.key});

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
              appBar: DrawerAppBar(
                title: Constants.categoryText,
                isBack: true,
                isProfileShown: false,
              ),
              backgroundColor: AppColors.greenPrimary,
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
                    // CustomTextField(
                    //   hintText: Constants.searchCategory.tr,
                    //   fillColor: AppColors.darkTertiary,
                    //   hintColor: AppColors.darkQuaternary,
                    //   controller: controller.searchCategoryController,
                    //   textInputType: TextInputType.name,
                    //   textInputAction: TextInputAction.done,
                    //   onChanged: (value) {
                    //     return value;
                    //   },
                    // ),
                    20.height,
                    ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: controller.vehicalCategoriesList.length,
                      itemBuilder: (context, index) {
                        final item = controller.vehicalCategoriesList[index];
                        return CustomListTile(
                          name: item.title ?? "",
                          onTap: () => controller.onTapVehicalCategories(item),
                        );
                      },
                    ),
                  ],
                ).paddingSymmetric(horizontal: 16.w),
              ),
            ),
          );
        },
      ),
    );
  }
}

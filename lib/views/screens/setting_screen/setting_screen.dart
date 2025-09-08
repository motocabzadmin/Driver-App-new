import 'package:driver/controllers/setting_controller.dart';
import 'package:driver/helper/router_helper.dart';
import 'package:driver/models/custom_models/setting_model.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/screens/setting_screen/components/language_selection_bottomsheet.dart';
import 'package:driver/views/screens/setting_screen/components/setting_tile.dart';
import 'package:driver/views/screens/side_menu/side_menu.dart';
import 'package:driver/views/widgets/custom_appbars.dart';
import 'package:driver/views/widgets/custom_divider.dart';
import 'package:driver/views/widgets/custom_switch.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  DateTime? _lastPressedAt;
  // Tracks the last time the back button was pressed
  final _exitWarningDuration = const Duration(seconds: 2);
  // Time window for double back press
  @override
  Widget build(BuildContext context) {
    return GetBuilder<SettingController>(
      init: SettingController(),
      builder: (controller) {
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: AppColors.transparentStatusBar(),
          child: SafeArea(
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
              child: Scaffold(
                key: controller.settingScaffoldKey,
                backgroundColor: AppColors.greenPrimary,
                drawer: const SideMenu(),
                drawerScrimColor: (AppColors.isDarkMode()
                        ? AppColors.whitePrimary
                        : AppColors.black)
                    .withValues(alpha: 0.08),
                appBar: DrawerAppBar(
                  title: Constants.settings,
                  onDrawerTap: () => controller.onSideMenuTap(),
                ),
                body: Container(
                  decoration: BoxDecoration(
                    color: AppColors.isDarkMode()
                        ? AppColors.black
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
                      ListView.separated(
                          physics: NeverScrollableScrollPhysics(),
                          padding: EdgeInsets.zero,
                          shrinkWrap: true,
                          itemCount: controller.settingList.length,
                          separatorBuilder: (context, index) {
                            return ListDivider();
                          },
                          itemBuilder: (context, index) {
                            SettingModel settingItem =
                                controller.settingList[index];
                            return SettingTile(
                              settingItem: settingItem,
                              isDarkMode: AppColors.isDarkMode(),
                              endWidget: settingItem.title ==
                                      Constants.languageText
                                  ? svgAssetImage(Images.iconLanguageDropDown,
                                      color: AppColors.isDarkMode()
                                          ? AppColors.whitePrimary
                                          : AppColors.darkPrimary)
                                  : settingItem.title == Constants.lightDarkMode
                                      ? CustomSwitch(
                                          value: AppColors.isDarkMode(),
                                          duration: Duration(milliseconds: 400),
                                          onToggle: (value) =>
                                              controller.setTheme())
                                      : settingItem.title ==
                                              Constants.dynamicSound
                                          ? CustomSwitch(
                                              value: Constants.isVolumeOn,
                                              onToggle: (value) {
                                                controller.onVolumeTap();
                                              })
                                          : null,
                            ).onPress(() {
                              if (settingItem.title ==
                                  Constants.deleteAccount) {
                                controller.deleteAccountCheck();
                              } else if (settingItem.title ==
                                  Constants.paymentSetting) {
                                Get.toNamed(RouterHelper.paymentSettingScreen);
                              } else if (settingItem.title ==
                                  Constants.languageText) {
                                languageSelectionBottomSheet();
                              }
                            });
                          }),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

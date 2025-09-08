import 'package:driver/helper/router_helper.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BlankAppBar extends StatelessWidget implements PreferredSizeWidget {
  const BlankAppBar({super.key, this.isBackgroundTransparent = false});
  final bool isBackgroundTransparent;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: isBackgroundTransparent
          ? AppColors.transparent
          : (AppColors.isDarkMode()
              ? AppColors.darkPrimary
              : AppColors.whitePrimary),
      elevation: 0,
      leading: SizedBox(),
    );
  }

  // This is required by the PreferredSizeWidget interface
  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}

class NameAppBar extends StatelessWidget implements PreferredSizeWidget {
  const NameAppBar({
    super.key,
    required this.name,
    this.backgroundColor,
    this.centerTitle = true,
    this.isBack = true,
  });
  final String name;
  final Color? backgroundColor;
  final bool centerTitle;
  final bool isBack;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor ??
          (AppColors.isDarkMode()
              ? AppColors.darkPrimary
              : AppColors.whitePrimary),
      elevation: 0,
      centerTitle: centerTitle,
      title: name.toText(
        fontSize: 18,
        fontWeight: w400,
        color: backgroundColor != null
            ? AppColors.whitePrimary
            : (AppColors.isDarkMode()
                ? AppColors.whitePrimary
                : AppColors.darkPrimary),
      ),
      automaticallyImplyLeading: isBack,
      leading: isBack
          ? svgAssetImage(
              Images.iconBackArrowLeft,
              color: backgroundColor != null
                  ? AppColors.whitePrimary
                  : (AppColors.isDarkMode()
                      ? AppColors.whitePrimary
                      : AppColors.black),
            )
              .onPress(() => Get.back())
              .paddingSymmetric(horizontal: 20.w, vertical: 16.h)
          : null,
    );
  }

  // This is required by the PreferredSizeWidget interface
  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}

// If is back is false then must pass onDrawerTap
class DrawerAppBar extends StatelessWidget implements PreferredSizeWidget {
  const DrawerAppBar({
    super.key,
    required this.title,
    this.onDrawerTap,
    this.isProfileShown = true,
    this.isBack = false,
  });
  final String title;
  final VoidCallback? onDrawerTap;
  final bool isProfileShown;
  final bool isBack;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.greenPrimary,
      elevation: 0,
      centerTitle: !isBack,
      leading: isBack
          ? svgAssetImage(
              Images.iconBackArrowLeft,
              height: 30.h,
              width: 30.h,
            ).paddingOnly(left: 28.w, right: 10.w).onPress(() => Get.back())
          : svgAssetImage(
              Images.iconDrawerWhite,
              height: 30.h,
              width: 30.h,
            ).paddingOnly(left: 20.w, right: 8.w).onPress(onDrawerTap ?? () {}),
      title: title.tr.toText(
        fontSize: 18,
        color: AppColors.whitePrimary,
        fontWeight: w400,
      ),
      actions: isProfileShown
          ? <Widget>[
              Stack(
                alignment: Alignment.topRight,
                children: [
                  Constants.driverPic == ''
                      ? svgAssetImage(
                          AppColors.isDarkMode()
                              ? Images.iconBlankProfile
                              : Images.iconBlankProfileLight,
                          height: 48.h,
                          width: 48.h,
                        )
                      : ClipOval(
                          child: Image.network(
                            Constants.driverPic,
                            height: 40.h,
                            width: 40.h,
                            fit: BoxFit.cover,
                            loadingBuilder: (BuildContext context, Widget child,
                                ImageChunkEvent? loadingProgress) {
                              if (loadingProgress == null) return child;
                              return Container(
                                height: 48.h,
                                width: 48.h,
                                alignment: Alignment.center,
                                child: CircularProgressIndicator(
                                  value: loadingProgress.expectedTotalBytes !=
                                          null
                                      ? loadingProgress.cumulativeBytesLoaded /
                                          loadingProgress.expectedTotalBytes!
                                      : null,
                                ),
                              );
                            },
                          ),
                        ),
                  Container(
                    height: 10.h,
                    width: 10.h,
                    decoration: BoxDecoration(
                      color: AppColors.yellowSecondary,
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              )
                  .onPress(() => Get.toNamed(RouterHelper.myProfileScreen,
                      arguments: true))
                  .center
                  .paddingOnly(
                    right: 20.w,
                    left: 10.w,
                  ),
            ]
          : [],
    ).paddingOnly(top: 10.h);
  }

  // This is required by the PreferredSizeWidget interface
  @override
  Size get preferredSize => Size.fromHeight(90.h);
}

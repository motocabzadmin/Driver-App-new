import 'package:driver/controllers/authentication_controller.dart';
import 'package:driver/controllers/global_setting_conroller.dart';
import 'package:driver/controllers/splash_controller.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(AuthenticationController(), permanent: true);
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppColors.splashStatusBar(),
      child: SafeArea(
        top: false,
        child: GetBuilder<GlobalSettingController>(
          init: GlobalSettingController(),
          builder: (controller) {
            return GetBuilder<AuthenticationController>(
              init: AuthenticationController(),
              builder: (_) {
                return GetBuilder<SplashController>(
                  init: SplashController(),
                  builder: (controller) {
                    return Stack(
                      children: [
                        GoogleMap(
                          style: Constants.mapStyle,
                          mapType: MapType.normal,
                          zoomControlsEnabled: false,
                          rotateGesturesEnabled: false,
                          scrollGesturesEnabled: true,
                          zoomGesturesEnabled: true,
                          onMapCreated: (controller) {},
                          initialCameraPosition: CameraPosition(
                            target: LatLng(1.6508, 17.6791),
                            zoom: 4,
                          ),
                          myLocationEnabled: true,
                          myLocationButtonEnabled: false,
                          minMaxZoomPreference: const MinMaxZoomPreference(
                            0,
                            20,
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: AppColors.black,
                            image: DecorationImage(
                              image: AssetImage(Images.splashMapImage),
                              fit: BoxFit.cover,
                            ),
                          ),
                          child: Scaffold(
                            backgroundColor: AppColors.transparent,
                            body: svgAssetImage(Images.iconSplash).center,
                            bottomNavigationBar: svgAssetImage(
                              Images.iconSplashBottom,
                            ).paddingOnly(bottom: 20.h),
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}

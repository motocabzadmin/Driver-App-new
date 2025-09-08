import 'dart:async';
import 'dart:io';
import 'dart:ui';

import 'package:driver/controllers/home_controller.dart';
import 'package:driver/helper/check_permissions.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/currency_string.dart';
import 'package:driver/utils/dimension.dart';
import 'package:driver/utils/fire_store_utils.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/screens/home_screen/components/order_list_widget.dart';
import 'package:driver/views/screens/home_screen/components/order_type_filter_bottom_sheet.dart';
import 'package:driver/views/screens/home_screen/components/ride_request_top_bar.dart';
import 'package:driver/views/screens/side_menu/side_menu.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:driver/views/widgets/map_shimmer.dart';
import 'package:driver/views/widgets/open_setting_popup.dart';
import 'package:driver/views/widgets/show_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:lottie/lottie.dart';
import 'package:permission_handler/permission_handler.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with WidgetsBindingObserver {
  Timer? _timer;
  HomeController? homeController;
  DateTime? _lastPressedAt; // Tracks the last time the back button was pressed
  final _exitWarningDuration =
      const Duration(seconds: 2); // Time window for double back press

  @override
  void initState() {
    _startTimer();
    WidgetsBinding.instance.addObserver(this);
    // FireStoreUtils.closeOrderStream();
    super.initState();
  }

  bool showDialog = false;
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      // checkLocationPermission();
    } else if (state == AppLifecycleState.hidden ||
        state == AppLifecycleState.paused ||
        state == AppLifecycleState.detached ||
        state == AppLifecycleState.hidden) {
      showDialog = false;
    }
  }

  checkLocationPermission() async {
    if (homeController != null) {
      bool isLocationPermissioned =
          await CheckPermissions.reqLocationPermission();
      if (isLocationPermissioned == false && showDialog == false) {
        showDialog = true;
        openSettingPopup(
            description: Constants
                .allowYourCurrentLocationPermissionToAcceessTheFeaturesOnMap,
            onTap: () {
              homeController!.setIsOfflineForPermission();
              Get.back();
              openAppSettings();
            });
      } else {
        // Get.back();
      }
    }
  }

  void _startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (mounted) {
        // setState(() {});
        if (homeController != null) {
          homeController!.removeOrderListValues();
        }
      }
    });
  }

  @override
  void dispose() {
    _timer!.cancel();
    FireStoreUtils.closeOrderStream();
    // final homeController = HomeController();
    // homeController.stopStreaming();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: AppColors.transparentStatusBar(),
        child: GetBuilder<HomeController>(
          init: HomeController(),
          builder: (controller) {
            Get.put(HomeController());
            homeController = controller;
            return PopScope(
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
                  _lastPressedAt = now;
                  showExitToast(Constants.doublePressBackToExit.tr);
                } else {
                  SystemNavigator.pop();
                }
              },
              child: Scaffold(
                key: controller.homeScaffoldKey,
                backgroundColor: AppColors.black,
                drawer: const SideMenu(),
                drawerScrimColor: (AppColors.isDarkMode()
                        ? AppColors.whitePrimary
                        : AppColors.black)
                    .withValues(alpha: 0.08),
                body: Stack(
                  children: [
                    controller.latitude == null
                        ? const SizedBox()
                        : Stack(
                            children: [
                              Opacity(
                                opacity: 0.5,
                                child: Stack(
                                  children: [
                                    FutureBuilder(
                                        future: Future.delayed(Duration.zero),
                                        builder: (context, snapshot) {
                                          return GoogleMap(
                                            mapType: MapType.normal,
                                            style: Constants.mapStyle,
                                            // liteModeEnabled: true,
                                            zoomControlsEnabled: false,
                                            rotateGesturesEnabled: false,
                                            scrollGesturesEnabled: false,
                                            zoomGesturesEnabled: false,
                                            initialCameraPosition: controller
                                                .currentLocationCameraPosition(),
                                            onMapCreated: (GoogleMapController
                                                mapController) {
                                              if (!controller
                                                  .googleMapController
                                                  .isCompleted) {
                                                controller.googleMapController
                                                    .complete(mapController);
                                              }
                                              controller.initGoogleController(
                                                  mapController);
                                              controller.setPadding();
                                              Future.delayed(
                                                  Duration(
                                                      milliseconds: controller
                                                          .mapLoadinSec),
                                                  () => controller
                                                      .setMapLoaded(true));
                                            },
                                            padding: controller.getPadding(),
                                            myLocationButtonEnabled: false,
                                          );
                                        }),
                                    if (!controller.isMapLoaded) MapShimmer()
                                  ],
                                ),
                              ),
                              controller.driverUserModel.isOnline! &&
                                      controller.ordersList.isEmpty &&
                                      controller.isLoading == false
                                  ? Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        50.height,
                                        Lottie.asset(
                                          Images.iconLocationCircle,
                                          fit: BoxFit.contain,
                                          height: 200.h,
                                          width: 200.h,
                                        ),
                                        30.height,
                                        StreamBuilder<String>(
                                          stream: controller.statusStream(),
                                          initialData: Constants
                                              .searchingForOrdersNearby.tr,
                                          builder: (context, snapshot) {
                                            if (snapshot.hasError) {
                                              return Text(
                                                  "Error: ${snapshot.error}");
                                            } else if (snapshot.hasData) {
                                              return snapshot.data!.tr.toText(
                                                fontSize: 22,
                                                fontWeight: w400,
                                                textAlign: TextAlign.center,
                                                color: AppColors.whitePrimary,
                                              );
                                            } else {
                                              return Constants.noResultfound.tr
                                                  .toText(
                                                fontSize: 22,
                                                fontWeight: w400,
                                                textAlign: TextAlign.center,
                                                color: AppColors.whitePrimary,
                                              );
                                            }
                                          },
                                        ),
                                      ],
                                    ).center
                                  : const SizedBox(),
                            ],
                          ),
                    controller.driverUserModel.isOnline!
                        ? const SizedBox()
                        : ClipRect(
                            child: BackdropFilter(
                              filter:
                                  ImageFilter.blur(sigmaX: 2.0, sigmaY: 2.0),
                              child: Container(
                                width: screenWidth,
                                height: screenHeight,
                                padding: EdgeInsets.symmetric(horizontal: 16.w),
                                color: (AppColors.isDarkMode()
                                        ? AppColors.darkPrimary
                                        : AppColors.whitePrimary)
                                    .withValues(alpha: 0.1),
                                alignment: Alignment.center,
                                child: Constants
                                    .youreOfflineGoOnlinetoStartReceivingRideRequests
                                    .tr
                                    .toText(
                                  fontSize: 22,
                                  fontWeight: w400,
                                  overflow: TextOverflow.visible,
                                  textAlign: TextAlign.center,
                                  color: AppColors.whitePrimary,
                                ),
                              ),
                            ),
                          ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        if(Platform.isIOS) 30.height,
                        RideRequestTopBar(
                          isOnline: controller.driverUserModel.isOnline!,
                          onOnlineTap: () => controller.setIsOnline(),
                          onOfflineTap: () => controller.setIsOffline(),
                          onDrawerTap: () => controller.onSideMenuTap(),
                          controller: controller,
                          onVolumeTap: () => controller.onVolumeTap(),
                        ),
                        24.height,
                        OrderListWidget().expanded,
                        controller.driverUserModel.isOnline!
                            ? Row(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(30),
                                    child: BackdropFilter(
                                      filter: ImageFilter.blur(
                                          sigmaX: 10, sigmaY: 10),
                                      child: Container(
                                        alignment: Alignment.center,
                                        padding: EdgeInsets.symmetric(
                                            vertical: 4.h, horizontal: 16.w),
                                        decoration: BoxDecoration(
                                          color: AppColors.isDarkMode()
                                              ? AppColors.darkPrimary
                                                  .withValues(alpha: 0.8)
                                              : AppColors.greyNextEnd,
                                          border: Border.all(
                                              color: AppColors.whitePrimary
                                                  .withValues(alpha: 0.3)),
                                          borderRadius:
                                              BorderRadius.circular(30),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Color.fromRGBO(
                                                  174, 174, 174, 0.8),
                                              blurRadius: 4,
                                              spreadRadius: 1,
                                              offset: Offset(0, 0),
                                            ),
                                          ],
                                        ),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            FittedBox(
                                              child: currencyString(
                                                      "${controller.todaysEarnings}")
                                                  .toText(
                                                fontSize: 16,
                                                fontWeight: w700,
                                                color: AppColors.greenPrimary,
                                              ),
                                            ),
                                            Constants.youeEarnedToday.tr.toText(
                                              fontSize: 12,
                                              fontWeight: w400,
                                              color: AppColors.whitePrimary
                                                  .withValues(
                                                      alpha:
                                                          AppColors.isDarkMode()
                                                              ? 0.5
                                                              : 0.8),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ).expanded,
                                  20.width,
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(50),
                                    child: BackdropFilter(
                                      filter: ImageFilter.blur(
                                          sigmaX: 10, sigmaY: 10),
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 16.w, vertical: 16.w),
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: AppColors.isDarkMode()
                                              ? AppColors.darkPrimary
                                                  .withValues(alpha: 0.8)
                                              : AppColors.greyNextEnd,
                                          border: Border.all(
                                              color: AppColors.whitePrimary
                                                  .withValues(alpha: 0.3)),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Color.fromRGBO(
                                                  174, 174, 174, 0.8),
                                              blurRadius: 4,
                                              spreadRadius: 1,
                                              offset: Offset(0, 0),
                                            ),
                                          ],
                                        ),
                                        child:
                                            svgAssetImage(Images.iconFillter),
                                      ),
                                    ),
                                  ).onPress(
                                    () => showOrderTypeFilterBottomSheet(),
                                  ),
                                ],
                              )
                                .paddingOnly(
                                    bottom: 18.h, left: 16.w, right: 16.w)
                                .bottomCenter
                            : const SizedBox(),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

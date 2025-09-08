import 'dart:async';
import 'package:driver/controllers/live_tracking_controller.dart';
import 'package:driver/controllers/splash_controller.dart';
import 'package:driver/helper/local_db.dart';
import 'package:driver/models/review_customer_model.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/currency_string.dart';
import 'package:driver/utils/dimension.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/utils/static_strings.dart';
import 'package:driver/views/screens/chat_screen/chat_screen.dart';
import 'package:driver/views/screens/home_screen/components/bidding_customer_card.dart';
import 'package:driver/views/screens/live_location_tracking_screen/components/cancel_order_bottomsheet.dart';
import 'package:driver/views/screens/live_location_tracking_screen/components/rate_your_passenger_bottomsheet.dart';
import 'package:driver/views/screens/side_menu/side_menu.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:driver/views/widgets/map_shimmer.dart';
import 'package:driver/views/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';

class LiveLocationTrackingScreen extends StatefulWidget {
  const LiveLocationTrackingScreen({super.key});

  @override
  State<LiveLocationTrackingScreen> createState() =>
      _LiveLocationTrackingScreenState();
}

class _LiveLocationTrackingScreenState
    extends State<LiveLocationTrackingScreen> {
  int seconds = 0;
  int minutes = 0;
  Timer? _timer;
  DateTime? _lastPressedAt;
  // Tracks the last time the back button was pressed
  final _exitWarningDuration = const Duration(seconds: 2);
  // Time window for double back press

  void _startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          seconds++;
          if (seconds == 60) {
            seconds = 0;
            minutes++;
          }
        });
      } else {
        _timer?.cancel();
      }
    });
  }

  void _stopTimer() {
    if (_timer != null) {
      _timer!.cancel();
      _timer = null;
    }
  }

  @override
  void initState() {
    liveTrackingScreen = true;
    checkRideStartTimeValue();
    super.initState();
  }

  checkRideStartTimeValue() async {
    String timeFormat = await LocalDb.getRideStartTimeValue ?? "";
    if (timeFormat != "") {
      DateTime savedDateTime =
          DateFormat('yyyy-MM-dd HH:mm:ss').parse(timeFormat);
      Duration difference = DateTime.now().difference(savedDateTime);
      seconds = difference.inSeconds;
      minutes = seconds ~/ 60;
      seconds = seconds % 60;
      // minutes = difference.inMinutes;
      _startTimer();
    }
  }

  @override
  void dispose() {
    liveTrackingScreen = false;
    _stopTimer();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppColors.transparentStatusBar(),
      child: GetBuilder<LiveTrackingController>(
          init: LiveTrackingController(),
          builder: (liveTrackingController) {
            Get.put(LiveTrackingController());
            return SafeArea(
              top: false,
              child: PopScope(
                canPop: false,
                onPopInvokedWithResult: (didPop, result) {
                  debugPrint("On Did Pop====================> $didPop");
                  debugPrint("On Did Pop Result====================> $result");
                  debugPrint(
                      "Is Back====================> ${DateTime.now().difference(_lastPressedAt ?? DateTime.now()) < _exitWarningDuration}");
                  // final now = DateTime.now();
                  // Check if the last pressed time is within the exit window
                  // if (_lastPressedAt == null ||
                  //     now.difference(_lastPressedAt!) > _exitWarningDuration) {
                  //   _lastPressedAt = now;
                  //   showExitToast(Constants.doublePressBackToExit.tr);
                  // } else {
                  //   SystemNavigator.pop();
                  // }
                },
                child: Scaffold(
                  key: liveTrackingController.liveTrackingScaffoldKey,
                  backgroundColor: AppColors.isDarkMode()
                      ? AppColors.darkTertiary
                      : AppColors.greySecondary,
                  drawer: const SideMenu(),
                  drawerScrimColor: (AppColors.isDarkMode()
                          ? AppColors.whitePrimary
                          : AppColors.darkPrimary)
                      .withValues(alpha: 0.08),
                  body: Column(
                    children: [
                      Stack(
                        children: [
                          SizedBox(
                            width: double.infinity,
                            height: liveTrackingController.isRideComplete
                                ? 450.h
                                : 500.h,
                            child: Stack(
                              children: [
                                GoogleMap(
                                  mapType: MapType.normal,
                                  liteModeEnabled: false,
                                  style: Constants.mapStyle,
                                  zoomControlsEnabled: false,
                                  rotateGesturesEnabled: false,
                                  scrollGesturesEnabled: true,
                                  zoomGesturesEnabled: true,
                                  initialCameraPosition: CameraPosition(
                                    target: LatLng(
                                      liveTrackingController.driverUserModel
                                              .location!.latitude ??
                                          0,
                                      liveTrackingController.driverUserModel
                                              .location!.longitude ??
                                          0,
                                    ),
                                    zoom: 14,
                                  ),
                                  onMapCreated: (controller) {
                                    liveTrackingController
                                            .locationTrackingMapController =
                                        controller;
                                    Future.delayed(
                                        Duration(
                                            milliseconds: liveTrackingController
                                                .mapLoadinSec),
                                        () => liveTrackingController
                                            .setMapLoaded(true));
                                  },
                                  myLocationButtonEnabled: false,
                                  minMaxZoomPreference:
                                      const MinMaxZoomPreference(0, 20),
                                  markers: Set<Marker>.of(
                                      liveTrackingController.markers.values),
                                  polylines: Set<Polyline>.of(
                                      liveTrackingController.polyLines),
                                  onCameraMove: (position) =>
                                      liveTrackingController
                                          .onCameraMove(position),
                                ),
                                if (!liveTrackingController.isMapLoaded)
                                  MapShimmer()
                              ],
                            ),
                            //     liveTrackingController.orderModel.isRideStarted == true
                            //         ? CameraRecordingWidget()
                            //         : SizedBox(),
                            //   ],
                            // ),
                          ),
                          Column(
                            children: <Widget>[
                              // Appbar
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  svgAssetImage(
                                    AppColors.isDarkMode()
                                        ? Images.iconDrawer
                                        : Images.iconDrawerBlack,
                                    height: 38.h,
                                    width: 38.h,
                                  ).paddingOnly(left: 30.w, top: 50.h).onPress(
                                      () => liveTrackingController
                                          .onSideMenuTap()),
                                ],
                              ),
                              _timer != null
                                  ? Container(
                                      width: 70.w,
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 16.w, vertical: 10.h),
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        color: AppColors.redPrimary,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: liveTrackingController
                                          .timeFormate(minutes, seconds)
                                          .toText(
                                            fontSize: 12,
                                            color: AppColors.whitePrimary,
                                            fontWeight: w700,
                                          ),
                                    ).center.paddingOnly(top: 10.h)
                                  : SizedBox(),
                            ],
                          ),
                        ],
                      ),
                      // Bottom Sheet
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 16.w, vertical: 24.h),
                        decoration: BoxDecoration(
                          color: AppColors.isDarkMode()
                              ? AppColors.darkPrimary
                              : AppColors.whitePrimary,
                        ),
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              liveTrackingController.isRideComplete
                                  ? Constants.isTheRideCompleted.tr
                                      .toText(
                                        fontSize: 22,
                                        color: AppColors.isDarkMode()
                                            ? AppColors.whitePrimary
                                            : AppColors.darkPrimary,
                                        fontWeight: w400,
                                      )
                                      .center
                                      .paddingOnly(bottom: 24.h)
                                  : SizedBox(),
                              // Buttons Row
                              BiddingCustomerCard(
                                imageString: liveTrackingController
                                        .bidingUserModel.profilePic ??
                                    "", // controller.bidingUserModel.profilePic
                                fullName: liveTrackingController
                                        .bidingUserModel.fullName ??
                                    "", // controller.bidingUserModel.fullName
                                rating: liveTrackingController
                                        .bidingUserModel.reviewsSum ??
                                    0.0, // controller.bidingUserModel.reviewsSum
                                // It Must be 0-5 in between
                                ratingCount: liveTrackingController
                                        .bidingUserModel
                                        .reviewsCount ?? // controller.bidingUserModel.reviewsCount

                                    0,
                                currentBid: currencyString(
                                    "${liveTrackingController.orderModel.finalRate}"), // controller.bidingUserModel.currentBid
                                distance:
                                    "${liveTrackingController.orderModel.distance!} ${liveTrackingController.orderModel.distanceType}", //controller.bidingUserModel.distance
                              ),

                              16.height,
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  renderBox(Images.iconChat, Constants.chat.tr)
                                      .onPress(() {
                                    Get.to(ChatScreen(
                                      orderId: liveTrackingController
                                              .orderModel.id ??
                                          "",
                                      fromUserId: liveTrackingController
                                          .driverUserModel.id,
                                      fromUserName: liveTrackingController
                                          .driverUserModel.fullName,
                                      toUserId: liveTrackingController
                                          .bidingUserModel.id,
                                      toUserName: liveTrackingController
                                          .bidingUserModel.fullName,
                                      toUserFcm: liveTrackingController
                                          .bidingUserModel.fcmToken,
                                    ));
                                  }),
                                  renderBox(Images.iconContact,
                                          Constants.contact.tr)
                                      .onPress(() {
                                    liveTrackingController.openDialer(
                                        liveTrackingController
                                                .orderModel
                                                .rideForSomeOneElse
                                                ?.phoneNumber ??
                                            liveTrackingController
                                                    .bidingUserModel
                                                    .countryCode! +
                                                liveTrackingController
                                                    .bidingUserModel
                                                    .phoneNumber!);
                                  }),
                                  renderBox(Images.iconSafety,
                                          Constants.safety.tr)
                                      .onPress(() {}),
                                ],
                              ),
                              20.height,
                              // Location Widget
                              Container(
                                padding: EdgeInsets.symmetric(
                                    vertical: 16.h, horizontal: 14.w),
                                decoration: BoxDecoration(
                                  border: AppColors.isDarkMode()
                                      ? null
                                      : Border.all(
                                          color: AppColors.black
                                              .withValues(alpha: 0.1)),
                                  color: AppColors.isDarkMode()
                                      ? AppColors.darkSecondary
                                      : AppColors.greyPrimary
                                          .withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    svgAssetImage(AppColors.isDarkMode()
                                            ? Images.iconDistanceLocation
                                            : Images.iconDistanceLocationLight)
                                        .paddingOnly(top: 4.h),
                                    12.width,
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Constants.pickUp.tr.toText(
                                          fontSize: 10,
                                          fontWeight: w400,
                                          color: AppColors.isDarkMode()
                                              ? AppColors.darkQuinary
                                              : AppColors.black
                                                  .withValues(alpha: 0.5),
                                        ),
                                        4.height,
                                        // Pickup Location
                                        SizedBox(
                                          width: 330.w,
                                          child: liveTrackingController
                                              .orderModel.sourceLocationName
                                              ?.toText(
                                            fontSize: 14,
                                            fontWeight: w400,
                                            overflow: TextOverflow.ellipsis,
                                            color: AppColors.isDarkMode()
                                                ? AppColors.whitePrimary
                                                : AppColors.darkPrimary,
                                          ),
                                        ),
                                        20.height,
                                        Constants.dropOff.tr.toText(
                                          fontSize: 10,
                                          fontWeight: w400,
                                          color: AppColors.isDarkMode()
                                              ? AppColors.darkQuinary
                                              : AppColors.black
                                                  .withValues(alpha: 0.5),
                                        ),
                                        4.height,
                                        // Drop Off Location
                                        SizedBox(
                                          width: 330.w,
                                          child: liveTrackingController
                                              .orderModel
                                              .destinationLocationName
                                              ?.toText(
                                            fontSize: 14,
                                            fontWeight: w400,
                                            overflow: TextOverflow.ellipsis,
                                            color: AppColors.isDarkMode()
                                                ? AppColors.whitePrimary
                                                : AppColors.darkPrimary,
                                          ),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                              20.height,
                              liveTrackingController.orderModel.riderNote ==
                                          null ||
                                      liveTrackingController
                                              .orderModel.riderNote ==
                                          ""
                                  ? SizedBox()
                                  : Container(
                                      padding: EdgeInsets.symmetric(
                                          vertical: 16.h, horizontal: 14.w),
                                      decoration: BoxDecoration(
                                        border: AppColors.isDarkMode()
                                            ? null
                                            : Border.all(
                                                color: AppColors.black
                                                    .withValues(alpha: 0.1)),
                                        color: AppColors.isDarkMode()
                                            ? AppColors.darkSecondary
                                            : AppColors.greyPrimary
                                                .withValues(alpha: 0.2),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: <Widget>[
                                          Constants.noteText.tr.toText(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w400,
                                              color: AppColors.isDarkMode()
                                                  ? AppColors.whitePrimary
                                                  : AppColors.darkPrimary),
                                          SizedBox(
                                            width: screenWidth,
                                            child: liveTrackingController
                                                .orderModel.riderNote
                                                ?.toText(
                                              fontSize: 12,
                                              fontWeight: w700,
                                              overflow: TextOverflow.visible,
                                              color: (AppColors.isDarkMode()
                                                  ? AppColors.whitePrimary
                                                  : AppColors.black),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                            ],
                          ),
                        ),
                      ).expanded,
                    ],
                  ),
                  bottomNavigationBar: Container(
                    padding:
                        EdgeInsets.only(left: 16.w, right: 16.w, bottom: 24.h),
                    decoration: BoxDecoration(
                      color: AppColors.isDarkMode()
                          ? AppColors.darkPrimary
                          : AppColors.whitePrimary,
                    ),
                    child: liveTrackingController.isRideComplete
                        ? Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              FlexButton(
                                  buttonName: Constants.noText.tr.toUpperCase(),
                                  borderColor: AppColors.redPrimary,
                                  buttonColor: AppColors.redPrimary,
                                  buttonTextColor: AppColors.whitePrimary,
                                  width: 190.w,
                                  onPressed: () => liveTrackingController
                                      .setIsRideComplete(false)),
                              FlexButton(
                                  buttonName:
                                      Constants.yesText.tr.toUpperCase(),
                                  width: 190.w,
                                  onPressed: () {
                                    liveTrackingController
                                        .resetLocalStorageData();
                                    final reviewModel = ReviewCustomerModel(
                                      id: liveTrackingController.orderModel.id!,
                                      customerId: liveTrackingController
                                          .bidingUserModel.id,
                                      driverId: liveTrackingController
                                          .driverUserModel.id,
                                    );
                                    debugPrint(
                                        liveTrackingController.orderModel.id!);
                                    // Complete Riide
                                    liveTrackingController.rideCompleted().then(
                                        (value) =>
                                            showRateYourPassengerBottomSheet(
                                                reviewModel));
                                    liveTrackingController.cancelSubscription();
                                  }),
                            ],
                          )
                        : liveTrackingController.isDriverAtUserLocation ==
                                    false &&
                                liveTrackingController
                                        .orderModel.isRideStarted ==
                                    null
                            ? FlexButton(
                                buttonName:
                                    Constants.cancelOrder.tr.toUpperCase(),
                                borderColor: AppColors.redPrimary,
                                buttonColor: AppColors.redPrimary,
                                buttonTextColor: AppColors.whitePrimary,
                                onPressed: () => showCancelOrderBottomSheet(
                                    liveTrackingController))
                            : Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  FlexButton(
                                      buttonName: Constants.cancelOrder.tr
                                          .toUpperCase(),
                                      borderColor: AppColors.redPrimary,
                                      buttonColor: AppColors.redPrimary,
                                      buttonTextColor: AppColors.whitePrimary,
                                      width: 190.w,
                                      onPressed: () =>
                                          showCancelOrderBottomSheet(
                                              liveTrackingController)),
                                  FlexButton(
                                      buttonName: liveTrackingController
                                                  .orderModel.isRideStarted ==
                                              null
                                          ? Constants.imHere.tr.toUpperCase()
                                          : liveTrackingController.orderModel
                                                      .isRideStarted ==
                                                  false
                                              ? Constants.startRide.tr
                                                  .toUpperCase()
                                              : Constants.rideCompleted.tr
                                                  .toUpperCase(),
                                      borderColor: AppColors.greenPrimary,
                                      buttonColor: AppColors.greenPrimary,
                                      buttonTextColor: AppColors.whitePrimary,
                                      width: 190.w,
                                      onPressed: () async {
                                        if (liveTrackingController
                                                .orderModel.isRideStarted ==
                                            null) {
                                          await liveTrackingController
                                              .setIsDriverArrived();
                                          await liveTrackingController
                                              .sendNotification(
                                            StaticStrings.translateFromEnglish(
                                                Constants.driverArrived),
                                            StaticStrings.translateFromEnglish(
                                                Constants
                                                    .driverIsWaitingAtYourPickupLocation),
                                          );
                                          String formattedDateTime =
                                              DateFormat('yyyy-MM-dd HH:mm:ss')
                                                  .format(DateTime.now());
                                          LocalDb.storeRideStartTimeValue(
                                              formattedDateTime);
                                          _startTimer();
                                        } else if (liveTrackingController
                                                .orderModel.isRideStarted ==
                                            false) {
                                          debugPrint(liveTrackingController
                                              .orderModel.id!);
                                          liveTrackingController
                                              .onRideStart()
                                              .then((value) async {
                                            if (value) {
                                              _stopTimer();
                                              LocalDb.storeRideStartTimeValue(
                                                  '');
                                              liveTrackingController
                                                  .setDriverWaitingTimer(
                                                      liveTrackingController
                                                          .timeFormate(minutes,
                                                              seconds));
                                              await liveTrackingController
                                                  .sendNotification(
                                                StaticStrings
                                                    .translateFromEnglish(
                                                        Constants.rideStarted),
                                                StaticStrings
                                                    .translateFromEnglish(
                                                        Constants
                                                            .yourRideHasStarted),
                                              );
                                            }
                                          });
                                        } else {
                                          LocalDb.storeRideStartValue(false);
                                          liveTrackingController
                                              .setIsRideComplete(true);
                                          // liveTrackingController
                                          //     .stopRecording();
                                        }
                                      }),
                                ],
                              ),
                  ),
                ),
              ),
            );
          }),
    );
  }

  Widget renderBox(String icon, String title) {
    return Container(
      width: 125.w,
      height: 90.h,
      decoration: BoxDecoration(
          color: AppColors.isDarkMode()
              ? AppColors.darkSecondary
              : AppColors.greyPrimary,
          borderRadius: BorderRadius.circular(8)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          svgAssetImage(icon),
          5.height,
          title.toText(
            color: AppColors.isDarkMode()
                ? AppColors.whitePrimary
                : AppColors.darkPrimary,
            fontSize: 12,
          )
        ],
      ),
    );
  }
}

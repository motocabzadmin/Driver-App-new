import 'package:driver/controllers/my_ride_controller.dart';
import 'package:driver/helper/local_db.dart';
import 'package:driver/helper/router_helper.dart';
import 'package:driver/models/custom_models/live_tracking_screen_navigation_model.dart';
import 'package:driver/models/order_model/new_order_model.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/date_and_time_formate.dart';
import 'package:driver/utils/fire_store_utils.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/static_strings.dart';
import 'package:driver/views/screens/my_rides_screen/components/rides_detail_card.dart';
import 'package:driver/views/screens/side_menu/side_menu.dart';
import 'package:driver/views/widgets/custom_appbars.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class MyRidesScreen extends StatefulWidget {
  const MyRidesScreen({super.key});

  @override
  State<MyRidesScreen> createState() => _MyRidesScreenState();
}

class _MyRidesScreenState extends State<MyRidesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final controller = Get.put(MyRideController(), permanent: true);
  DateTime? _lastPressedAt;
  // Tracks the last time the back button was pressed
  final _exitWarningDuration = const Duration(seconds: 2);
  // Time window for double back press

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this); // 3 tabs
    // Get.find<MyRidesController>().getUserRideOrders().then((_) {
    //   print("OrdersList Fetched");
    // });
  }

  @override
  void dispose() {
    _tabController.dispose();
    Get.delete<MyRideController>(force: true);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppColors.transparentStatusBar(),
      child: GetBuilder<MyRideController>(
        init: MyRideController(),
        builder: (_) {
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
              child: Scaffold(
                key: controller.myRideScaffoldKey,
                backgroundColor: AppColors.greenPrimary,
                drawer: const SideMenu(),
                drawerScrimColor: (AppColors.isDarkMode()
                        ? AppColors.whitePrimary
                        : AppColors.darkPrimary)
                    .withValues(alpha: 0.08),
                appBar: DrawerAppBar(
                  title: Constants.myRides,
                  onDrawerTap: () => controller.onSideMenuTap(),
                ),
                body: Column(
                  children: [
                    Expanded(
                      child: Container(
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
                          children: [
                            12.height,
                            TabBar(
                              controller: _tabController,
                              padding: EdgeInsets.symmetric(
                                vertical: 5.h,
                              ),
                              overlayColor: WidgetStatePropertyAll<Color>(
                                  AppColors.transparent),
                              indicatorWeight: 4.h,
                              indicator: UnderlineTabIndicator(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(5),
                                  topRight: Radius.circular(5),
                                ),
                                borderSide: BorderSide(
                                  width: 5.w,
                                  color: AppColors.greenPrimary,
                                ),
                              ),
                              labelStyle: TextStyle(
                                fontSize: 16.fsp(),
                                color: AppColors.isDarkMode()
                                    ? AppColors.whitePrimary
                                    : AppColors.darkPrimary,
                                fontWeight: w700,
                              ),
                              unselectedLabelStyle: TextStyle(
                                fontSize: 16.fsp(),
                                color: AppColors.darkQuinary,
                                fontWeight: w400,
                              ),
                              unselectedLabelColor: AppColors.darkQuinary,
                              labelColor: AppColors.isDarkMode()
                                  ? AppColors.whitePrimary
                                  : AppColors.darkPrimary,
                              tabs: [
                                Tab(
                                  child: FittedBox(
                                    child: Text(Constants.activeRide.tr),
                                  ),
                                ),
                                Tab(
                                  child: FittedBox(
                                    child: Text(Constants.completedText.tr),
                                  ),
                                ),
                                Tab(
                                  child: FittedBox(
                                    child: Text(Constants.cancelledText.tr),
                                  ),
                                ),
                              ],
                            ),
                            Expanded(
                              child: TabBarView(
                                controller: _tabController,
                                children: [
                                  _buildRideList(controller.activeRides,
                                      StaticStrings.activeText, controller),
                                  _buildRideList(controller.completedRides,
                                      StaticStrings.completedText, controller),
                                  _buildRideList(controller.cancelledRides,
                                      StaticStrings.cancelledText, controller),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildRideList(List<NewOrderModel> ridesList, String rideStatus,
      MyRideController controller) {
    String statusText = rideStatus == StaticStrings.activeText
        ? Constants.activeRide
        : rideStatus == StaticStrings.completedText
            ? Constants.completedText
            : Constants.cancelledText;

    return ridesList.isEmpty
        ? "${Constants.noText.tr} ${statusText.tr} ${Constants.ridesAvailable.tr}"
            .toText(
              fontSize: 14,
              color: AppColors.isDarkMode()
                  ? AppColors.whitePrimary
                  : AppColors.darkPrimary,
              fontWeight: w600,
              textAlign: TextAlign.center,
            )
            .center
        : Container(
            padding: EdgeInsets.only(
              top: 29.h,
            ),
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              itemCount: ridesList.length,
              shrinkWrap: true,
              itemBuilder: (context, index) {
                final order = ridesList[index];
                return RideDetailsCard(
                  date: DateAndTimeFormate.formatTimestampToDDMMMTime(
                      order.createdDate), // replace with actual date
                  pickupLocation: order.sourceLocationName ?? "-",
                  dropoffLocation: order.destinationLocationName ?? "-",
                  amount: (rideStatus == StaticStrings.inProgress ||
                          rideStatus == StaticStrings.completedText)
                      ? "${order.finalRate}"
                      : "${order.offerRate}", // replace with actual amount
                ).onPress(() async {
                  if (rideStatus == StaticStrings.activeText) {
                    debugPrint("Active Ride : ");
                    await controller.getActiveOrderDetail(order.userId!);
                    await LocalDb.storeRideStartValue(true);
                    // await LocalDb.storeOrderModelValue(order.id);
                    await FireStoreUtils.updateDriverIsDriving(true);
                    Get.offAllNamed(RouterHelper.liveLocationTrackingScreen,
                        arguments: LiveTrackingScreenNavigationModel(
                          orderModel: order,
                          driverUserModel: controller.driverUserModel,
                          bidingUserModel: controller.biddingUserModel,
                        ));
                  } else {
                    await controller.setSelectedOrder(order);
                    Get.toNamed(RouterHelper.myRideTripDetailsScreen);
                  }
                }).paddingOnly(bottom: 24.h);
              },
            ),
          );
  }
}

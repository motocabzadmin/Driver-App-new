import 'package:driver/controllers/wallets_controller.dart';
import 'package:driver/helper/router_helper.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/currency_string.dart';
import 'package:driver/utils/dimension.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/views/screens/my_wallet_screens/tab_components/payment_history_tab.dart';
import 'package:driver/views/screens/side_menu/side_menu.dart';
import 'package:driver/views/screens/my_wallet_screens/components/my_floating_action_button.dart';
import 'package:driver/views/screens/my_wallet_screens/tab_components/top_up_history_tab.dart';
import 'package:driver/views/screens/my_wallet_screens/tab_components/transfer_tab.dart';
import 'package:driver/views/screens/my_wallet_screens/tab_components/withdraw_history_tab.dart';
import 'package:driver/views/widgets/custom_appbars.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:driver/views/widgets/extention/svg_image.dart';
import 'package:driver/views/widgets/extention/widget_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class MyWalletScreen extends StatefulWidget {
  const MyWalletScreen({super.key});

  @override
  State<MyWalletScreen> createState() => _MyWalletScreenState();
}

class _MyWalletScreenState extends State<MyWalletScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  WalletsController? _walletsController;
  DateTime? _lastPressedAt;
  // Tracks the last time the back button was pressed
  final _exitWarningDuration = const Duration(seconds: 2);
  // Time window for double back press

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _tabController.addListener(() {
      if (_tabController.indexIsChanging) {
        Future.delayed(Duration.zero, () => _walletsController?.update());
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppColors.transparentStatusBar(),
      child: GetBuilder<WalletsController>(
        init: WalletsController(),
        builder: (controller) {
          _walletsController = controller;
          Get.put(WalletsController(), permanent: true);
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
                key: controller.myWalletScaffoldKey,
                drawer: const SideMenu(),
                backgroundColor: AppColors.greenPrimary,
                appBar: DrawerAppBar(
                  title: Constants.myWallet,
                  onDrawerTap: () => controller.onSideMenuTap(),
                ),
                body: Stack(
                  children: <Widget>[
                    Container(
                      height: screenHeight * 0.74,
                      color: AppColors.isDarkMode()
                          ? AppColors.darkSecondary
                          : AppColors.whitePrimary,
                    ).bottomCenter,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          // height: 215.h,
                          width: screenWidth,
                          padding: EdgeInsets.symmetric(
                            horizontal: 10.w,
                            vertical: 40.h,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.isDarkMode()
                                ? AppColors.darkPrimary
                                : AppColors.whitePrimary,
                            border: AppColors.isDarkMode()
                                ? null
                                : Border.all(
                                    color:
                                        AppColors.black.withValues(alpha: 0.1)),
                            borderRadius: BorderRadius.circular(20.w),
                            image: DecorationImage(
                              alignment: Alignment.topRight,
                              image: AssetImage(AppColors.isDarkMode()
                                  ? Images.topUpBackgroundimage
                                  : Images.topUpBackgroundLightimage),
                              fit: BoxFit.fitHeight,
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Constants.walletBalance.tr.toText(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w300,
                                        color: AppColors.isDarkMode()
                                            ? AppColors.greyQuaternary
                                            : AppColors.black,
                                      ),
                                      currencyString(controller
                                                  .myDriverUserModel!
                                                  .walletAmount ??
                                              '')
                                          .toText(
                                        fontSize: 30,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.isDarkMode()
                                            ? AppColors.whitePrimary
                                            : AppColors.black,
                                      ),
                                    ],
                                  ),
                                  Container(
                                    width: 120.w,
                                    height: 32.h,
                                    decoration: BoxDecoration(
                                      color: AppColors.isDarkMode()
                                          ? AppColors.darkSecondary
                                          : AppColors.greenPrimary,
                                      borderRadius: BorderRadius.circular(32.h),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Constants.withdraw.tr.toText(
                                          color: AppColors.yellowTertiary,
                                        ),
                                        svgAssetImage(
                                          Images.iconWithdraw,
                                          height: 20.h,
                                          width: 20.h,
                                        ),
                                      ],
                                    ).center,
                                  ).onPress(() {
                                    Get.toNamed(RouterHelper.withDrawScreen);
                                  }),
                                ],
                              ).paddingSymmetric(horizontal: 10.w),
                            ],
                          ),
                        ),
                        // History ===================================================
                        20.height,
                        Container(
                          width: screenWidth,
                          decoration: BoxDecoration(
                            color: AppColors.isDarkMode()
                                ? AppColors.darkPrimary
                                : AppColors.whitePrimary,
                            borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(33),
                                topRight: Radius.circular(33)),
                          ),
                          child: Column(
                            children: <Widget>[
                              TabBar(
                                controller: _tabController,
                                isScrollable: true,
                                padding: EdgeInsets.symmetric(
                                  vertical: 2.h,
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
                                  fontSize: 14.fsp(),
                                  color: AppColors.isDarkMode()
                                      ? AppColors.whitePrimary
                                      : AppColors.darkPrimary,
                                  fontWeight: w600,
                                ),
                                unselectedLabelStyle: TextStyle(
                                  fontSize: 14.fsp(),
                                  color: AppColors.darkQuinary,
                                  fontWeight: w400,
                                ),
                                tabAlignment: TabAlignment.start,
                                unselectedLabelColor: AppColors.darkQuinary,
                                labelColor: AppColors.isDarkMode()
                                    ? AppColors.whitePrimary
                                    : AppColors.darkPrimary,
                                tabs: [
                                  Tab(
                                    text: Constants.topUpHistory.tr,
                                  ),
                                  Tab(
                                    text: Constants.transfer.tr,
                                  ),
                                  Tab(
                                    text: Constants.withdrawHistory.tr,
                                  ),
                                  Tab(
                                    text: Constants.paymentHistory.tr,
                                  ),
                                ],
                              ),
                              TabBarView(
                                controller: _tabController,
                                children: <Widget>[
                                  TopUpHistoryTab(),
                                  TransferTab(),
                                  WithdrawHistoryTab(),
                                  PaymentHistoryTab(),
                                ],
                              ).expanded,
                              // ),
                            ],
                          ),
                        ).expanded,
                      ],
                    ).paddingSymmetric(horizontal: 16.w),
                  ],
                ),
                floatingActionButton: _tabController.index == 2 ||
                        _tabController.index == 3
                    ? SizedBox()
                    : MyFloatingActionButton(
                        onTap: () {
                          if (_tabController.index == 0) {
                            Get.toNamed(RouterHelper.topUpScreen);
                          } else {
                            controller.clearController();
                            Get.toNamed(
                                RouterHelper.addTransferAmountRequestScreen);
                          }
                        },
                      ).paddingSymmetric(vertical: 20.h),
              ),
            ),
          );
        },
      ),
    );
  }
}

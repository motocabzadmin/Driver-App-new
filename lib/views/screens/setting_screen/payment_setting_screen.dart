import 'package:driver/controllers/payment_setting_controller.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/dimension.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/views/screens/setting_screen/components/bank_details.dart';
import 'package:driver/views/screens/setting_screen/components/wallet_gateways.dart';
import 'package:driver/views/widgets/custom_appbars.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class PaymentSettingScreen extends StatefulWidget {
  const PaymentSettingScreen({super.key});

  @override
  State<PaymentSettingScreen> createState() => _PaymentSettingScreenState();
}

class _PaymentSettingScreenState extends State<PaymentSettingScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  PaymentSettingController? _paymentSettingController;

  @override
  void initState() {
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() async {
      if (_paymentSettingController != null) {
        if (_tabController.index == 1) {
          await _paymentSettingController!.getBankDetail();
        }
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    _tabController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppColors.transparentStatusBar(),
      child: SafeArea(
        top: false,
        child: PopScope(
          canPop: true,
          onPopInvokedWithResult: (didPop, result) {
            debugPrint("On Did Pop====================> $didPop");
            debugPrint("On Did Pop Result====================> $result");
          },
          child: GetBuilder<PaymentSettingController>(
            init: PaymentSettingController(),
            builder: (controller) {
              Get.put(PaymentSettingController());
              _paymentSettingController = controller;
              return Stack(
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
                    backgroundColor: AppColors.transparent,
                    appBar: DrawerAppBar(
                      title: Constants.paymentSetting,
                      isBack: true,
                      isProfileShown: false,
                    ),
                    body: Container(
                      decoration: BoxDecoration(
                        color: AppColors.isDarkMode()
                            ? AppColors.darkPrimary
                            : AppColors.whitePrimary,
                        borderRadius:
                            BorderRadius.vertical(top: Radius.circular(30.h)),
                      ),
                      child: Column(
                        children: [
                          TabBar(
                            controller: _tabController,
                            // isScrollable: true,
                            padding: EdgeInsets.symmetric(
                              vertical: 5.h,
                            ),
                            overlayColor: WidgetStatePropertyAll<Color>(
                                AppColors.transparent),
                            indicatorSize: TabBarIndicatorSize.tab,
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
                                text: Constants.walletGateway.tr,
                              ),
                              Tab(
                                text: Constants.bankDetails.tr,
                              ),
                            ],
                          ),
                          24.height,
                          Expanded(
                            child: TabBarView(
                              controller: _tabController,
                              children: <Widget>[
                                WalletGateways(
                                    paymentMethodList:
                                        controller.paymentMethodList),
                                BankDetails(),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

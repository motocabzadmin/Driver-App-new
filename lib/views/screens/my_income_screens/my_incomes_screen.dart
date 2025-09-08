import 'package:driver/controllers/my_incomes_controller.dart';
import 'package:driver/helper/router_helper.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/font_style.dart';
import 'package:driver/views/screens/my_income_screens/components/daily_income_detail.dart';
import 'package:driver/views/screens/my_income_screens/components/monthly_income_detail.dart';
import 'package:driver/views/screens/my_income_screens/components/weekly_income_detail.dart';
import 'package:driver/views/screens/side_menu/side_menu.dart';
import 'package:driver/views/widgets/custom_appbars.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/extention/string_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class MyIncomesScreen extends StatefulWidget {
  const MyIncomesScreen({super.key});

  @override
  State<MyIncomesScreen> createState() => _MyIncomesScreenState();
}

class _MyIncomesScreenState extends State<MyIncomesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  DateTime? _lastPressedAt;
  // Tracks the last time the back button was pressed
  final _exitWarningDuration = const Duration(seconds: 2);
  // Time window for double back press

  @override
  void initState() {
    _tabController = TabController(length: 3, vsync: this);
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
      child: GetBuilder<MyIncomesController>(
        init: MyIncomesController(),
        builder: (controller) {
          Get.put(controller);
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
                  if (Get.currentRoute != RouterHelper.homeScreen) {
                    Get.offAllNamed(RouterHelper.homeScreen);
                  }
                }
              },
              child: Scaffold(
                key: controller.myIncomeScaffoldKey,
                backgroundColor: AppColors.greenPrimary,
                drawer: const SideMenu(),
                drawerScrimColor: (AppColors.isDarkMode()
                        ? AppColors.whitePrimary
                        : AppColors.darkPrimary)
                    .withValues(alpha: 0.08),
                appBar: DrawerAppBar(
                  title: Constants.myIncomes,
                  onDrawerTap: () => controller.onSideMenuTap(),
                ),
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
                    children: [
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
                            text: Constants.dailyText.tr,
                          ),
                          Tab(
                            text: Constants.weeklyText.tr,
                          ),
                          Tab(
                            text: Constants.monthlyText.tr,
                          ),
                        ],
                      ),
                      24.height,
                      Expanded(
                        child: TabBarView(
                          controller: _tabController,
                          children: <Widget>[
                            DailyIncomeDetail(),
                            WeeklyIncomeDetail(),
                            MonthlyIncomeDetail(),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

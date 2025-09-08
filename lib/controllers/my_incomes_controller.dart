import 'package:driver/helper/connection_checker.dart';
import 'package:driver/models/my_income_model.dart';
import 'package:driver/utils/fire_store_utils.dart';
import 'package:driver/views/widgets/loader_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyIncomesController extends GetxController {
  MyIncomeModel todaysEarningModel = MyIncomeModel();
  MyIncomeModel weeklyEarningModel = MyIncomeModel();
  MyIncomeModel monthlyEarningModel = MyIncomeModel();
  @override
  onInit() {
    getAllEarning();
    super.onInit();
  }

  /*=======================================================================
  Scafold Key 
  ========================================================================*/
  GlobalKey<ScaffoldState> myIncomeScaffoldKey = GlobalKey<ScaffoldState>();

  // on Side Menu Open
  onSideMenuTap() async {
    if (myIncomeScaffoldKey.currentState!.isDrawerOpen) {
      myIncomeScaffoldKey.currentState!.closeDrawer();
    } else {
      myIncomeScaffoldKey.currentState!.openDrawer();
    }
    debugPrint("Side Menu");
  }

  /*==========================================================================>
    Loading
  <===========================================================================*/
  bool? isLoading;
  setLoading(bool value) {
    isLoading = value;
    if (value) {
      loaderDialog();
    } else {
      Get.back();
    }
  }

  /*=======================================================================
  FireStore Functions
  ========================================================================*/

  // Today's Earnings
  getAllEarning() {
    Future.delayed(Duration.zero, () async {
      setLoading(true);
      final hasInternet = await checkInternet(() => getTodaysEarning());
      if (!hasInternet) {
        setLoading(false);
        return;
      }
      try {
        await getTodaysEarning();
        await getWeeklyEarning();
        await getMonthlyEarning();
        update();
        setLoading(false);
      } catch (error) {
        debugPrint("Today's Earnings==============================> $error");
        setLoading(false);
      }
    });
  }

  // Today's Earnings
  getTodaysEarning() async {
    try {
      todaysEarningModel = await FireStoreUtils.getTodayEarningsDetail();
      debugPrint("Today's earning : $todaysEarningModel");
    } catch (error) {
      debugPrint("Today's Earnings==============================> $error");
    }
  }

  // Weekly Earnings
  getWeeklyEarning() async {
    try {
      DateTime now = DateTime.now();
      // Start of the week (Monday)
      DateTime startOfWeek = now.subtract(Duration(days: now.weekday - 1));
      startOfWeek =
          DateTime(startOfWeek.year, startOfWeek.month, startOfWeek.day);
      DateTime endOfWeek = startOfWeek.add(Duration(days: 7));
      weeklyEarningModel = await FireStoreUtils.getEarningsForTimeRange(
          start: startOfWeek, end: endOfWeek);
      debugPrint("Weekly earning : $weeklyEarningModel");
    } catch (error) {
      debugPrint("Weekly Earnings==============================> $error");
    }
  }

  // Monthly Earnings
  getMonthlyEarning() async {
    try {
      DateTime now = DateTime.now();
      // Start of the month
      DateTime startOfMonth = DateTime(now.year, now.month, 1);
      DateTime endOfMonth = DateTime(now.year, now.month + 1, 0);
      monthlyEarningModel = await FireStoreUtils.getEarningsForTimeRange(
          start: startOfMonth, end: endOfMonth);
      debugPrint("Monthly earning : $monthlyEarningModel");
    } catch (error) {
      debugPrint("Monthly Earnings==============================> $error");
    }
  }
}

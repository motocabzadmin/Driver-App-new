import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:driver/constant/collection_name.dart';
import 'package:driver/helper/debouncer.dart';
import 'package:driver/helper/local_db.dart';
import 'package:driver/helper/router_helper.dart';
import 'package:driver/models/custom_models/bidding_screen_navigation_model.dart';
import 'package:driver/models/custom_models/live_tracking_screen_navigation_model.dart';
import 'package:driver/models/driver_user_model.dart';
import 'package:driver/models/order/location_lat_lng.dart';
import 'package:driver/models/order_model/new_order_model.dart';
import 'package:driver/models/order_model/sub_model/car_model.dart';
import 'package:driver/models/order_model/sub_model/driver_bid_model.dart';
import 'package:driver/models/user_model.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/fire_store_utils.dart';
import 'package:driver/utils/static_strings.dart';
import 'package:driver/views/widgets/loader_dialog.dart';
import 'package:driver/views/widgets/play_notifications.dart';
import 'package:driver/views/widgets/show_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BiddingController extends GetxController {
  Timer? _timer;
  @override
  void onInit() {
    inInitScreen();
    super.onInit();
  }

  @override
  void dispose() {
    _timer!.cancel();
    debouncer.dispose();
    super.dispose();
  }

  disposeScreen() async {
    await FireStoreUtils.removeDriverBid(orderModel.id!);
    isBiddedNow = false;
  }

  resetValue() {
    orderModel = NewOrderModel();
    bidingUserModel = UserModel();
    driverUserModel = MyDriverUserModel();
  }

  Future inInitScreen() async {
    await fetchArgumentalData();
    if (isBidded == true) {
      Future.delayed(Duration.zero, () async => await onPlaceBid());
    }
    bidingUserModel =
        await FireStoreUtils.getCustomer(orderModel.userId!) ?? UserModel();
    // await getDriverUser();
    if (orderModel.id != null) {
      listenToOrderUpdates(orderModel.id!);
      listenTimer();
    }
    _startTimer();
  }

  StreamSubscription<NewOrderModel>? subscription;
  bool inBiddingScreen = false;
  bool currentUser = false;
  double? showOutbidBoxBid;
  void listenToOrderUpdates(String documentId) {
    subscription = listenToDocument(documentId).listen((updatedOrder) async {
      Future.delayed(Duration(seconds: 1), () {
        if (updatedOrder.status == StaticStrings.cancelledText) {
          NotificationSound.stopNotificationSound();
          FireStoreUtils.resumeOrderStatusListner();
          closeOrder();
        } else if (updatedOrder.status == StaticStrings.inProgress &&
            updatedOrder.driverId != driverUserModel.id) {
          closeOrder();
        }
      });
      final bids = await getDriverBidsList(documentId);
      debugPrint("$bids");
      orderModel.driverBidsList = bids;
      debugPrint(driverUserModel.id);
      if (orderModel.driverBidsList!
          .any((e) => e.driverId == driverUserModel.id)) {
        alreadyUserBided = true;
        debugPrint("jhkfsdjnkjknjknsvn jkcvjnkcvjkncvfjkn");
      }
      DriverBidsModel minBid = orderModel.driverBidsList!.isNotEmpty
          ? orderModel.driverBidsList?.reduce((a, b) {
                return a.bidAmount! < b.bidAmount! ? a : b;
              }) ??
              DriverBidsModel()
          : DriverBidsModel();
      if ((minBid.bidAmount ?? 0) < updatedOrder.leastCurrentBid!.bidAmount!) {
        orderModel.leastCurrentBid!.bidAmount = minBid.bidAmount;
        orderModel.leastCurrentBid!.driverId = minBid.driverId;
      } else {
        orderModel.leastCurrentBid!.bidAmount =
            updatedOrder.leastCurrentBid!.bidAmount;
        orderModel.leastCurrentBid!.driverId =
            updatedOrder.leastCurrentBid!.driverId;
      }
      orderModel.leastCurrentBid!.updatedAt =
          updatedOrder.leastCurrentBid!.updatedAt;
      leastValue = updatedOrder.leastCurrentBid!.bidAmount!;
      orderModel.biddingAmount = updatedOrder.leastCurrentBid!.bidAmount;
      orderModel.leastCurrentBid = updatedOrder.leastCurrentBid;
      orderModel.currentBiddingAmount = double.parse(
          orderModel.leastCurrentBid!.bidAmount!.toStringAsFixed(0));

      orderModel.driverBidsList = updatedOrder.driverBidsList;
      showOutbidBoxBid = orderModel.biddingAmount;
      if (Get.currentRoute == RouterHelper.biddingScreen &&
          timerController != null) {
        timerController?.reset();
        if (inBiddingScreen) {
          timerController?.forward();
        } else {
          timerController?.forward(
              from: 1 - (timeCountInSeconds() / Constants.totalTimer));
          inBiddingScreen = true;
        }
      }
      listenTimer();
      if (isLoading == true) {
        setLoading(false);
      }
      update();
    });
  }

  bool is30SecondTimerStarted = false;
  bool is5SecondTimerStarted = false;
  bool isOutBidSoundStarted = false;

  int timeCountInSeconds() {
    return Constants.totalTimer -
        DateTime.now()
            .difference(orderModel.leastCurrentBid?.updatedAt?.toDate() ??
                DateTime.now())
            .inSeconds;
  }

  Future<List<DriverBidsModel>> getDriverBidsList(String orderId) async {
    final bidsSnapshot = await FirebaseFirestore.instance
        .collection(CollectionName.orders)
        .doc(orderId)
        .collection(CollectionName.driverBidsList)
        .get();

    return bidsSnapshot.docs
        .map((doc) => DriverBidsModel.fromJson(doc.data()))
        .toList();
  }

  void cancelOrderUpdates() {
    subscription?.cancel();
    debugPrint("Subscription cancel");
  }

  Stream<NewOrderModel> listenToDocument(String documentId) {
    return FirebaseFirestore.instance
        .collection(CollectionName.orders)
        .doc(documentId)
        .snapshots()
        .map((snapshot) {
      final data = snapshot.data();
      if (data != null) {
        return NewOrderModel.fromJson(data);
      } else {
        throw Exception('Document does not exist');
      }
    });
  }

  // on volume icon tap
  onVolumeTap() async {
    Constants.isVolumeOn = !Constants.isVolumeOn;
    await LocalDb.storeVolumeOnOffValue(Constants.isVolumeOn);
    if (Constants.isVolumeOn) {
      if (timeCountInSeconds() <= 5) {
        NotificationSound.play5SecondSound();
      } else {
        NotificationSound.play30SecondSound();
      }
    } else {
      NotificationSound.stopNotificationSound();
    }
    update();
  }

  fetchArgumentalData() async {
    // Fetch the arguments passed via Get.offAllNamed
    if (Get.arguments is BiddingScreenNavigationModel) {
      BiddingScreenNavigationModel args =
          Get.arguments as BiddingScreenNavigationModel;
      // Extract and store the arguments
      orderModel = args.orderModel;
      driverBid = args.driverBid;
      latitude = args.latitude;
      longitude = args.longitude;
      isBidded = args.isBidded;
      driverUserModel = args.driverUserModel;
    }
  }

  void _startTimer() {
    listenToSelectedDriver();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      // if (mounted) {
      if (orderModel.totalTime! > 0) {
        orderModel.totalTime = orderModel.totalTime! - 1;
      } else {
        _timer?.cancel();
        setIsBiddedFalse();
      }
      update(['timer']);
      // }
    });
  }

  DriverBidsModel driverBid = DriverBidsModel();
  double? latitude;
  double? longitude;

  setDriverBidModel() {
    driverBid = DriverBidsModel(
      driverId: driverUserModel.id,
      driverName: driverUserModel.fullName,
      phoneNumber: driverUserModel.phoneNumber,
      image: driverUserModel.profilePic,
      fcmToken: driverUserModel.fcmToken,
      rating: (driverUserModel.reviewsSum ?? 0).toString(),
      totalRidesCompleted: (driverUserModel.reviewsCount ?? 0).toString(),
      location: LocationLatLng(latitude: latitude, longitude: longitude),
      subscriptionId: driverUserModel.driverSubscription?.id,
      carDetail: CarModel(
          name: driverUserModel.myVehicleInformation!.name,
          registrationNumber:
              driverUserModel.myVehicleInformation!.vehicleNumber),
    );
    update();
  }

  DriverBidsModel existingDriverInListIndex = DriverBidsModel();
  List<DriverBidsModel> driversList = [];
  NewOrderModel orderModel = NewOrderModel();
  UserModel bidingUserModel = UserModel();

  bool isBidded = false;
  setIsBiddedFalse() {
    isBidded = false;
    update();
  }

  /*=====================================================================>
    Listen if Driver is selected and if me or Someone Else
  <======================================================================*/

  listenToSelectedDriver() async {
    if (orderModel.id != null) {
      bool? isCurrentUser =
          await FireStoreUtils.isSelectedDriver(orderModel.id!);
      // .then((isCurrentUser) async {
      if (isCurrentUser == null) {
        listenToSelectedDriver();
      } else if (isCurrentUser == true) {
        orderModel = await FireStoreUtils.getNewOrder(orderModel.id!);
        bidingUserModel =
            await FireStoreUtils.getCustomer(orderModel.userId ?? "") ??
                UserModel();
        if (orderModel.status == StaticStrings.cancelledText) {
          isBiddedNow = false;
          NotificationSound.stopNotificationSound();
          FireStoreUtils.resumeOrderStatusListner();
          debugPrint("Back Route isCurrentUser true: ${Get.currentRoute}");
          if (Get.currentRoute != RouterHelper.homeScreen) {
            Get.offAllNamed(RouterHelper.homeScreen);
          }
        } else {
          isBiddedNow = false;
          await FireStoreUtils.updateDriverIsDriving(true);
          Get.offAllNamed(RouterHelper.celebrationScreen,
              arguments: LiveTrackingScreenNavigationModel(
                orderModel: orderModel,
                driverUserModel: driverUserModel,
                bidingUserModel: bidingUserModel,
              ));
        }
      } else if (isCurrentUser == false) {
        isBiddedNow = false;
      }
    }
  }

  /*=====================================================================>
    Add/Minus Bid Amount
  <======================================================================*/

  double leastValue = 0;
  addBidAmount() {
    if ((orderModel.leastCurrentBid!.bidAmount! + 1) <= leastValue) {
      orderModel.leastCurrentBid!.bidAmount =
          orderModel.leastCurrentBid!.bidAmount! + 1;
      update();
    }
  }

  minusBidAmount() {
    if (orderModel.leastCurrentBid!.bidAmount! >
        double.parse(orderModel.systemGenratedFare!)) {
      orderModel.leastCurrentBid!.bidAmount =
          orderModel.leastCurrentBid!.bidAmount! - 1;
    } else {
      debouncer.run(() => showToast(
          "${Constants.amountCannotBeLessThen.tr} ${orderModel.leastCurrentBid!.bidAmount!.toStringAsFixed(0)}"));
    }
    update();
  }
  /*=====================================================================>
    Get Bid Amount
  <======================================================================*/

  String getBidAmountBiddingScreen() {
    if (orderModel.biddingAmount == null) {
      return "";
    } else if (orderModel.biddingAmount != null) {
      if (orderModel.biddingAmount! <= 1) {
        return 1.toStringAsFixed(0);
      }
      orderModel.biddingAmount = (orderModel.leastCurrentBid!.bidAmount! - 1);
      return orderModel.leastCurrentBid!.bidAmount! >
              double.parse(orderModel.systemGenratedFare!)
          ? (orderModel.leastCurrentBid!.bidAmount! - 1).toStringAsFixed(0)
          : orderModel.leastCurrentBid!.bidAmount!.toStringAsFixed(0);
    } else {
      if (orderModel.biddingAmount! <= 1) {
        return 1.toStringAsFixed(0);
      }
      orderModel.biddingAmount = (orderModel.leastCurrentBid!.bidAmount! - 1);
      return orderModel.leastCurrentBid!.bidAmount! >
              double.parse(orderModel.systemGenratedFare!)
          ? (orderModel.leastCurrentBid!.bidAmount! - 1).toStringAsFixed(0)
          : orderModel.leastCurrentBid!.bidAmount!.toStringAsFixed(0);
    }
  }

/*=====================================================================>
    Place Bid
  <======================================================================*/
  bool currentUserBided = false;
  bool alreadyUserBided = false;
  bool isBiddedNow = false;
  Timer? bidTimer;
  final debouncer = DeBouncer(milliseconds: 1000);
  onPlaceBid() async {
    setLoading(true);

    try {
      // Quick validation checks
      if (orderModel.biddingAmount == null ||
          double.parse(orderModel.biddingAmount!.toStringAsFixed(0)) <
              double.parse(orderModel.systemGenratedFare!)) {
        setLoading(false);
        return;
      }

      if (currentUserBided) {
        setLoading(false);
        return;
      }

      currentUserBided = true;

      // Prepare bid data
      driverBid.phoneNumber =
          driverUserModel.countryCode! + driverUserModel.phoneNumber!;
      driverBid.timestamp = Timestamp.now();
      driverBid.bidAmount = double.parse(
          (orderModel.biddingAmount! <= 1 ? 1 : orderModel.biddingAmount!)
              .toStringAsFixed(0));
      driverBid.driverName = driverUserModel.fullName;

      // Stop timer and reset states
      timerController?.stop();
      timerController?.reset();
      _timer?.cancel();
      is30SecondTimerStarted = false;
      is5SecondTimerStarted = false;
      isOutBidSoundStarted = false;

      // Add bid to Firestore
      final success =
          await FireStoreUtils.addOrReplaceDriverBid(orderModel.id!, driverBid);

      if (!success) {
        setLoading(false);
        currentUserBided = false;
        return;
      }

      // Get updated order data in parallel with other operations
      final updatedOrderFuture = listenToDocument(orderModel.id!).first;

      // Start new timer and update states immediately
      listenTimer();
      isBidded = true;
      isBiddedNow = true;
      _startTimer();

      // Get the updated order data
      final updatedOrder = await updatedOrderFuture;

      // Update order model with new data
      orderModel.leastCurrentBid = updatedOrder.leastCurrentBid;
      orderModel.driverBidsList = updatedOrder.driverBidsList;
      orderModel.biddingAmount = updatedOrder.leastCurrentBid?.bidAmount;
      orderModel.currentBiddingAmount = double.parse(
          (updatedOrder.leastCurrentBid?.bidAmount ?? 0).toStringAsFixed(0));
      leastValue = updatedOrder.leastCurrentBid?.bidAmount ?? 0;
      showOutbidBoxBid = orderModel.biddingAmount;
      alreadyUserBided = orderModel.driverBidsList
              ?.any((e) => e.driverId == driverUserModel.id) ??
          false;

      // Reset currentUserBided after a delay
      Future.delayed(const Duration(seconds: 2), () {
        currentUserBided = false;
      });

      setLoading(false);
      update(['timer']);
      update();
    } catch (error) {
      debugPrint("Error in onPlaceBid: $error");
      setLoading(false);
      currentUserBided = false;
    }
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

  /*=====================================================================>
    FireBase Functions
  <======================================================================*/
  MyDriverUserModel driverUserModel = MyDriverUserModel();
  getDriverUser() async {
    try {
      driverUserModel = await FireStoreUtils.getCurrentDriver();
      bidingUserModel =
          await FireStoreUtils.getCustomer(orderModel.userId!) ?? UserModel();
      // _setDriverBidModel();
      update();
    } catch (error) {
      debugPrint("Error=======================>$error");
    }
  }

  // Get Drivers Bids List
  Stream<List<DriverBidsModel>> getDriversBidsList() {
    final result = FireStoreUtils.getDriversBidding(orderModel.id!);
    return result;
  }

  setDriversBidList(List<DriverBidsModel> data) {
    int existingIndex =
        data.indexWhere((bid) => bid.driverId == driverUserModel.id);
    if (existingIndex != -1) {
      // Remove the driverBid using arrayRemove
      existingDriverInListIndex = data[existingIndex];
      data.removeAt(existingIndex);
    }
    driversList = data;
    driversList.reversed;
  }

  // Close Order
  closeOrder() {
    FireStoreUtils.removeDriverBid(orderModel.id!).then((value) {
      if (value) {
        Future.delayed(Duration(milliseconds: 500), () {
          orderModel = NewOrderModel();
          driverBid.bidAmount = null;
          driversList.clear();
          existingDriverInListIndex = DriverBidsModel();
          isBidded = false;
          update();
        });
        cancelOrderUpdates();
        isBiddedNow = false;
        NotificationSound.stopNotificationSound();
        if (Get.currentRoute != RouterHelper.homeScreen) {
          debugPrint("Back Route closed Order: ${Get.currentRoute}");
          Get.offAllNamed(RouterHelper.homeScreen);
        }
        // final homeController = HomeController();
        // homeController.stopStreaming();
      }
    });
  }

  /*=====================================================================>
  Bidding timeer Controller
  <======================================================================*/
  AnimationController? timerController;

  listenTimer() {
    timerController?.addListener(
      () async {
        if (timeCountInSeconds() <= 0) {
          await NotificationSound.stopNotificationSound();
        }
        debugPrint("Called When in Listener");
        if ((orderModel.source == "whatsapp" ||
                orderModel.source == "telegram") &&
            orderModel.leastCurrentBid!.driverId == driverUserModel.id) {
          if (timeCountInSeconds() <= 0) {
            debugPrint("Called When time 0");
            debugPrint("Called When whatsapp");
            debouncer.run(() async {
              debugPrint("Called When debouncer");
              setLoading(true);
              await FireStoreUtils.updateOrder(orderModel.id ?? '', driverBid)
                  .then((value) async{
                debugPrint("Called When updateOrder");
                orderModel.driverId = driverBid.driverId;
                orderModel.status = StaticStrings.inProgress;
                orderModel.selectedDriver = driverBid;
                orderModel.finalRate = driverBid.bidAmount?.toString();
                if (value) {
                  if (Get.currentRoute != RouterHelper.celebrationScreen) {
                    await FireStoreUtils.updateDriverIsDriving(true);
                    setLoading(false);
                    Get.offAllNamed(RouterHelper.celebrationScreen,
                        arguments: LiveTrackingScreenNavigationModel(
                          orderModel: orderModel,
                          driverUserModel: driverUserModel,
                          bidingUserModel: bidingUserModel,
                        ));
                  } else {
                    setLoading(true);
                  }
                } else {
                  setLoading(true);
                }
              });
              debugPrint("Time left : ${timeCountInSeconds()}");
            });
          }
        }
      },
    );
  }
}

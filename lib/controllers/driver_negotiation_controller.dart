import 'dart:async';
import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:driver/constant/collection_name.dart';
import 'package:driver/constant/send_notification.dart';
import 'package:driver/helper/api_urls.dart';
import 'package:driver/helper/debouncer.dart';
import 'package:driver/helper/local_db.dart';
import 'package:driver/helper/router_helper.dart';
import 'package:driver/models/custom_models/bidding_screen_navigation_model.dart';
import 'package:driver/models/custom_models/live_tracking_screen_navigation_model.dart';
import 'package:driver/models/driver_user_model.dart';
import 'package:driver/models/order_model/new_order_model.dart';
import 'package:driver/models/order_model/sub_model/driver_bid_model.dart';
import 'package:driver/models/order_model/sub_model/driver_views_model.dart';
import 'package:driver/models/user_model.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/fire_store_utils.dart';
import 'package:driver/utils/static_strings.dart';
import 'package:driver/views/screens/driver_negotiation_screen/components/quick_select_bottomsheet.dart';
import 'package:driver/views/widgets/loader_dialog.dart';
import 'package:driver/views/widgets/play_notifications.dart';
import 'package:driver/views/widgets/show_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DriverNegotiationController extends GetxController {
  Timer? _timer;
  final debouncer = DeBouncer(milliseconds: 1000);
  @override
  void onInit() {
    inInitScreen();
    super.onInit();
  }

  @override
  void dispose() {
    _timer!.cancel();
    debouncer.dispose();
    driverOfferSubscription?.cancel();
    super.dispose();
  }

  AnimationController? tempTimerController;
  inInitScreen() async {
    try {
      Future.delayed(Duration.zero, () => setLoading(true));
      await fetchArgumentalData().then((_) async {
        bidingUserModel =
            await FireStoreUtils.getCustomer(orderModel.userId!) ?? UserModel();
        await getDriverUser();
        if (orderModel.id != null) {
          selectedAmount = orderModel.offerRate ?? "0";
          initializeSugestedAmount();
          listenToOrderUpdates(orderModel.id!);
          listenTimer();
        }
        tempTimerController = timerController;
        addDriverView();
        _startTimer();
        setLoading(false);
      }).onError((error, s) {
        Future.delayed(Duration.zero, () => setLoading(false));
        debugPrint("Error : $e");
      });
    } catch (e) {
      Future.delayed(Duration.zero, () => setLoading(false));
      debugPrint("Error : $e");
    }
  }

  // add Driveer View
  addDriverView() async {
    try {
      DriverViewsModel driverView = DriverViewsModel(
          id: driverUserModel.id, image: driverUserModel.profilePic);
      await FireStoreUtils.addODriverView(orderModel.id ?? "", driverView);
    } catch (e) {
      debugPrint("Error : $e");
    }
  }

  // add Driveer View
  removeDriverView() async {
    try {
      await FireStoreUtils.removeODriverView(
          orderModel.id ?? "", driverUserModel.id ?? "");
    } catch (e) {
      debugPrint("Error : $e");
    }
  }

  // Suggested Amount
  GlobalKey<FormState> quickSelectFormKey = GlobalKey<FormState>();
  TextEditingController quickSelectController = TextEditingController();

  openAmountDialog() {
    quickSelectController.text =
        double.parse(selectedAmount).toInt().toString();
    update();
    showQuickSelectBottomsheet();
  }

  onQuickSelectBottomSheeetClose() {
    selectedAmount = quickSelectController.text;
    update();
    Get.back();
  }

  bool checkEnteredAmount() {
    if (quickSelectController.text.isEmpty) {
      return false;
    } else if (int.parse(quickSelectController.text) <
        double.parse(orderModel.systemGenratedFare ?? "0").toInt()) {
      return false;
    } else {
      return true;
    }
  }

  String selectedAmount = "0";
  List<String> suggestedAmount = [];
  void initializeSugestedAmount() {
    suggestedAmount.clear();

    int providedAmount = double.parse(selectedAmount).toInt();
    int minAllowedAmount = double.parse(orderModel.systemGenratedFare!).toInt();

    List<int> variations = [
      providedAmount - 100,
      providedAmount - 50,
      providedAmount + 50,
      providedAmount + 100,
      providedAmount + 150,
    ];

    // Ensure no negative values are added
    suggestedAmount.addAll(variations
        .where((amount) => amount >= minAllowedAmount)
        .map((e) => e.toString()));

    debugPrint("Suggested Amounnt: $suggestedAmount");

    Future.delayed(Duration.zero, () => update());
  }

  setSelectedAmount(String value) {
    quickSelectController.text = value;
    update();
  }

  // Minus
  minusAmount() {
    // int amount = int.parse(selectedAmount);
    int alteredAmount = (double.parse(selectedAmount).toInt() - 10);
    if (alteredAmount >= double.parse(orderModel.systemGenratedFare!).toInt()) {
      selectedAmount = alteredAmount.toString();
    } else {
      debouncer.run(() => showToast(
          "${Constants.amountCannotBeLessThen.tr} ${double.parse(selectedAmount).toInt()}"));
    }
    update();
  }

  // Plus
  addAmount() {
    selectedAmount = (double.parse(selectedAmount).toInt() + 10).toString();
    update();
  }

  // volume

  // on volume icon tap
  onVolumeTap() async {
    Constants.isVolumeOn = !Constants.isVolumeOn;
    await LocalDb.storeVolumeOnOffValue(Constants.isVolumeOn);
    update();
  }

  Future fetchArgumentalData() async {
    // Fetch the arguments passed via Get.offAllNamed
    if (Get.arguments is BiddingScreenNavigationModel) {
      BiddingScreenNavigationModel args =
          Get.arguments as BiddingScreenNavigationModel;
      // Extract and store the arguments
      orderModel = args.orderModel;
      driverBid = args.driverBid;
      latitude = args.latitude;
      longitude = args.longitude;
      driverUserModel = args.driverUserModel;
      await getReachTimeDuration();
      if (orderModel.isDriverOffer == false) {
        driverBid.customerBidAmount = double.parse(orderModel.offerRate ?? "0");
      }
      driverBid.bidAmount = orderModel.biddingAmount;
      driverBid.distance = distance;
      driverBid.reachTime = reachTimeDuration;
      driverBid.serviceType = await getServiceType();
    }
  }

  void _startTimer() {
    listenToSelectedDriver();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (orderModel.totalTime! > 0) {
        orderModel.totalTime = orderModel.totalTime! - 1;
      } else {
        _timer?.cancel();
      }
      update(['timer']);
    });
  }

  String getAcceptRideAmount() {
    return (driverBid.customerBidAmount ?? 0).toString();
  }

  DriverBidsModel driverBid = DriverBidsModel();
  double? latitude;
  double? longitude;

  // List<DriverBidsModel> driversList = [];
  NewOrderModel orderModel = NewOrderModel();
  UserModel bidingUserModel = UserModel();
  MyDriverUserModel driverUserModel = MyDriverUserModel();

  /*=====================================================================>
    Accept Offer
  <======================================================================*/
  void acceptCustomerOffer() async {
    setLoading(true);
    timerController?.stop();
    try {
      FireStoreUtils.acceptCustomerOffer(orderModel.id!, driverBid)
          .then((value) async {
        if (value) {
          bool? isCurrentUser =
              await FireStoreUtils.isSelectedDriver(orderModel.id!);
          if (isCurrentUser == true) {
            orderModel = await FireStoreUtils.getNewOrder(orderModel.id!);
            bidingUserModel =
                await FireStoreUtils.getCustomer(orderModel.userId ?? "") ??
                    UserModel();
            if (orderModel.status == StaticStrings.cancelledText) {
              FireStoreUtils.resumeOrderStatusListner();
              debugPrint("Back Route isCurrentUser true: ${Get.currentRoute}");
              setLoading(false);
              if (Get.currentRoute != RouterHelper.homeScreen) {
                Get.offAllNamed(RouterHelper.homeScreen);
              }
            } else {
              await notificationOnRideAcceptOrAssign(
                  bidingUserModel.fcmToken ?? "");
              if (Get.currentRoute != RouterHelper.liveLocationTrackingScreen) {
                await FireStoreUtils.updateDriverIsDriving(true);
                setLoading(false);
                Get.offAllNamed(RouterHelper.liveLocationTrackingScreen,
                    arguments: LiveTrackingScreenNavigationModel(
                      orderModel: orderModel,
                      driverUserModel: driverUserModel,
                      bidingUserModel: bidingUserModel,
                    ));
              } else {
                setLoading(false);
              }
            }
          } else {
            // Another Driveer Won the Offer
            setLoading(false);
            showToast(Constants.anotherDriverWonTheOffer.tr);
            if (Get.currentRoute != RouterHelper.homeScreen) {
              Get.offAllNamed(RouterHelper.homeScreen);
            }
          }
        } else {
          setLoading(false);
        }
      });
    } catch (e) {
      setLoading(false);
      debugPrint("Error Submiting Offer : $e");
    }
  }

  /*=====================================================================>
    Submit Offer
  <======================================================================*/
  String reachTimeDuration = "0 Min";
  String distance = "0 KM";
  bool isDriverSubmittedOffer = false;
  void submitOffer() async {
    setLoading(true);
    timerController?.stop();
    try {
      await getReachTimeDuration();
      driverBid.bidAmount = double.parse(selectedAmount);
      if (driverBid.isCustomerBidding == true) {
        orderModel.isDriverOffer = false;
      }
      driverBid.isCustomerBidding = false;
      driverBid.timestamp = Timestamp.now();
      driverBid.distance = distance;
      driverBid.reachTime = reachTimeDuration;
      driverBid.serviceType = await getServiceType();
      bool isOffered = await FireStoreUtils.addOrReplaceDriverOffer(
          orderModel.id!, driverBid);
      if (isOffered) {
        isDriverSubmittedOffer = false;
        _timer?.cancel();
        timerController?.reset();
        initializeSugestedAmount();
        listenTimer();
        _startTimer();
        update();
        debouncer.run(() => listenDriverOffer());
        update();
      } else {
        setLoading(false);
        showToast("Failed to submit the offer. Please try again.");
      }
    } catch (e) {
      setLoading(false);
      debugPrint("Error Submiting Offer : $e");
      showToast("An error occurred while submitting the offer.");
    }
  }

  getReachTimeDuration() async {
    try {
      String destination =
          "destinations=${orderModel.sourceLocationLAtLng!.latitude},${orderModel.sourceLocationLAtLng!.longitude}";
      String source =
          "&origins=${driverUserModel.location!.latitude},${driverUserModel.location!.longitude}";
      String distanceUrl =
          "${ApiUrl.distanceMatrix}$destination$source&key=${Constants.mapAPIKey}";
      Dio dio = Dio();
      var response = await dio.get(distanceUrl);
      if (response.statusCode == 200) {
        // Decode the response JSON
        var data = response.data;

        // Navigate to the duration text
        reachTimeDuration = data['rows'][0]['elements'][0]['duration']['text'];
        distance = data['rows'][0]['elements'][0]['distance']['text'];

        debugPrint("Duration: $reachTimeDuration");
      } else {
        reachTimeDuration = "0 Min";
        distance = "0 KM";
        debugPrint("Error: ${response.statusCode}");
      }
      debugPrint("Reesponce of ReachTimeDuration $response");
    } catch (e) {
      reachTimeDuration = "0 Min";
      distance = "0 KM";
      debugPrint("Error Getting ReachTimeDuration $e");
    }
  }

  Future<String> getServiceType() async {
    String service = "";
    try {
      service = await FireStoreUtils.getCurrentServiceName(
          driverUserModel.serviceId ?? "");
    } catch (e) {
      service = "";
      debugPrint("Error Getting Service $e");
    }
    return service;
  }

  /*=====================================================================>
    Listen if Driver is selected and if me or Someone Else
  <======================================================================*/
  listenToSelectedDriver() async {
    if (orderModel.id != null) {
      bool? isCurrentUser =
          await FireStoreUtils.isSelectedDriver(orderModel.id!);
      if (isCurrentUser == null) {
        listenToSelectedDriver();
      } else if (isCurrentUser == true) {
        orderModel = await FireStoreUtils.getNewOrder(orderModel.id!);
        bidingUserModel =
            await FireStoreUtils.getCustomer(orderModel.userId ?? "") ??
                UserModel();
        if (orderModel.status == StaticStrings.cancelledText) {
          FireStoreUtils.resumeOrderStatusListner();
          debugPrint("Back Route isCurrentUser true: ${Get.currentRoute}");
          if (Get.currentRoute != RouterHelper.homeScreen) {
            Get.offAllNamed(RouterHelper.homeScreen);
          }
        } else {
          await FireStoreUtils.updateDriverIsDriving(true);
          Get.offAllNamed(RouterHelper.liveLocationTrackingScreen,
              arguments: LiveTrackingScreenNavigationModel(
                orderModel: orderModel,
                driverUserModel: driverUserModel,
                bidingUserModel: bidingUserModel,
              ));
        }
      }
    }
  }

  /*=====================================================================>
    Listen Order update
  <======================================================================*/

  StreamSubscription<NewOrderModel>? subscription;
  void listenToOrderUpdates(String documentId) {
    subscription = listenToDocument(documentId).listen((updatedOrder) async {
      if (updatedOrder.status == StaticStrings.cancelledText ||
          (updatedOrder.status == StaticStrings.inProgress &&
              updatedOrder.driverId != driverUserModel.id)) {
        Future.delayed(Duration.zero, () => closeOrder());
      }

      final myBid = await getDriverBidsList(documentId);
      debugPrint("$myBid");
      orderModel.driverBidsList = [];
      orderModel.driverBidsList?.add(myBid);
      debugPrint(driverUserModel.id);
      if (orderModel.driverBidsList!
          .any((e) => e.driverId == driverUserModel.id)) {
      } else {
        if (isDriverSubmittedOffer == true) {
          closeOrder();
        }
      }
      if (orderModel.offerRate != updatedOrder.offerRate) {
        await FireStoreUtils.updateDriverOffer(
            orderModel.id!, double.parse(updatedOrder.offerRate ?? "0"));
        orderModel.offerRate = updatedOrder.offerRate;
        // listenDriverOffer(customerBiddingAmount: updatedOrder.offerRate);
        driverBid.customerBidAmount =
            double.parse(updatedOrder.offerRate ?? "0");
        if(Constants.isVolumeOn){
          NotificationSound.playNotificationSound();
        }
        selectedAmount = updatedOrder.offerRate ?? "0";
        initializeSugestedAmount();
      }
      // DriverBidsModel? ifMyBid = orderModel.driverBidsList?.firstWhereOrNull(
      //     (element) => element.driverId == driverUserModel.id);
      // if (ifMyBid != null) {
      //   driverBid = ifMyBid;
      // }
      if (orderModel.leastCurrentBid!.bidAmount !=
          updatedOrder.leastCurrentBid!.bidAmount) {
        orderModel.leastCurrentBid!.bidAmount =
            updatedOrder.leastCurrentBid!.bidAmount;
      }
      if (orderModel.leastCurrentBid!.updatedAt !=
          updatedOrder.leastCurrentBid!.updatedAt) {
        orderModel.leastCurrentBid!.updatedAt =
            updatedOrder.leastCurrentBid!.updatedAt;
        timerController ??= tempTimerController;
        timerController?.stop();
        timerController?.reset();
        timerController?.duration = Duration(seconds: timeCountInSeconds());
        timerController?.forward();
        if (isLoading == true) {
          setLoading(false);
        }
      }
      if (myBid.isCustomerBidding == true) {
        orderModel.isDriverOffer = false;
      }
      update();
    });
  }

  /*=====================================================================>
    Listen Driver Bid
  <======================================================================*/
  StreamSubscription<DriverBidsModel>? driverOfferSubscription;
  listenDriverOffer({String? customerBiddingAmount}) {
    if (orderModel.id != null) {
      driverOfferSubscription?.cancel();
      driverOfferSubscription = listenToDriverBid().listen((driverOffer) async {
        debugPrint("Driver Offer : ${driverOffer.driverId}");
        if (driverOffer.isBidCanceled == true) {
          driverOfferSubscription?.cancel();
          closeOrder(isDecline: true);
          showToast(Constants.offerDeclined.tr);
        } else if (driverOffer.isCustomerBidding == true) {
          driverBid = driverOffer;
          orderModel.isDriverOffer = false;
          if (customerBiddingAmount != null) {
            driverBid.customerBidAmount = double.parse(customerBiddingAmount);
          }
          update();
          listenTimer();

          // Play sound for new offer
          if (Constants.isVolumeOn) {
            NotificationSound.playNotificationSound();
          }
          // }
        } else if (orderModel.driverId != null) {
          driverOfferSubscription?.cancel(); // cancel previous subscription
        }
      });
    } else {
      driverOfferSubscription?.cancel();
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

  void cancelOrderUpdates() {
    subscription?.cancel();
    debugPrint("Subscription cancel");
  }

  void canceldriverSubscription() {
    driverOfferSubscription?.cancel();
    debugPrint("Driver Subscription cancel");
  }

  Future<DriverBidsModel> getDriverBidsList(String orderId) async {
    final bidsSnapshot = await FirebaseFirestore.instance
        .collection(CollectionName.orders)
        .doc(orderId)
        .collection(CollectionName.driverBidsList)
        .doc(driverUserModel.id)
        .get();
    final data = bidsSnapshot.data() ?? {};
    return DriverBidsModel.fromJson(data);
  }

  Future<DriverBidsModel> updateDriverBid(String offerRate) async {
    final bidsSnapshot = await FirebaseFirestore.instance
        .collection(CollectionName.orders)
        .doc(orderModel.id)
        .collection(CollectionName.driverBidsList)
        .doc(driverUserModel.id)
        .get();
    final data = bidsSnapshot.data() ?? {};
    return DriverBidsModel.fromJson(data);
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

  Stream<DriverBidsModel> listenToDriverBid() {
    return FirebaseFirestore.instance
        .collection(CollectionName.orders)
        .doc(orderModel.id) // Ensure this order ID is valid
        .collection(CollectionName.driverBidsList)
        .doc(
            driverUserModel.id) // Listen directly to this driver's bid document
        .snapshots()
        .map((snapshot) {
      if (snapshot.exists && snapshot.data() != null) {
        return DriverBidsModel.fromJson(snapshot.data()!);
      } else {
        debugPrint("Document does not exist");
        return DriverBidsModel();
      }
    });
  }

  /*=====================================================================>
    Close Order
  <======================================================================*/
  bool? isOrderClosed;
  closeOrder({bool isDecline = false}) {
    if (isOrderClosed == null) {
      isOrderClosed = true;
      if (orderModel.id != null) {
        if (isDecline) {
          setLoading(true);
        }
        FireStoreUtils.removeDriverBid(orderModel.id!).then((value) async {
          await removeDriverView();
          if (value) {
            driverOfferSubscription?.cancel();
            Future.delayed(Duration(milliseconds: 500), () {
              orderModel = NewOrderModel();
              driverBid.bidAmount = null;
              update();
            });
            cancelOrderUpdates();
            canceldriverSubscription();
            if (Get.currentRoute != RouterHelper.homeScreen) {
              if (isDecline) {
                setLoading(false);
              }
              debugPrint("Back Route closed Order: ${Get.currentRoute}");
              Get.offAllNamed(RouterHelper.homeScreen);
            }
          } else {
            if (isDecline) {
              setLoading(false);
            }
          }
        });
      } else {
        if (isDecline) {
          setLoading(false);
        }
      }
    }
  }

  /*=====================================================================>
  Bidding timeer Controller
  <======================================================================*/
  AnimationController? timerController;

  int timeCountInSeconds() {
    DateTime timer =
        (orderModel.leastCurrentBid?.updatedAt ?? Timestamp.now()).toDate();
    return (Constants.totalTimer -
                DateTime.now().difference(timer).inSeconds) <=
            0
        ? 0
        : Constants.totalTimer - DateTime.now().difference(timer).inSeconds > 30
            ? 30
            : Constants.totalTimer - DateTime.now().difference(timer).inSeconds;
  }

  listenTimer() {
    timerController?.addListener(
      () {
        debugPrint("Called When in Listener");

        if ((orderModel.source == "whatsapp" ||
            orderModel.source == "telegram")) {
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
                  if (Get.currentRoute != RouterHelper.liveLocationTrackingScreen) {
                    await FireStoreUtils.updateDriverIsDriving(true);
                    setLoading(false);
                    Get.offAllNamed(RouterHelper.liveLocationTrackingScreen,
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

  DeBouncer deBouncer = DeBouncer(milliseconds: 500);

  // Send Notification to Rider while Accept the ride
  notificationOnRideAcceptOrAssign(String fcmToken) {
    debugPrint("TOKEN :$fcmToken");
    deBouncer.run(() async => await SendNotification.sendOneNotification(
        token: fcmToken,
        title: Constants.rideAssigned,
        body:
            '${Constants.car}: ${driverBid.carDetail?.name},\n${Constants.licensePlate}: ${driverBid.carDetail?.registrationNumber},\n${Constants.eTA}: $reachTimeDuration'
                .tr,
        payload: {}));
  }
}

import 'dart:async';
import 'dart:io';
import 'dart:math';
// import 'package:camera/camera.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:driver/constant/collection_name.dart';
import 'package:driver/constant/send_notification.dart';
import 'package:driver/helper/api_urls.dart';
import 'package:driver/helper/check_permissions.dart';
import 'package:driver/helper/connection_checker.dart';
import 'package:driver/helper/geo_flutterfire/geoflutterfire.dart';
import 'package:driver/helper/local_db.dart';
import 'package:driver/helper/router_helper.dart';
import 'package:driver/models/custom_models/bidding_screen_navigation_model.dart';
import 'package:driver/models/custom_models/live_tracking_screen_navigation_model.dart';
import 'package:driver/models/driver_user_model.dart';
import 'package:driver/models/order/location_lat_lng.dart';
import 'package:driver/models/order/positions.dart';
import 'package:driver/models/geo_flutterfire/point.dart';
import 'package:driver/models/order_model/new_order_model.dart';
import 'package:driver/models/order_model/sub_model/car_model.dart';
import 'package:driver/models/order_model/sub_model/driver_bid_model.dart';
import 'package:driver/models/user_model.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/date_and_time_formate.dart';
import 'package:driver/utils/dimension.dart';
import 'package:driver/utils/fire_store_utils.dart';
import 'package:driver/utils/static_strings.dart';
import 'package:driver/views/screens/home_screen/components/document_verification_popup.dart';
import 'package:driver/views/screens/home_screen/components/top_up_ride_bottomsheet.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/loader_dialog.dart';
import 'package:driver/views/widgets/open_setting_popup.dart';
import 'package:driver/views/widgets/play_notifications.dart';
import 'package:driver/views/widgets/show_toast.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:permission_handler/permission_handler.dart';
// import 'package:video_compress/video_compress.dart';

class HomeController extends GetxController {
  GlobalKey<ScaffoldState> homeScaffoldKey = GlobalKey<ScaffoldState>();
  double minimumWalletAmount = 50.0;
  double todaysEarnings = 0.0;
  // bool showStartRideButtton = false;

  // Timer? timer;
  @override
  onInit() {
    initializeValue();
    super.onInit();
  }

  @override
  void dispose() {
    Future.delayed(
        Duration.zero, () async => await FireStoreUtils.closeOrderStream());
    orderModel = NewOrderModel();
    ordersList.clear();
    // driversList.clear();
    super.dispose();
  }

  initializeValue() {
    Future.delayed(Duration.zero, () async {
      await checkPermissions();
    });
  }

  getTodaysEarnings() async {
    todaysEarnings = await FireStoreUtils.getTodayEarnings();
    update();
  }

  getServiceList() async {
    if (Constants.validServicesList.isEmpty) {
      final servicesList = await FireStoreUtils.getService();
      Constants.validServicesList.clear();
      int? driverRank = servicesList
          .firstWhereOrNull(
              (service) => service.id == driverUserModel.serviceId)
          ?.rank;

      if (driverRank != null) {
        // Add services to validServicesList based on rank
        Constants.validServicesList.addAll(servicesList
            .where((s) => s.rank != null && s.rank! <= driverRank)
            .map((s) => (s.id ?? "")));
      }
    }
  }

  checkPermissions() async {
    setLoading(true);
    final hasInternet = await checkInternet(() => checkPermissions());
    if (!hasInternet) {
      setLoading(false);
      return;
    }

    try {
      await getDriverUser().then((_) async {
        await getServiceList();
        await getTodaysEarnings();
        await CheckPermissions.checkLocationPermission()
            .then((isLocationEnabled) async {
          if (isLocationEnabled) {
            await getCurrentCameraPosition()
                .then((_) async => await updateDriver());
            await checkActiveOrder();
          } else {
            await CheckPermissions.reqNotificationPermission()
                .then((isLocationReqEnabled) async {
              if (isLocationReqEnabled) {
                await getCurrentCameraPosition()
                    .then((_) async => await updateDriver());
                await checkActiveOrder();
              } else {
                await updateDriverStatus(false);
                setLoading(false);
                CheckPermissions.gotoSetting(
                    description: Constants
                        .allowNotificationPermissionsToGetTheNotificationAboutPaymentAndRides);
              }
            });
          }
        });
        if (driverUserModel.isOnline == true) {
          await checkDriverAdminCommission();
          if ((driverUserModel.driverSubscription?.id ??
                  CollectionName.adminCommission) ==
              CollectionName.adminCommission) {
            startStreaming();
          } else {
            if (DateAndTimeFormate.hasSubscriptionTimePassed(
                    driverUserModel.driverSubscription!.endSubscriptionDate) ==
                false) {
              startStreaming();
            }
          }
        }
        update();
        setLoading(false);
      });
    } catch (e) {
      setLoading(false);
      debugPrint('Error: $e');
    }
  }

  startStreaming() {
    // if (FireStoreUtils.getOrderRequestController == null ||
    //     FireStoreUtils.getOrderRequestController!.isClosed) {
    //   debugPrint('Creating new StreamController');
    FireStoreUtils.getOrderRequestController =
        StreamController<List<NewOrderModel>>.broadcast();
    // getOrdersList();
    // } else {
    //   debugPrint('StreamController already exists');
    // }
  }

  late LatLng sourceLocation;
  GoogleMapController? locationTrackingMapController;
  void setMapInitialData() {
    HomeController homeController = Get.find<HomeController>();

    sourceLocation = LatLng(
      homeController.driverUserModel.location!.latitude ?? 0.0,
      homeController.driverUserModel.location!.longitude ?? 0.0,
    );
  }

  // Check If Active Order is Present
  checkActiveOrder() async {
    NewOrderModel orderModel = await FireStoreUtils.checkDriverActiveRide();
    if (orderModel.driverId != null) {
      driverUserModel = await FireStoreUtils.getCurrentDriver();

      UserModel biddingUserModel =
          await FireStoreUtils.getCustomer(orderModel.userId!) ?? UserModel();

      if (Get.currentRoute != RouterHelper.liveLocationTrackingScreen) {
        await FireStoreUtils.updateDriverIsDriving(true);
        Get.offAllNamed(RouterHelper.liveLocationTrackingScreen,
            arguments: LiveTrackingScreenNavigationModel(
              orderModel: orderModel,
              driverUserModel: driverUserModel,
              bidingUserModel: biddingUserModel,
            ));
      }
    }
  }

  // on Side Menu Open
  onSideMenuTap() async {
    if (homeScaffoldKey.currentState!.isDrawerOpen) {
      homeScaffoldKey.currentState!.closeDrawer();
    } else {
      homeScaffoldKey.currentState!.openDrawer();
    }
    debugPrint("Side Menu");
  }

  // on volume icon tap
  onVolumeTap() async {
    Constants.isVolumeOn = !Constants.isVolumeOn;
    await LocalDb.storeVolumeOnOffValue(Constants.isVolumeOn);
    update();
  }

  // Update Driver when subscription plan is expired
  Future checkDriverAdminCommission() async {
    if (DateAndTimeFormate.hasSubscriptionTimePassed(
        driverUserModel.driverSubscription!.endSubscriptionDate)) {
      await FireStoreUtils.updateDriverSubscription(null).then((value) {
        if (value == true) {
          driverUserModel.driverSubscription =
              DriverSubscriptionModel(id: CollectionName.adminCommission);
          Constants.driverSubscriptionModel =
              driverUserModel.driverSubscription ?? DriverSubscriptionModel();
        }
      });
    }
  }

  // While Rider is Online/ Offline for Rides

  setIsOnline() async {
    setLoading(true);
    if (driverUserModel.isDocumnetVerified == true) {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.always ||
          permission == LocationPermission.whileInUse) {
        Position latLangValue = await Geolocator.getCurrentPosition();
        latitude = latLangValue.latitude;
        longitude = latLangValue.longitude;
        double amount = double.tryParse(driverUserModel.walletAmount ?? '0')!;
        await getDriverUser();
        await checkDriverAdminCommission();
        if ((driverUserModel.driverSubscription?.id ??
                CollectionName.adminCommission) ==
            CollectionName.adminCommission) {
          if (amount < minimumWalletAmount) {
            setLoading(false);
            showTopUpRideBottomSheet();
          } else {
            setLoading(false);
            await updateDriverStatus(true);
          }
        } else {
          setLoading(false);
          await updateDriverStatus(true);
        }

        update();
      } else {
        setLoading(false);
        openSettingPopup(
            description: Constants
                .allowYourCurrentLocationPermissionToAcceessTheFeaturesOnMap,
            onTap: () {
              Get.back();
              openAppSettings();
            });
      }
    } else {
      setLoading(false);
      documentVerificationPopup();
    }
  }

  setIsOffline() async {
    await updateDriverStatus(false).then((value) {
      ordersList.clear();
      FireStoreUtils.closeOrderStream();
    });
  }

  setIsOfflineForPermission() async {
    await updateDriverStatusForPermission(false).then((value) {
      ordersList.clear();
      FireStoreUtils.closeOrderStream();
    });
  }

  Stream<String> statusStream() async* {
    yield Constants.searchingForOrdersNearby; // Emit "start" immediately
    await Future.delayed(Duration(minutes: 1));
    yield Constants.lookingInaWiderArea; // Emit "continue" after 1 minute
    await Future.delayed(Duration(minutes: 2));
    yield Constants
        .holdOnRideRequestsWillBeShownHere; // Emit "end" after 2 more minutes
  }

  /*=====================================================================>
  Start and Remove Driver waiting timer
  <======================================================================*/

  String timeFormate(int minutes, int seconds) {
    String sec = seconds < 10 ? "0$seconds" : seconds.toString();
    String min = minutes < 10 ? "0$minutes" : minutes.toString();
    return '$min:$sec';
  }

  // Listen Order Status
  void listenForOrderStatus() async {
    FireStoreUtils.listenForOrderStatus(orderModel.id!);
    update();
  }

  /*=====================================================================>
  Google Map
  <======================================================================*/
  //User Location Controller
  Completer<GoogleMapController> googleMapController =
      Completer<GoogleMapController>();

  double height = 0;
  double width = 0;
  double? latitude;
  double? longitude;

  Future getCurrentCameraPosition() async {
    Position latLang = await Geolocator.getCurrentPosition();
    GeoFirePoint position = Geoflutterfire()
        .point(latitude: latLang.latitude, longitude: latLang.longitude);
    Positions geoPositions =
        Positions(geoPoint: position.geoPoint, geohash: position.hash);
    latitude = latLang.latitude;
    longitude = latLang.longitude;
    driverUserModel.position = geoPositions;
    driverUserModel.location = LocationLatLng(
        latitude: latLang.latitude, longitude: latLang.longitude);
    update();
  }

  currentLocationCameraPosition() {
    return CameraPosition(
      target: LatLng(latitude!, longitude!),
      zoom: 15.0,
    );
  }

  GoogleMapController? mapController;
  initGoogleController(GoogleMapController firstController) async {
    mapController = firstController;
    update();
  }

  // Map Loading
  int mapLoadinSec = 1000;
  bool isMapLoaded = false;
  setMapLoaded(bool value) {
    isMapLoaded = value;
    update();
  }

  // Map padding
  setPadding() {
    if (Platform.isAndroid) {
      height = screenHeight * 0.88;
    } else if (Platform.isIOS) {
      height = 70.h;
    }
    width = 10.h;
    update();
  }

  EdgeInsets getPadding() {
    return Platform.isAndroid
        ? EdgeInsets.only(top: height, right: width)
        : Platform.isIOS
            ? EdgeInsets.only(bottom: height, right: width)
            : EdgeInsets.zero;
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
  Future<void> getDriverUser() async {
    try {
      driverUserModel = await FireStoreUtils.getCurrentDriver();
      if ((driverUserModel.driverSubscription?.id ??
              CollectionName.adminCommission) ==
          CollectionName.adminCommission) {
        double amount = double.tryParse(driverUserModel.walletAmount!)!;
        if (amount < minimumWalletAmount) {
          await FireStoreUtils.updateDriverStatus(false);
          final driverModel = await FireStoreUtils.getCurrentDriver();
          if (driverModel.email != null) {
            driverUserModel = driverModel;
          }
        }
      }
      Constants.driverPic = driverUserModel.profilePic ?? "";
      Constants.isDriverDocumentVerified =
          driverUserModel.isDocumnetVerified ?? false;
      Constants.driverFirstName =
          driverUserModel.firstName ?? Constants.anonymous.tr;
      Constants.driverFullName =
          driverUserModel.fullName ?? Constants.anonymous.tr;
      Constants.driverReviewsCount =
          (driverUserModel.reviewsCount ?? 0).toString();
      Constants.driverReviewsSum =
          (driverUserModel.reviewsSum ?? 0.0).toString();
      Constants.driverSubscriptionModel =
          driverUserModel.driverSubscription ?? DriverSubscriptionModel();
      _setDriverBidModel();
      update();
    } catch (error) {
      debugPrint("Error=======================>$error");
    }
  }

  updateDriver() async {
    try {
      await FireStoreUtils.updateDriverUser(driverUserModel).then((value) {
        if (value) {
          _setDriverBidModel();
        }
      });
      update();
    } catch (error) {
      debugPrint("Error=======================>$error");
    }
  }

  Future<bool> updateDriverStatus(bool isOnline) async {
    bool isUpdate = false;
    setLoading(true);
    final hasInternet = await checkInternet(() => updateDriver());
    if (!hasInternet) {
      setLoading(false);
      return isUpdate;
    }
    try {
      isUpdate = await FireStoreUtils.updateDriverStatus(isOnline);
      final driverModel = await FireStoreUtils.getCurrentDriver();
      if (driverModel.email != null) {
        driverUserModel = driverModel;
      }
      setLoading(false);
      update();
    } catch (error) {
      setLoading(false);
      debugPrint("Error=======================>$error");
    }
    return isUpdate;
  }

  Future<bool> updateDriverStatusForPermission(bool isOnline) async {
    bool isUpdate = false;
    try {
      isUpdate = await FireStoreUtils.updateDriverStatus(isOnline);
      final driverModel = await FireStoreUtils.getCurrentDriver();
      if (driverModel.email != null) {
        driverUserModel = driverModel;
      }
      update();
    } catch (error) {
      debugPrint("Error=======================>$error");
    }
    return isUpdate;
  }

  DriverBidsModel driverBid = DriverBidsModel();

  _setDriverBidModel() {
    driverBid = DriverBidsModel(
      driverId: driverUserModel.id,
      driverName: driverUserModel.fullName,
      phoneNumber: driverUserModel.countryCode! + driverUserModel.phoneNumber!,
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

  addBidAmount(NewOrderModel order, int index) {
    if ((order.biddingAmount! + 1) >= order.leastCurrentBid!.bidAmount!) {
      return;
    } else {
      order.biddingAmount = order.biddingAmount! + 1;
    }

    update(['order_${ordersList[index].id}']);
  }

  minusBidAmount(NewOrderModel order, int index) {
    if (order.biddingAmount! > double.parse(order.systemGenratedFare!)) {
      if (order.biddingAmount! >= order.leastCurrentBid!.bidAmount!) {
        order.biddingAmount = (order.leastCurrentBid!.bidAmount! - 1);
      } else {
        order.biddingAmount = order.biddingAmount! - 1;
      }
    }

    update(['order_${ordersList[index].id}']);
  }

  String getBidAmount(NewOrderModel order) {
    if (order.biddingAmount == null &&
        order.leastCurrentBid!.bidAmount == null) {
      return "";
    } else {
      order.biddingAmount ??= (order.leastCurrentBid!.bidAmount! - 1);
      return order.biddingAmount?.toStringAsFixed(0) ?? "";
    }
  }

  goToDriverNegotiationScreen(NewOrderModel order) {
    Get.offAllNamed(RouterHelper.driverNegotiationScreen,
        arguments: BiddingScreenNavigationModel(
          orderModel: order,
          driverBid: driverBid,
          latitude: latitude!,
          longitude: longitude!,
          isBidded: isBidded,
          driverUserModel: driverUserModel,
        ));
  }

  NewOrderModel orderModel = NewOrderModel();

  setNewOrderModel(NewOrderModel order) async {
    if (double.parse(order.offerRate!) != order.leastCurrentBid!.bidAmount) {
      order.currentBiddingAmount =
          double.parse(order.leastCurrentBid!.bidAmount!.toStringAsFixed(0));
    } else {
      order.currentBiddingAmount =
          double.parse(double.parse(order.offerRate!).toStringAsFixed(0));
    }
    setLoading(false);
    Get.offAllNamed(RouterHelper.biddingScreen,
        arguments: BiddingScreenNavigationModel(
          orderModel: order,
          driverBid: driverBid,
          latitude: latitude!,
          longitude: longitude!,
          isBidded: isBidded,
          driverUserModel: driverUserModel,
        ));
  }

  // OnBid From List
  onBidFromList(NewOrderModel order) async {
    setLoading(true);
    driverBid.timestamp = Timestamp.now();
    driverBid.bidAmount = order.biddingAmount;
    FireStoreUtils.closeOrderStream();
    order.leastCurrentBid!.bidAmount = driverBid.bidAmount;
    orderModel = order;
    orderModel.totalTime = orderModel.startTimer;
    isBidded = true;
    setNewOrderModel(order);
  }

  List<NewOrderModel> ordersList = [];

  // bool showRides = false;

// Orders
  Stream<List<NewOrderModel>> getOrdersList() {
    return FireStoreUtils.getNewOrders(
        latitude ?? 0, longitude ?? 0, selectedFIlter);
  }

  List<NewOrderModel> removeDuplicates(List<NewOrderModel> ordersList) {
    final uniqueOrders = <String, NewOrderModel>{};
    for (var order in ordersList) {
      if (order.id != null) {
        uniqueOrders[order.id!] = order;
      }
    }
    return uniqueOrders.values.toList();
  }

  removeOrderListValues() {
    if (ordersList.isNotEmpty) {
      ordersList.removeWhere((order) {
        final timeDiff = Constants.totalTimer -
            DateTime.now()
                .difference(order.leastCurrentBid!.updatedAt?.toDate() ??
                    DateTime.now())
                .inSeconds;
        return timeDiff < 0 || timeDiff > Constants.totalTimer;
      });
      Future.delayed(Duration.zero, () => update());
    }
  }

  setOrderListData(List<NewOrderModel> incomingList) {
    debugPrint('Incoming List Length: ${incomingList.length}');

    if (incomingList.isEmpty && ordersList.isNotEmpty) {
      ordersList.clear();
      Future.delayed(Duration(milliseconds: 1000), () => update());
    } else if (incomingList.length == 1 && ordersList.isEmpty) {
      final currentTime = DateTime.now();
      final validOrders = incomingList.where((newOrder) {
        final timeDifference = Constants.totalTimer -
            currentTime
                .difference(newOrder.leastCurrentBid!.updatedAt!.toDate())
                .inSeconds;

        return timeDifference >= 0 &&
            timeDifference <= Constants.totalTimer &&
            newOrder.status == StaticStrings.pendingText;
      }).toList();
      if (validOrders.isNotEmpty) {
        if (selectedFIlter == "") {
          ordersList.add(validOrders.first);
        } else if (validOrders.first.orderType == selectedFIlter) {
          ordersList.add(validOrders.first);
        }

        // Play sound for new orders
        if (Constants.isVolumeOn &&
            (selectedFIlter == "" ||
                validOrders.first.orderType == selectedFIlter)) {
          NotificationSound.playNotificationSound();
        }
      } else {
        Future.delayed(Duration.zero, () => update());
      }
    } else {
      // Step 1: Remove orders from ordersList that are not in incomingList
      Set<String?> incomingIds = incomingList.map((order) => order.id).toSet();
      ordersList.removeWhere((order) {
        final shouldRemove = !incomingIds.contains(order.id);
        if (shouldRemove) {
          Future.delayed(Duration.zero,
              () => update()); // Call update() after removing each order
        }
        return shouldRemove;
      });

      // Step 2: Filter valid orders from the incoming list
      final currentTime = DateTime.now();
      final validOrders = incomingList.where((newOrder) {
        final timeDifference = Constants.totalTimer -
            currentTime
                .difference(newOrder.leastCurrentBid!.updatedAt!.toDate())
                .inSeconds;

        return timeDifference >= 0 &&
            timeDifference <= Constants.totalTimer &&
            newOrder.status == StaticStrings.pendingText;
      }).toList();

      // Step 3: Update existing orders or add new ones
      for (var validOrder in validOrders) {
        final index =
            ordersList.indexWhere((order) => order.id == validOrder.id);

        if (index != -1) {
          // Update existing order if the bid amount or timestamp changed
          if (ordersList[index].leastCurrentBid!.bidAmount !=
                  validOrder.leastCurrentBid!.bidAmount ||
              ordersList[index].leastCurrentBid!.updatedAt !=
                  validOrder.leastCurrentBid!.updatedAt) {
            ordersList[index] = validOrder;
          }
        } else if (ordersList.length < 3) {
          // Add new orders only if there is space in the list
          if (selectedFIlter == "") {
            ordersList.add(validOrder);
          } else if (validOrder.orderType == selectedFIlter) {
            ordersList.add(validOrder);
          }

          // Play sound for new orders
          if (Constants.isVolumeOn &&
              (selectedFIlter == "" ||
                  validOrder.orderType == selectedFIlter)) {
            NotificationSound.playNotificationSound();
          }
        }
      }

      // Step 4: Ensure the list has a maximum of 3 orders
      if (ordersList.length > 3) {
        ordersList = ordersList.sublist(0, 3); // Keep only the first 3 orders
      }
    }
    debugPrint("Order List Length: ${ordersList.length}");
  }

  removeOrder(NewOrderModel order) {
    ordersList.remove(order);
    update(['order_list']);
  }

  bool isBidded = false;
  setIsBiddedFalse() {
    isBidded = false;
    update();
  }

  /*==========================================================================>
    Instant Functions
  <===========================================================================*/
  acceptInstantBid(NewOrderModel order) async {
    setLoading(true);
    final hasInternet = await checkInternet(() => acceptInstantBid(order));
    if (!hasInternet) {
      setLoading(false);
      return;
    }
    final biddingAmount =
        double.parse(order.offerRate ?? '0.0').toStringAsFixed(0);
    driverBid.timestamp = Timestamp.now();
    driverBid.bidAmount = double.parse(biddingAmount);

    try {
      await FireStoreUtils.acceptInstantRide(order.id!, driverBid)
          .then((value) async {
        if (value) {
          Future.delayed(Duration(seconds: 1), () async {
            bool? isDriverSelected =
                await FireStoreUtils.isSelectedDriver(order.id!);
            if (isDriverSelected == true) {
              final currentOrder = await FireStoreUtils.getNewOrder(order.id!);
              final bidingUserModel =
                  await FireStoreUtils.getCustomer(currentOrder.userId ?? "") ??
                      UserModel();
              if (currentOrder.status == StaticStrings.inProgress) {
                await notificationOnRideAcceptOrAssign(
                    bidingUserModel.fcmToken ?? "");
                await FireStoreUtils.updateDriverIsDriving(true);
                setLoading(false);
                Get.offAllNamed(RouterHelper.liveLocationTrackingScreen,
                    arguments: LiveTrackingScreenNavigationModel(
                      orderModel: currentOrder,
                      driverUserModel: driverUserModel,
                      bidingUserModel: bidingUserModel,
                    ));
              } else if (orderModel.status == StaticStrings.cancelledText) {
                setLoading(false);
                showToast(Constants.orderHasBeenCanceledByTheCustomer.tr);
              }
            } else {
              setLoading(false);
              showToast(Constants.anotherDriverWonTheBid.tr, isError: 0);
            }
          });
        } else {
          setLoading(false);
        }
      });
    } catch (error) {
      setLoading(false);
      debugPrint("Error : $error");
    }
  }

  // Order Filter
  List<String> orderFilter = [
    Constants.automaticText,
    Constants.instantText,
    Constants.flexText,
  ];
  String selectedFIlter = "";
  setSelectedFilter(String value) {
    if (selectedFIlter == value) {
      selectedFIlter = "";
    } else {
      selectedFIlter = value;
    }
    update(['order_list']);
    Get.back();
  }

  resetSelectedFilter() {
    selectedFIlter = "";
    update(['order_list']);
    Get.back();
  }

  // Send Notification to Rider while Accept the ride
  notificationOnRideAcceptOrAssign(String fcmToken) async {
    String eta = await getReachTimeDuration();
    debugPrint("TOKEN :$fcmToken");
    await SendNotification.sendOneNotification(
        token: fcmToken,
        title: Constants.rideAssigned,
        body:
            '${Constants.car}: ${driverBid.carDetail?.name},\n${Constants.licensePlate}: ${driverBid.carDetail?.registrationNumber},\n${Constants.eTA}: $eta'
                .tr,
        payload: {});
  }

  getReachTimeDuration() async {
    String reachTimeDuration = "";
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

        debugPrint("Duration: $reachTimeDuration");
      } else {
        reachTimeDuration = "0 Min";
        debugPrint("Error: ${response.statusCode}");
      }
      debugPrint("Reesponce of ReachTimeDuration $response");
    } catch (e) {
      reachTimeDuration = "0 Min";
      debugPrint("Error Getting ReachTimeDuration $e");
    }
    return reachTimeDuration;
  }

  String getUserDistanceFromDriver(
      LocationLatLng userLocation, String distanceType) {
    const double earthRadius = 6371000;
    double lat1 =
        driverUserModel.location!.latitude! * (3.141592653589793 / 180);
    double lon1 =
        driverUserModel.location!.longitude! * (3.141592653589793 / 180);
    double lat2 = userLocation.latitude! * (3.141592653589793 / 180);
    double lon2 = userLocation.longitude! * (3.141592653589793 / 180);
    double dlat = lat2 - lat1;
    double dlon = lon2 - lon1;
    double a = sin(dlat / 2) * sin(dlat / 2) +
        cos(lat1) * cos(lat2) * sin(dlon / 2) * sin(dlon / 2);

    double c = 2 * atan2(sqrt(a), sqrt(1 - a));

    double distanceInMeters = earthRadius * c;
    if (distanceType == "Km") {
      return "${(distanceInMeters / 1000).toStringAsFixed(2)} $distanceType";
    } else {
      return "$distanceInMeters $distanceType";
    }
  }
}

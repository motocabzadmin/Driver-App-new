import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:driver/helper/connection_checker.dart';
import 'package:driver/models/driver_user_model.dart';
import 'package:driver/models/user_model.dart';
import 'package:driver/models/order_model/new_order_model.dart';
import 'package:driver/models/review_customer_model.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/fire_store_utils.dart';
import 'package:driver/utils/static_strings.dart';
import 'package:driver/views/widgets/loader_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MyRideController extends GetxController {
  @override
  onInit() {
    Future.delayed(Duration.zero, () => getUserRideOrders());
    super.onInit();
  }

  // Map Loading
  int mapLoadinSec = 1000;
  bool isMapLoaded = false;
  setMapLoaded(bool value) {
    isMapLoaded = value;
    update();
  }

  /*=======================================================================
  Scafold Key 
  ========================================================================*/

  GlobalKey<ScaffoldState> myRideScaffoldKey = GlobalKey<ScaffoldState>();

  // on Side Menu Open
  onSideMenuTap() async {
    if (myRideScaffoldKey.currentState!.isDrawerOpen) {
      myRideScaffoldKey.currentState!.closeDrawer();
    } else {
      myRideScaffoldKey.currentState!.openDrawer();
    }
    debugPrint("Side Menu");
  }

  /*=======================================================================
  Loading  
  ========================================================================*/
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
  Rides  
  ========================================================================*/
  List<NewOrderModel> cancelledRides = [];
  List<NewOrderModel> activeRides = [];
  List<NewOrderModel> completedRides = [];

  Future<void> getUserRideOrders() async {
    setLoading(true);
    final hasInternet = await checkInternet(() => getUserRideOrders());
    if (!hasInternet) {
      setLoading(false);
      return;
    }
    cancelledRides.clear();
    activeRides.clear();
    completedRides.clear();
    try {
      final orders = await FireStoreUtils.getMyOrders();
      debugPrint("${orders.length}");
      for (var doc in orders) {
        NewOrderModel order = NewOrderModel.fromJson(doc.data());

        // Separate orders based on the 'status' field
        if (order.status == StaticStrings.cancelledText) {
          cancelledRides.add(order);
        } else if (order.status == StaticStrings.completedText) {
          completedRides.add(order);
        } else if (order.status == StaticStrings.inProgress) {
          activeRides.add(order);
        }
      }
      // Sort the lists by 'createdDate', latest first
      cancelledRides.sort((a, b) => (b.createdDate ?? Timestamp(0, 0))
          .compareTo(a.createdDate ?? Timestamp(0, 0)));
      activeRides.sort((a, b) => (b.createdDate ?? Timestamp(0, 0))
          .compareTo(a.createdDate ?? Timestamp(0, 0)));
      completedRides.sort((a, b) => (b.createdDate ?? Timestamp(0, 0))
          .compareTo(a.createdDate ?? Timestamp(0, 0)));
      setLoading(false);
      update(); // Notify listeners to update the UI
    } catch (e) {
      setLoading(false);
      debugPrint("Error fetching Driver orders: $e");
    }
  }

  /*=======================================================================
  Get Active Order Detail
  ========================================================================*/
  MyDriverUserModel driverUserModel = MyDriverUserModel();
  UserModel biddingUserModel = UserModel();
  getActiveOrderDetail(String orderUserId) async {
    setLoading(true);
    try {
      driverUserModel = await FireStoreUtils.getCurrentDriver();
      biddingUserModel =
          await FireStoreUtils.getCustomer(orderUserId) ?? UserModel();
      setLoading(false);
    } catch (error) {
      debugPrint("Error : $error");
      setLoading(false);
    }
  }

  /*=======================================================================
  Selected Order  
  ========================================================================*/
  NewOrderModel selectedOrder = NewOrderModel();
  setSelectedOrder(NewOrderModel order) async {
    selectedOrder = order;
    await getUserFromOrder(order.userId ?? '', order.id ?? '');
    update();
  }

  resetSelectedOrder() {
    selectedOrder = NewOrderModel();
    polylineCoordinates = <LatLng>[];
    mapController = null;
    update();
  }

  /*=======================================================================
  Rating the passenger 
  ========================================================================*/
  double passengerRating = 0.0;
  setPassengerRating(double rating) {
    passengerRating = rating;
    update();
  }

  ReviewCustomerModel reviewCustomerModel = ReviewCustomerModel();

  getRating(String orderId) async {
    try {
      reviewCustomerModel = await FireStoreUtils.getReview(orderId);
      update();
      setLoading(false);
      Get.back();
    } catch (e) {
      setLoading(false);
      reviewCustomerModel = ReviewCustomerModel();
      debugPrint("Errorr===========>$e");
    }
  }

  TextEditingController commentController = TextEditingController();
  onRatingComplete() async {
    reviewCustomerModel = ReviewCustomerModel(
        id: selectedOrder.id,
        driverId: selectedOrder.driverId,
        customerId: selectedOrder.userId,
        rating: passengerRating,
        comment: commentController.text,
        reviewerName: Constants.driverFullName,
        date: Timestamp.now());

    setLoading(true);
    try {
      await FireStoreUtils.setReview(reviewCustomerModel);
      passengerRating = 0.0;
      update();
      setLoading(false);
      Get.back();
    } catch (e) {
      setLoading(false);
      debugPrint("Errorr===========>$e");
    }
  }

  /*=======================================================================
  User 
  ========================================================================*/
  UserModel orderUser = UserModel();
  Future<void> getUserFromOrder(String userId, String orderId) async {
    setLoading(true);
    final hasInternet =
        await checkInternet(() => getUserFromOrder(userId, orderId));
    if (!hasInternet) {
      setLoading(false);
      return;
    }
    commentController.clear();
    try {
      orderUser = await FireStoreUtils.getCustomer(userId) ?? UserModel();
      debugPrint("$orderUser");

      await getRating(orderId);

      setLoading(false);
      update(); // Notify listeners to update the UI
    } catch (e) {
      setLoading(false);
      debugPrint("Error fetching User from order: $e");
    }
  }

  /*=======================================================================
  Map 
  ========================================================================*/
  List<LatLng> polylineCoordinates = <LatLng>[];
  GoogleMapController? mapController;

  // String mapStyle = "[]";
  // getMapStyle() async {
  //   mapStyle = await AppColors.getMapStyle();
  //   update();
  // }

  Future<void> getpolylinePoints() async {
    if (selectedOrder.sourceLocationLAtLng == null ||
        selectedOrder.destinationLocationLAtLng == null) {
      debugPrint("Source or destination location is missing.");
      return;
    }

    debugPrint("Source: ${selectedOrder.sourceLocationLAtLng?.toJson()}");
    debugPrint(
        "Destination: ${selectedOrder.destinationLocationLAtLng?.toJson()}");

    try {
      PolylineRequest polylineRequest = PolylineRequest(
        origin: PointLatLng(
          selectedOrder.sourceLocationLAtLng?.latitude ?? 0.0,
          selectedOrder.sourceLocationLAtLng?.longitude ?? 0.0,
        ),
        destination: PointLatLng(
          selectedOrder.destinationLocationLAtLng?.latitude ?? 0.0,
          selectedOrder.destinationLocationLAtLng?.longitude ?? 0.0,
        ),
        mode: TravelMode.driving,
      );

      PolylineResult result = await PolylinePoints().getRouteBetweenCoordinates(
        request: polylineRequest,
        googleApiKey: Constants.mapAPIKey,
      );

      if (result.points.isNotEmpty) {
        polylineCoordinates.clear();
        for (var point in result.points) {
          polylineCoordinates.add(LatLng(point.latitude, point.longitude));
        }
        debugPrint("Polyline points fetched successfully.");
      } else {
        debugPrint("Failed to fetch polyline points: ${result.errorMessage}");
      }
    } catch (e) {
      debugPrint("Error fetching polyline points: $e");
    }

    // Notify listeners to update the map UI
    update(['map-trip-detail']);
  }
}

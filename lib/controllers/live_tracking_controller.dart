import 'dart:async';
import 'dart:math';

// import 'package:camera/camera.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:driver/constant/collection_name.dart';
import 'package:driver/helper/api_urls.dart';
import 'package:driver/helper/connection_checker.dart';
import 'package:driver/helper/local_db.dart';
import 'package:driver/helper/router_helper.dart';
import 'package:driver/models/custom_models/live_tracking_screen_navigation_model.dart';
import 'package:driver/models/driver_user_model.dart';
import 'package:driver/models/order/location_lat_lng.dart';
import 'package:driver/models/order_model/new_order_model.dart';
import 'package:driver/models/review_customer_model.dart';
import 'package:driver/models/user_model.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/currency_string.dart';
import 'package:driver/utils/fire_store_utils.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/utils/notification_service.dart';
import 'package:driver/utils/static_strings.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/loader_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';
import 'package:url_launcher/url_launcher.dart';

class LiveTrackingController extends GetxController {
  GlobalKey<ScaffoldState> liveTrackingScaffoldKey = GlobalKey<ScaffoldState>();
  NewOrderModel orderModel = NewOrderModel();
  UserModel bidingUserModel = UserModel();
  MyDriverUserModel driverUserModel = MyDriverUserModel();

  @override
  void onInit() {
    inInitScreen();
    super.onInit();
  }

  // on Side Menu Open
  onSideMenuTap() async {
    if (liveTrackingScaffoldKey.currentState!.isDrawerOpen) {
      liveTrackingScaffoldKey.currentState!.closeDrawer();
    } else {
      liveTrackingScaffoldKey.currentState!.openDrawer();
    }
    debugPrint("Side Menu");
  }

  resetLocalStorageData() async {
    bool volumeOnOffValue = await LocalDb.getVolumeOnOffValue;
    LocalDb.storeVolumeOnOffValue(volumeOnOffValue);
  }

  Future inInitScreen() async {
    if (Get.arguments is LiveTrackingScreenNavigationModel) {
      LiveTrackingScreenNavigationModel args =
          Get.arguments as LiveTrackingScreenNavigationModel;
      // Extract and store the arguments
      orderModel = args.orderModel;
      bidingUserModel = args.bidingUserModel;
      driverUserModel = args.driverUserModel;
    }

    listenForOrderStatus();
    myCurrentLocation = driverUserModel.location!;
    destinationLocation = LocationLatLng(
        latitude: orderModel.sourceLocationLAtLng!.latitude ?? 0,
        longitude: orderModel.sourceLocationLAtLng!.longitude ?? 0);
    polyLines = [];
    await getPolyline();
    await onLocationChange();
    setMapInitialData();
    await loadCustomMarker();
    getRideStartValue();
    await Future.delayed(Duration.zero, () => checkIfRiderIsNearBy());
  }

  getRideStartValue() async {
    bool rideValue = await LocalDb.getRideStartValue ?? false;
    if (rideValue) {
      onRideStart();
    }
  }

  // Listen Order Status
  void listenForOrderStatus() async {
    debugPrint("orderModel.id! ${orderModel.id.toString()}");
    if (orderModel.id != null) {
      FireStoreUtils.listenForOrderStatus(orderModel.id.toString());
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
  Google Map
  <======================================================================*/
  //User Location Controller
  Completer<GoogleMapController> googleMapController =
      Completer<GoogleMapController>();

  double height = 0;
  double width = 0;
  double? latitude;
  double? longitude;

  late LatLng sourceLocation;
  GoogleMapController? locationTrackingMapController;
  void setMapInitialData() {
    sourceLocation = LatLng(
      driverUserModel.location!.latitude ?? 0.0,
      driverUserModel.location!.longitude ?? 0.0,
    );
  }

  resetValue() {
    orderModel = NewOrderModel();
    bidingUserModel = UserModel();
    driverUserModel = MyDriverUserModel();
  }

  bool isDriverAtUserLocation = false;
  Location changeLocationValue = Location();
  StreamSubscription<LocationData>? locationSubscription;

  cancelSubscription() {
    locationSubscription!.cancel();
  }

  checkIfRiderIsNearBy() {
    if (orderModel.isRideStarted == null) {
      double distance = calculateDistance(
        LatLng(driverUserModel.location?.latitude ?? 0,
            driverUserModel.location?.longitude ?? 0),
        LatLng(orderModel.sourceLocationLAtLng?.latitude ?? 0,
            orderModel.sourceLocationLAtLng?.longitude ?? 0),
      );
      if (distance <= 500) {
        isDriverAtUserLocation = true;
        debugPrint("CheckIfRiderIsNearBy : True");
      } else {
        isDriverAtUserLocation = false;
        debugPrint("CheckIfRiderIsNearBy : False");
      }

      update();
    }
  }

  onLocationChange() {
    changeLocationValue.changeSettings(
      accuracy: LocationAccuracy.high,
      interval: 5000, //Milliseconds
      distanceFilter: 15, //Meters
    );
    locationSubscription = changeLocationValue.onLocationChanged
        .listen((LocationData currentLocation) async {
      driverUserModel.location!.latitude = currentLocation.latitude;
      driverUserModel.location!.longitude = currentLocation.longitude;
      markers[MarkerId("car")] = Marker(
        markerId: MarkerId("car"),
        position: LatLng(driverUserModel.location!.latitude ?? 0,
            driverUserModel.location!.longitude ?? 0),
        icon: carMarker ?? BitmapDescriptor.defaultMarker,
      );
      if (driverUserModel.location != null && orderModel.id != null) {
        FireStoreUtils.updateDriverLocation(
            orderId: orderModel.id!,
            location: LocationLatLng(
                latitude: driverUserModel.location?.latitude,
                longitude: driverUserModel.location?.longitude));
      }

      double distance = calculateDistance(
        LatLng(driverUserModel.location?.latitude ?? 0,
            driverUserModel.location?.longitude ?? 0),
        LatLng(destinationLocation?.latitude ?? 0,
            destinationLocation?.longitude ?? 0),
      );
      getDistanceMatrix();
      if (distance <= 500) {
        isDriverAtUserLocation = true;
        debugPrint("CheckIfRiderIsNearBy : in True");
      } else {
        isDriverAtUserLocation = false;
        debugPrint("CheckIfRiderIsNearBy : in False");
      }
      if (destinationLocation != null && myCurrentLocation != null) {
        await getPolyline();
      }
      if (polylineCoordinates.isNotEmpty) {
        updatePolylineOnLocationChange(LatLng(
            driverUserModel.location?.latitude ?? 0,
            driverUserModel.location?.longitude ?? 0));
      }
      update();
    });
  }

  void getDistanceMatrix() async {
    try {
      String destination =
          "destinations=${destinationLocation!.latitude},${destinationLocation!.longitude}";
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
        String? durationText =
            data['rows'][0]['elements'][0]['duration']['text'];

        await FireStoreUtils.updateDriverReachTimer(
            orderModel.id!, durationText ?? '');

        debugPrint("Duration: $durationText");
      } else {
        debugPrint("Error: ${response.statusCode}");
      }
      debugPrint("Reesponcee iof Distancre $response");
    } catch (e) {
      debugPrint("Error Getting Distance $e");
    }
  }

  LocationLatLng? myCurrentLocation;
  LocationLatLng? destinationLocation;

  BitmapDescriptor? currentLocationMarker;
  BitmapDescriptor? destinationMarker;
  BitmapDescriptor? carMarker;
  BitmapDescriptor? personMarker;
  BitmapDescriptor? destinationLocationMarker;
  Map<MarkerId, Marker> markers = {};

  Future<void> loadCustomMarker() async {
    currentLocationMarker = await BitmapDescriptor.asset(
        ImageConfiguration(), Images.iconCurrentLocationPng);
    destinationMarker = await BitmapDescriptor.asset(
        ImageConfiguration(), Images.iconUserLocationPng);
    carMarker = await BitmapDescriptor.asset(
        ImageConfiguration(), Images.iconCarMapPng,
        height: 45.w, width: 45.w);
    personMarker = await BitmapDescriptor.asset(
        ImageConfiguration(), Images.iconPersonPng,
        height: 55.h, width: 50.w);
    destinationLocationMarker = await BitmapDescriptor.asset(
        ImageConfiguration(), Images.iconDestinationLocation,
        height: 40.w, width: 40.w);
    markers[MarkerId("currentLocation")] = Marker(
      markerId: MarkerId("currentLocation"),
      position: LatLng(
          myCurrentLocation!.latitude ?? 0, myCurrentLocation!.longitude ?? 0),
      icon: currentLocationMarker ?? BitmapDescriptor.defaultMarker,
    );

    markers[MarkerId("person")] = Marker(
      markerId: MarkerId("person"),
      position: LatLng(orderModel.sourceLocationLAtLng!.latitude!,
          orderModel.sourceLocationLAtLng!.longitude!),
      icon: personMarker!,
    );

    markers[MarkerId("destination")] = Marker(
      markerId: MarkerId("destination"),
      position: LatLng(orderModel.sourceLocationLAtLng!.latitude!,
          orderModel.sourceLocationLAtLng!.longitude!),
      icon: destinationMarker!,
    );

    markers[MarkerId("car")] = Marker(
      markerId: MarkerId("car"),
      position: LatLng(driverUserModel.location!.latitude ?? 0,
          driverUserModel.location!.longitude ?? 0),
      icon: carMarker!,
    );

    update();
    debugPrint("Icon Update");
  }

  PolylinePoints polylinePoints = PolylinePoints();
  List<LatLng> polylineCoordinates = [];
  List<Polyline> polyLines = [];

  Future<List<LatLng>> fetchPolylineData(Map<String, dynamic> params) async {
    PolylinePoints polylinePoints = PolylinePoints();
    PointLatLng origin = params['origin'];
    PointLatLng destination = params['destination'];

    PolylineResult result = await polylinePoints.getRouteBetweenCoordinates(
      googleApiKey: Constants.mapAPIKey,
      request: PolylineRequest(
        origin: origin,
        destination: destination,
        mode: TravelMode.driving,
      ),
    );

    if (result.points.isNotEmpty) {
      return result.points
          .map((point) => LatLng(point.latitude, point.longitude))
          .toList();
    } else {
      throw Exception("Failed to fetch polyline data");
    }
  }

  Future<bool> getPolyline() async {
    try {
      // Prepare parameters
      Map<String, dynamic> params = {
        "origin": PointLatLng(
            myCurrentLocation!.latitude!, myCurrentLocation!.longitude!),
        "destination": PointLatLng(
            destinationLocation!.latitude!, destinationLocation!.longitude!),
      };

      // Run fetchPolylineData in the background
      List<LatLng> result =
          await fetchPolylineData(params); // Background thread

      polylineCoordinates = result; // Update polylineCoordinates
      createPolyline(polylineCoordinates); // Update polyline on map
      return true;
    } catch (e) {
      debugPrint("Error: $e");
      return false;
    }
  }

  Future<bool> onRideStart() async {
    destinationLocationMarker ??= await BitmapDescriptor.asset(
        ImageConfiguration(), Images.iconDestinationLocation,
        height: 40.w, width: 40.w);
    LocalDb.storeRideStartValue(true);

    polyLines = [];
    markers[MarkerId("destinationLocation")] = Marker(
      markerId: MarkerId("destinationLocation"),
      position: LatLng(orderModel.destinationLocationLAtLng!.latitude ?? 0,
          orderModel.destinationLocationLAtLng!.longitude ?? 0),
      icon: destinationLocationMarker!,
    );
    destinationLocation = LocationLatLng(
        latitude: orderModel.destinationLocationLAtLng!.latitude!,
        longitude: orderModel.destinationLocationLAtLng!.longitude!);
    markers.remove(MarkerId("person"));
    markers.remove(MarkerId("currentLocation"));
    markers.remove(MarkerId("destination"));
    update();
    return await getPolylineOnStartRide();
  }

  Future<bool> getPolylineOnStartRide() async {
    PolylineResult result = await polylinePoints.getRouteBetweenCoordinates(
      googleApiKey: Constants.mapAPIKey,
      request: PolylineRequest(
        origin: PointLatLng(
            myCurrentLocation!.latitude!, myCurrentLocation!.longitude!),
        destination: PointLatLng(
            destinationLocation!.latitude!, destinationLocation!.longitude!),
        mode: TravelMode.driving,
      ),
    );

    if (result.points.isNotEmpty) {
      polylineCoordinates = result.points
          .map((point) => LatLng(point.latitude, point.longitude))
          .toList();
      createPolyline(polylineCoordinates); // Create the initial polyline
      return true;
    } else {
      debugPrint("Failed to get polyline");
      return false;
    }
  }

  createPolyline(List<LatLng> points) {
    polyLines.add(Polyline(
      polylineId: PolylineId('route'),
      points: points,
      color: AppColors.isDarkMode() ? AppColors.greenPrimary : AppColors.black,
      width: 2,
    ));
    update();
  }

  addDotedLine() {
    if (polylineCoordinates.isNotEmpty) {
      if (polyLines
          .every((polyline) => polyline.polylineId.value != "dotted_line")) {
        LatLng driverLocation = LatLng(driverUserModel.location!.latitude!,
            driverUserModel.location!.longitude!);
        LatLng nearestRoadPoint =
            findNearestPoint(driverLocation, polylineCoordinates);
        polyLines.add(
          Polyline(
            polylineId: PolylineId("dotted_line"),
            color: AppColors.black,
            width: 5,
            patterns: [PatternItem.dash(20), PatternItem.gap(10)],
            points: [
              driverLocation,
              nearestRoadPoint,
            ],
          ),
        );
      }
    }
    update();
  }

  LatLng findNearestPoint(LatLng driverLocation, List<LatLng> polylinePoints) {
    LatLng nearestPoint = polylinePoints.first;
    double minDistance = double.infinity;

    for (LatLng point in polylinePoints) {
      double distance = _calculateDistance(driverLocation, point);
      if (distance < minDistance) {
        minDistance = distance;
        nearestPoint = point;
      }
    }

    return nearestPoint;
  }

// Haversine formula for accurate distance
  double _calculateDistance(LatLng p1, LatLng p2) {
    const double earthRadius = 6371000; // Earth radius in meters
    double lat1 = p1.latitude * pi / 180;
    double lat2 = p2.latitude * pi / 180;
    double dLat = lat2 - lat1;
    double dLng = (p2.longitude - p1.longitude) * pi / 180;

    double a = sin(dLat / 2) * sin(dLat / 2) +
        cos(lat1) * cos(lat2) * sin(dLng / 2) * sin(dLng / 2);
    double c = 2 * atan2(sqrt(a), sqrt(1 - a));

    return earthRadius * c; // Distance in meters
  }

  onCameraMove(CameraPosition position) => addDotedLine();

  void updatePolylineOnLocationChange(LatLng userLocation) {
    int closestIndex = findClosestPointIndex(polylineCoordinates, userLocation);
    List<LatLng> greyedOutCoordinates =
        polylineCoordinates.sublist(0, closestIndex + 1);
    List<LatLng> greenCoordinates = polylineCoordinates.sublist(closestIndex);
    polyLines.clear();
    polyLines.add(Polyline(
      polylineId: PolylineId('covered_route'),
      points: greyedOutCoordinates,
      color: AppColors.greyQuaternary,
      width: 2,
    ));
    polyLines.add(Polyline(
      polylineId: PolylineId('remaining_route'),
      points: greenCoordinates,
      color: AppColors.isDarkMode() ? AppColors.greenPrimary : AppColors.black,
      width: 2,
    ));
    update();
  }

  int findClosestPointIndex(
      List<LatLng> polylineCoordinates, LatLng userLocation) {
    double minDistance = double.infinity;
    int closestIndex = 0;
    for (int i = 0; i < polylineCoordinates.length; i++) {
      double distance = calculateDistance(userLocation, polylineCoordinates[i]);
      if (distance < minDistance) {
        minDistance = distance;
        closestIndex = i;
      }
    }
    return closestIndex;
  }

  double calculateDistance(LatLng point1, LatLng point2) {
    const double earthRadius = 6371000;
    double lat1 = point1.latitude * (3.141592653589793 / 180);
    double lon1 = point1.longitude * (3.141592653589793 / 180);
    double lat2 = point2.latitude * (3.141592653589793 / 180);
    double lon2 = point2.longitude * (3.141592653589793 / 180);
    double dlat = lat2 - lat1;
    double dlon = lon2 - lon1;
    double a = sin(dlat / 2) * sin(dlat / 2) +
        cos(lat1) * cos(lat2) * sin(dlon / 2) * sin(dlon / 2);

    double c = 2 * atan2(sqrt(a), sqrt(1 - a));

    return earthRadius * c;
  }

  bool isWithinRange(LatLng currentLocation, LatLng destinationLocation,
      double rangeInMeters) {
    const double earthRadius = 6371000;
    double lat1 = currentLocation.latitude * (pi / 180);
    double lon1 = currentLocation.longitude * (pi / 180);
    double lat2 = destinationLocation.latitude * (pi / 180);
    double lon2 = destinationLocation.longitude * (pi / 180);
    double dLat = lat2 - lat1;
    double dLon = lon2 - lon1;
    double a = sin(dLat / 2) * sin(dLat / 2) +
        cos(lat1) * cos(lat2) * sin(dLon / 2) * sin(dLon / 2);
    double c = 2 * atan2(sqrt(a), sqrt(1 - a));
    double distance = earthRadius * c;
    return distance <= rangeInMeters;
  }

  // Map Loading
  int mapLoadinSec = 1000;
  bool isMapLoaded = false;
  setMapLoaded(bool value) {
    isMapLoaded = value;
    update();
  }

  /*=====================================================================>
   Send Notification
  <======================================================================*/

  sendNotification(String title, String body) async {
    await NotificationService.sendNotification(
        token: bidingUserModel.fcmToken!, title: title, body: body);
  }

  /*=====================================================================>
  Change Ride Status
  <======================================================================*/

  // Cancel Ride
  String selectedReason = Constants.selectReason;
  List<String> cancelRideReasonsList = [
    Constants.selectReason,
    Constants.changeInPlansOrAvailability,
    Constants.passengerDidntShowOrFailureToArriveOnTime,
    Constants.safetyConcernsSuchAsSuspiciousBehaviorOrAggression,
    Constants.incorrectOrIncompletePassengerInformation,
    Constants.poorWeatherConditionsOrRoadClosures,
    Constants.vehicleBreakdownOrMechanicalIssues,
    Constants.nonComplianceWithLegalRequirementsOrRegulations,
    Constants.otherText,
  ];
  GlobalKey<FormState> otherReasonFormKey = GlobalKey<FormState>();
  TextEditingController otherReasonController = TextEditingController();

  Future<void> setSelectedReason(String reason) async {
    selectedReason = reason;
    debugPrint("Selected Reason: $selectedReason");
    update();
  }

  cancelRide() async {
    setLoading(true);
    final hasInternet = await checkInternet(() => cancelRide());
    if (!hasInternet) {
      setLoading(false);
      return;
    }
    try {
      bool isCancelled = await FireStoreUtils.cancelRide(
          orderModel.id!,
          StaticStrings.translateFromEnglish(selectedReason),
          otherReasonController.text.trim());
      if (isCancelled) {
        LocalDb.storeRideStartValue(false);
        LocalDb.storeRideStartTimeValue('');
        await FireStoreUtils.updateDriverIsDriving(false);
        await sendNotification(
          StaticStrings.translateFromEnglish(Constants.rideCancelled),
          StaticStrings.translateFromEnglish(
              Constants.driverHasCancelledTheRide),
        );
        setLoading(false);
      }
    } catch (error) {
      setLoading(false);
      debugPrint("Error =========> $error");
    }
  }

  String getTotalRideTime(Timestamp startRideTime, Timestamp endRideTime) {
// Calculate the difference in seconds
    int durationInSeconds = endRideTime.seconds - startRideTime.seconds;

    // Calculate hours, minutes, and seconds
    int hours = durationInSeconds ~/ 3600;
    int minutes = (durationInSeconds % 3600) ~/ 60;
    int seconds = durationInSeconds % 60;

    // Build the formatted time string
    String formattedTime = '';
    if (hours > 0) formattedTime += '$hours ${Constants.hrText.tr} ';
    if (minutes > 0 || hours > 0) {
      formattedTime += '$minutes ${Constants.minText.tr} ';
    }
    formattedTime += '$seconds ${Constants.secText.tr}';

    return formattedTime.trim(); // Remove any trailing spaces
  }

  /*=====================================================================>
  Start and Remove Driver waiting timer
  <======================================================================*/

  String timeFormate(int minutes, int seconds) {
    String sec = seconds < 10 ? "0$seconds" : seconds.toString();
    String min = minutes < 10 ? "0$minutes" : minutes.toString();
    return '$min:$sec';
  }

  setDriverWaitingTimer(String time) async {
    setLoading(true);
    final hasInternet = await checkInternet(() => setDriverWaitingTimer(time));
    if (!hasInternet) {
      setLoading(false);
      return;
    }
    try {
      bool succeess =
          await FireStoreUtils.updateDriverWaitingTimer(orderModel.id!, time);
      if (succeess) {
        orderModel.driverWaitingTime = time;
        bool rideStarted =
            await FireStoreUtils.updateIsRideStarted(orderModel.id!, true);
        Timestamp rideStartTime = Timestamp.now();
        bool isrideStartTimeUpdated =
            await FireStoreUtils.updateRideStartedTime(
                orderModel.id!, rideStartTime);
        orderModel.isRideStarted = rideStarted;
        if (isrideStartTimeUpdated) {
          orderModel.startRideTime = rideStartTime;
        }
      }
      update();
      setLoading(false);
    } catch (error) {
      debugPrint("Error =========> $error");
      setLoading(false);
    }
  }

  driverReachingTime(String time) async {
    setLoading(true);
    final hasInternet = await checkInternet(() => driverReachingTime(time));
    if (!hasInternet) {
      setLoading(false);
      return;
    }
    try {
      bool succeess =
          await FireStoreUtils.updateDriverReachTimer(orderModel.id!, time);
      if (succeess) {
        orderModel.driverReachTime = time;
      }
      update();
      setLoading(false);
    } catch (error) {
      debugPrint("Error =========> $error");
      setLoading(false);
    }
  }

  setIsDriverArrived() async {
    setLoading(true);
    final hasInternet = await checkInternet(() => setIsDriverArrived());
    if (!hasInternet) {
      setLoading(false);
      return;
    }
    try {
      bool succeess =
          await FireStoreUtils.updateIsRideStarted(orderModel.id!, false);
      if (succeess) {
        orderModel.isRideStarted = !succeess;
      }
      update();
      setLoading(false);
    } catch (error) {
      debugPrint("Error =========> $error");
      setLoading(false);
    }
  }

  bool saveRiderExpiryPointValue = false;
  Future<void> rideCompleted() async {
    setLoading(true);
    final hasInternet = await checkInternet(() => rideCompleted());
    if (!hasInternet) {
      setLoading(false);
      return;
    }
    saveRiderExpiryPointValue = false;
    if (double.parse(orderModel.distance!) >=
        double.parse(Constants.rideDistanceValue)) {
      double currentBidingUserPoints = double.parse(
          bidingUserModel.points == '' ? '0' : bidingUserModel.points ?? '0');
      double updatedBidingUserPoints = currentBidingUserPoints == 0.0 ||
              currentBidingUserPoints == 0
          ? double.parse(Constants.ridePointsValue)
          : currentBidingUserPoints + double.parse(Constants.ridePointsValue);
      await FireStoreUtils.getRideDistanceAndPoints();
      if (updatedBidingUserPoints >=
          double.parse(Constants.riderReferralPointsValue == ''
              ? '500'
              : Constants.riderReferralPointsValue)) {
        DateTime now = DateTime.now();
        DateTime addOneMonth = DateTime(now.year, now.month + 1, now.day);
        bidingUserModel.expiryDateOfPoints = Timestamp.fromDate(addOneMonth);
        saveRiderExpiryPointValue = true;
      }
      FirebaseFirestore.instance
          .collection(CollectionName.users)
          .doc(bidingUserModel.id)
          .update({
        CollectionName.points: updatedBidingUserPoints.toStringAsFixed(0),
        if (saveRiderExpiryPointValue)
          CollectionName.expiryDateOfPoints: bidingUserModel.expiryDateOfPoints,
      }).then((_) {
        debugPrint("Points updated successfully");
      }).catchError((error) {
        debugPrint("Failed to update points: $error");
      });

      double currentDriverPoints = double.parse(
          driverUserModel.points == '' ? '0' : driverUserModel.points ?? '0');
      double updatedDriverPoints =
          currentDriverPoints == 0.0 || currentDriverPoints == 0
              ? double.parse(Constants.ridePointsValue)
              : currentDriverPoints + double.parse(Constants.ridePointsValue);

      driverUserModel.points = updatedDriverPoints.toStringAsFixed(0);
      if (double.parse(
              driverUserModel.points == null || driverUserModel.points == ''
                  ? '0'
                  : driverUserModel.points!) >=
          double.parse(Constants.driverReferralPointsValue == ''
              ? '500'
              : Constants.driverReferralPointsValue)) {
        DateTime now = DateTime.now();
        DateTime addOneMonth = DateTime(now.year, now.month + 1, now.day);
        driverUserModel.expiryDateOfPoints = Timestamp.fromDate(addOneMonth);
      }
      FireStoreUtils.updateDriverUser(driverUserModel);
      await FireStoreUtils.updateRidePoints(orderModel.id!);
    }
    bidingUserModel.points = await sendNotification(
      StaticStrings.translateFromEnglish(Constants.rideEnded),
      "${StaticStrings.translateFromEnglish(Constants.yourTotalFareIs)} ${currencyString("${orderModel.finalRate}")}",
    );
    try {
      bool iSsuccess = true;
      if (iSsuccess) {
        Timestamp endRideTime = Timestamp.now();
        String totalRideTime =
            getTotalRideTime(orderModel.startRideTime!, endRideTime);
        bool success = await FireStoreUtils.updateRideEndedTime(
            orderModel.id!, endRideTime, totalRideTime);
        if (success) {
          orderModel.status = StaticStrings.completedText;
          orderModel.endRideTime = endRideTime;
          orderModel.totalRideTime = totalRideTime;
          bool isCash = orderModel.paymentType == StaticStrings.cashText;
          update();
          await FireStoreUtils.updateRideStatus(
                  orderModel.id!, StaticStrings.completedText, isCash)
              .then((value) async {
            if (value) {
              if (isCash) {
                double serviceFee = 0;
                if (Constants.driverSubscriptionModel.id ==
                    CollectionName.adminCommission) {
                  if (orderModel.adminCommission!.type == 'fix') {
                    serviceFee =
                        double.parse(orderModel.adminCommission!.amount!);
                  } else {
                    serviceFee = (double.parse(orderModel.finalRate!) *
                            double.parse(orderModel.adminCommission!.amount!)) /
                        100;
                  }
                }
                await FireStoreUtils.updatedDriverWallet(
                    commissionAmount: serviceFee.toStringAsFixed(0));
              }
            }
          });
          setLoading(false);
          orderModel = NewOrderModel();
          bidingUserModel = UserModel();
          driverUserModel = MyDriverUserModel();
          if (Get.currentRoute != RouterHelper.homeScreen) {
            await FireStoreUtils.updateDriverIsDriving(false);
            Get.offAllNamed(RouterHelper.homeScreen);
          }
        } else {
          setLoading(false);
        }
      }
    } catch (error) {
      debugPrint("Error =========> $error");
      setLoading(false);
    }
  }

  Future<void> openDialer(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    } else {
      // Handle the case where the phone app cannot be opened.
      debugPrint('Could not launch $launchUri');
    }
  }

  // While Complete the Ride
  bool isRideComplete = false;
  setIsRideComplete(bool value) async {
    isRideComplete = value;
    update();
  }

  /*=======================================================================
    Rider's Ratings  
  ========================================================================*/
  int totalRides = 0;
  List<ReviewCustomerModel> reviewCustomerModelList = [];
  getRiderRating() async {
    setLoading(true);
    final hasInternet = await checkInternet(() => getRiderRating());
    if (!hasInternet) {
      setLoading(false);
      return;
    }
    try {
      totalRides =
          await FireStoreUtils.getRiderTotalRides(bidingUserModel.id ?? '');
      reviewCustomerModelList =
          await FireStoreUtils.getRiderRatings(bidingUserModel.id ?? '');
      setLoading(false);
    } catch (error) {
      totalRides = 0;
      reviewCustomerModelList = [];
      setLoading(false);
      debugPrint("Errror : $error");
    }
  }

  /*=======================================================================
    Video Camera  
  ========================================================================*/
  // CameraController? cameraController;
  // String? videoPath;
  // Future<void> initializeCamera() async {
  //   final cameras = await availableCameras();
  //   final frontCamera = cameras.firstWhere(
  //       (camera) => camera.lensDirection == CameraLensDirection.front);

  //   cameraController = CameraController(frontCamera, ResolutionPreset.low);
  //   await cameraController?.initialize();
  //   // update();
  // }

  // startRecording() async {
  //   // Start recording
  //   final tempDir = await getTemporaryDirectory();
  //   final filePath = '${tempDir.path}/video.mp4';

  //   await cameraController?.startVideoRecording();
  //   videoPath = filePath;
  //   update();
  // }

  // stopRecording() async {
  //   // Stop recording
  //   final videoFile = await cameraController?.stopVideoRecording();
  //   update();

  //   // Encrypt and upload the video
  //   // Compress the video before uploading
  //   debugPrint("Compressing video...");
  //   final compressedVideo = await VideoCompress.compressVideo(
  //     videoFile!.path,
  //     quality: VideoQuality.LowQuality, // Adjust quality (Low, Medium, High)
  //     deleteOrigin:
  //         false, // Set to true if you want to delete the original file
  //   );

  //   if (compressedVideo == null) {
  //     debugPrint("Video compression failed.");
  //     return;
  //   }

  //   debugPrint("Video compression completed. Uploading...");
  //   // Run upload process in the background
  //   Future.microtask(() async {
  //     await UploadMedia.uploadRideVideoToFireStorage(
  //       id: orderModel.id!,
  //       videoFile: File(compressedVideo.file!.path),
  //     );
  //   });

  //   // You can now update UI or perform other actions immediately
  //   debugPrint("Video saved, compressed, and uploading in background.");
  // }
}

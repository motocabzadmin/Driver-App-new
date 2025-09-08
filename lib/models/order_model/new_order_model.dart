import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:driver/models/admin_commission.dart';
import 'package:driver/models/order/location_lat_lng.dart';
import 'package:driver/models/order_model/sub_model/driver_views_model.dart';
import 'package:driver/models/order_model/sub_model/least_current_bid.dart';
import 'package:driver/models/order_model/sub_model/ride_for_some_one_else.dart';
import 'package:driver/models/service_model.dart';
import 'package:driver/models/order_model/sub_model/driver_bid_model.dart';

class NewOrderModel {
  String? sourceLocationName;
  String? destinationLocationName;
  String? paymentType;
  LocationLatLng? sourceLocationLAtLng;
  LocationLatLng? destinationLocationLAtLng;
  String? id;
  String? serviceId;
  String? userId;
  String? offerRate;
  String? systemGenratedFare;
  String? finalRate;
  String? distance;
  String? distanceType;
  String? estRideDuration;
  String? status;
  String? driverId;
  DriverBidsModel? selectedDriver;
  String? driverWaitingTime;
  String? driverReachTime;
  Timestamp? startRideTime;
  Timestamp? endRideTime;
  String? totalRideTime;
  bool? isRideStarted;
  Timestamp? createdDate;
  Timestamp? searchTimerStarted;
  int? startTimer;
  bool? paymentStatus;
  ServiceModel? service;
  AdminCommission? adminCommission;
  bool? isNewModel; // New field added
  List<DriverBidsModel>? driverBidsList;
  List<DriverViewsModel>? driverViewsList;
  int? totalTime;
  String? ridePrefrence;
  LeastCurrentBid? leastCurrentBid;
  String? source;
  String? ridePoints;
  String? orderType;
  bool? isDriverOffer;
  double? biddingAmount;
  double? currentBiddingAmount;
  String? riderNote;
  RideForSomeOneElse? rideForSomeOneElse;

  NewOrderModel({
    this.serviceId,
    this.paymentType,
    this.sourceLocationName,
    this.destinationLocationName,
    LocationLatLng? sourceLocationLAtLng,
    LocationLatLng? destinationLocationLAtLng,
    this.id,
    this.userId,
    this.distance,
    this.distanceType,
    this.estRideDuration,
    this.status,
    this.driverId,
    DriverBidsModel? selectedDriver,
    this.driverWaitingTime,
    this.driverReachTime,
    this.startRideTime,
    this.endRideTime,
    this.totalRideTime,
    this.isRideStarted,
    this.offerRate,
    this.systemGenratedFare,
    this.finalRate,
    this.paymentStatus,
    this.createdDate,
    this.searchTimerStarted,
    int? startTimer,
    ServiceModel? service,
    AdminCommission? adminCommission,
    this.isNewModel,
    this.driverBidsList,
    this.driverViewsList,
    int? totalTIme,
    this.ridePrefrence,
    LeastCurrentBid? leastCurrentBid,
    this.source,
    this.ridePoints,
    this.orderType,
    this.isDriverOffer,
    this.biddingAmount,
    this.currentBiddingAmount,
    this.riderNote,
    RideForSomeOneElse? rideForSomeOneElse,
  })  : sourceLocationLAtLng = sourceLocationLAtLng ?? LocationLatLng(),
        destinationLocationLAtLng =
            destinationLocationLAtLng ?? LocationLatLng(),
        startTimer = startTimer ?? 20,
        service = service ?? ServiceModel(),
        adminCommission = adminCommission ?? AdminCommission(),
        totalTime = totalTIme ?? 20,
        selectedDriver = selectedDriver ?? DriverBidsModel(),
        leastCurrentBid = leastCurrentBid ?? LeastCurrentBid(),
        rideForSomeOneElse = rideForSomeOneElse ?? RideForSomeOneElse();

  factory NewOrderModel.fromJson(Map<String, dynamic> json) => NewOrderModel(
        sourceLocationName: json["sourceLocationName"],
        destinationLocationName: json["destinationLocationName"],
        paymentType: json["paymentType"],
        sourceLocationLAtLng: json["sourceLocationLAtLng"] == null
            ? null
            : LocationLatLng.fromJson(json["sourceLocationLAtLng"]),
        destinationLocationLAtLng: json["destinationLocationLAtLng"] == null
            ? null
            : LocationLatLng.fromJson(json["destinationLocationLAtLng"]),
        id: json["id"],
        serviceId: json["serviceId"],
        userId: json["userId"],
        offerRate: json["offerRate"].toString(),
        finalRate: json["finalRate"],
        systemGenratedFare: json["systemGenratedFare"],
        distance: json["distance"],
        distanceType: json["distanceType"],
        estRideDuration: json["estRideDuration"],
        status: json['status'],
        driverId: json["driverId"],
        selectedDriver: json["selectedDriver"] == null
            ? null
            : DriverBidsModel.fromJson(json["selectedDriver"]),
        driverWaitingTime: json["driverWaitingTime"],
        driverReachTime: json["driverReachTime"],
        startRideTime: json["startRideTime"],
        endRideTime: json["endRideTime"],
        totalRideTime: json["totalRideTime"],
        isRideStarted: json["isRideStarted"],
        createdDate: json['createdDate'],
        searchTimerStarted: json['searchTimerStarted'],
        startTimer: json["startTimer"],
        paymentStatus: json['paymentStatus'],
        service: json['service'] == null
            ? null
            : ServiceModel.fromJson(json['service']),
        adminCommission: json['adminCommission'] == null
            ? null
            : AdminCommission.fromJson(json['adminCommission']),
        isNewModel: json["isNewModel"],
        driverBidsList: json["driverBidsList"] == null
            ? []
            : List<DriverBidsModel>.from(json["driverBidsList"]!
                .map((x) => DriverBidsModel.fromJson(x))),
        driverViewsList: json["driverViews"] == null
            ? []
            : List<DriverViewsModel>.from(
                json["driverViews"]!.map((x) => DriverViewsModel.fromJson(x))),
        totalTIme: json["totalTIme"],
        ridePrefrence: json["ridePrefrence"],
        leastCurrentBid: json["leastCurrentBid"] == null
            ? null
            : LeastCurrentBid.fromJson(json['leastCurrentBid']),
        source: json["source"],
        ridePoints: json["ridePoints"],
        orderType: json["orderType"],
        isDriverOffer: json["isDriverOffer"],
        biddingAmount: json["biddingAmount"],
        currentBiddingAmount: json["currentBiddingAmount"],
        riderNote: json["riderNote"],
        rideForSomeOneElse: json["rideForSomeOneElse"] == null
            ? null :  RideForSomeOneElse.fromJson(json['rideForSomeOneElse']),
      );

  Map<String, dynamic> toJson() => {
        "sourceLocationName": sourceLocationName,
        "destinationLocationName": destinationLocationName,
        "paymentType": paymentType,
        "sourceLocationLAtLng": sourceLocationLAtLng?.toJson(),
        "destinationLocationLAtLng": destinationLocationLAtLng?.toJson(),
        "id": id,
        "serviceId": serviceId,
        "userId": userId,
        "offerRate": offerRate,
        "systemGenratedFare": systemGenratedFare,
        "finalRate": finalRate,
        "distance": distance,
        "distanceType": distanceType,
        "estRideDuration": estRideDuration,
        "status": status,
        "driverId": driverId,
        "selectedDriver": selectedDriver?.toJson(),
        "driverWaitingTime": driverWaitingTime,
        "driverReachTime": driverReachTime,
        "startRideTime": startRideTime,
        "endRideTime": endRideTime,
        "totalRideTime": totalRideTime,
        "isRideStarted": isRideStarted,
        "createdDate": createdDate,
        "searchTimerStarted": searchTimerStarted,
        "startTimer": startTimer,
        "paymentStatus": paymentStatus,
        "service": service?.toJson(),
        "adminCommission": adminCommission?.toJson(),
        "isNewModel": isNewModel,
        "driverBidsList": driverBidsList == null
            ? []
            : List<dynamic>.from(driverBidsList!.map((x) => x.toJson())),
        "driverViews": driverViewsList == null
            ? []
            : List<dynamic>.from(driverViewsList!.map((x) => x.toJson())),
        "totalTime": totalTime,
        "ridePrefrence": ridePrefrence,
        "leastCurrentBid": leastCurrentBid?.toJson(),
        "source": source,
        "ridePoints": ridePoints,
        "orderType": orderType,
        "isDriverOffer": isDriverOffer,
        "biddingAmount": biddingAmount,
        "currentBiddingAmount": currentBiddingAmount,
        "riderNote": riderNote,
        "rideForSomeOneElse": rideForSomeOneElse?.toJson(),
      };
}

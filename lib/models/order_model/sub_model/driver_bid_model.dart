import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:driver/models/order/location_lat_lng.dart';
import 'package:driver/models/order_model/sub_model/car_model.dart';

class DriverBidsModel {
  String? driverId;
  String? driverName;
  String? phoneNumber;
  String? image;
  String? rating;
  String? totalRidesCompleted;
  String? distance;
  String? reachTime;
  String? serviceType;
  double? bidAmount;
  double? customerBidAmount;
  LocationLatLng? location;
  CarModel? carDetail;
  String? fcmToken;
  Timestamp? timestamp;
  String? subscriptionId;
  bool? isCustomerBidding;
  bool? isBidCanceled;

  DriverBidsModel({
    this.driverId,
    this.driverName,
    this.phoneNumber,
    this.image,
    this.rating,
    this.totalRidesCompleted,
    this.bidAmount,
    this.customerBidAmount,
    this.distance,
    this.reachTime,
    this.serviceType,
    LocationLatLng? location,
    CarModel? carDetail,
    this.fcmToken,
    this.timestamp,
    this.subscriptionId,
    this.isCustomerBidding,
    this.isBidCanceled,
  })  : location = location ?? LocationLatLng(),
        // isBidCanceled = isBidCanceled ?? false,
        carDetail = carDetail ?? CarModel();
  // isBidded = isBidded ?? false;

  // From JSON
  factory DriverBidsModel.fromJson(Map<String, dynamic> json) =>
      DriverBidsModel(
        driverId: json["driverId"],
        driverName: json["driverName"],
        phoneNumber: json["phoneNumber"],
        image: json["image"],
        rating: json["rating"],
        totalRidesCompleted: json["totalRidesCompleted"],
        distance: json["distance"],
        reachTime: json["reachTime"],
        serviceType: json["serviceType"],
        bidAmount: double.tryParse(json["bidAmount"].toString()),
        customerBidAmount: json["customerBidAmount"] == null
            ? null
            : double.tryParse(json["customerBidAmount"].toString()),
        location: json['location'] == null
            ? null
            : LocationLatLng.fromJson(json['location']),
        carDetail: json['carDetail'] == null
            ? null
            : CarModel.fromJson(json['carDetail']),
        fcmToken: json['fcmToken'],
        timestamp: json['timestamp'],
        subscriptionId: json['subscriptionId'],
        isCustomerBidding: json["isCustomerBidding"],
        isBidCanceled: json["isBidCanceled"],
      );

  // To JSON
  Map<String, dynamic> toJson() => {
        "driverId": driverId,
        "driverName": driverName,
        "phoneNumber": phoneNumber,
        "image": image,
        "rating": rating,
        "totalRidesCompleted": totalRidesCompleted,
        "distance": distance,
        "reachTime": reachTime,
        "serviceType": serviceType,
        "bidAmount": bidAmount,
        "customerBidAmount": customerBidAmount,
        "location": location?.toJson(),
        "carDetail": carDetail?.toJson(),
        "fcmToken": fcmToken,
        "timestamp": timestamp,
        "subscriptionId" : subscriptionId,
        "isCustomerBidding": isCustomerBidding,
        "isBidCanceled": isBidCanceled,
      };
}

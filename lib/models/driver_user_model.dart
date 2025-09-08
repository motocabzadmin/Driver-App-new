import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:driver/constant/collection_name.dart';
import 'package:driver/models/order/location_lat_lng.dart';
import 'package:driver/models/order/positions.dart';
import 'package:driver/models/vehicle_brand_model.dart';
import 'package:driver/models/vehicle_color_model.dart';
import 'package:driver/models/vehicle_models.dart';
import 'package:driver/utils/convert_values.dart';

/*========================================================================================>
Changing By Saim
<=========================================================================================*/

// To parse this JSON data, do
//
//     final myDriverUserModel = myDriverUserModelFromJson(jsonString);

MyDriverUserModel myDriverUserModelFromJson(String str) =>
    MyDriverUserModel.fromJson(json.decode(str));

String myDriverUserModelToJson(MyDriverUserModel data) =>
    json.encode(data.toJson());

class MyDriverUserModel {
  String? id;
  String? firstName;
  String? lastName;
  String? fullPhoneNumber;
  String? fullName;
  String? countryCode;
  String? phoneNumber;
  String? email;
  String? profilePic;
  String? points;
  String? referralCode;
  bool? isOnline;
  bool? availReferredCode;
  bool? isDocumnetVerified;
  bool? isNewModel;
  bool? isDriving;
  String? loginType;
  String? serviceId;
  MyVehicleInformationModel? myVehicleInformation;
  int? reviewsCount;
  double? reviewsSum;
  String? walletAmount;
  LocationLatLng? location;
  Positions? position;
  String? fcmToken;
  String? stripeAccountId;
  DriverSubscriptionModel? driverSubscription;
  Timestamp? createdAt;
  Timestamp? expiryDateOfPoints;

  MyDriverUserModel({
    this.id,
    this.firstName,
    this.lastName,
    this.fullName,
    this.fullPhoneNumber,
    this.countryCode,
    this.phoneNumber,
    this.referralCode,
    this.email,
    this.profilePic,
    this.points,
    this.loginType,
    this.availReferredCode,
    bool? isDriving,
    bool? isOnline,
    bool? isNewModel,
    this.serviceId,
    MyVehicleInformationModel? myVehicleInformation,
    this.reviewsCount,
    this.reviewsSum,
    Positions? position,
    LocationLatLng? location,
    this.walletAmount,
    this.fcmToken,
    this.stripeAccountId,
    this.expiryDateOfPoints,
    bool? isDocumnetVerified,
    DriverSubscriptionModel? driverSubscription,
    this.createdAt,
  })  : myVehicleInformation =
            myVehicleInformation ?? MyVehicleInformationModel(),
        isOnline = isOnline ?? false,
        isDriving = isDriving ?? false,
        isDocumnetVerified = isDocumnetVerified ?? false,
        isNewModel = isNewModel ?? true,
        position = position ?? Positions(),
        location = location ?? LocationLatLng(),
        driverSubscription = driverSubscription ?? DriverSubscriptionModel();

  factory MyDriverUserModel.fromJson(Map<String, dynamic> json) =>
      MyDriverUserModel(
        id: json["id"],
        firstName: json["firstName"],
        lastName: json["lastName"],
        availReferredCode: json["availReferredCode"],
        fullName: json["fullName"],
        referralCode: json["referralCode"],
        countryCode: json["countryCode"],
        fullPhoneNumber: json["fullPhoneNumber"],
        phoneNumber: json["phoneNumber"],
        email: json["email"],
        points: json["points"],
        profilePic: json["profilePic"],
        isOnline: json["isOnline"],
        isDriving: json["isDriving"],
        isDocumnetVerified: json["documentVerification"],
        stripeAccountId: json["stripeAccountId"],
        isNewModel: json["isNewModel"],
        loginType: json["loginType"],
        serviceId: json['serviceId'],
        expiryDateOfPoints: json['expiryDateOfPoints'],
        myVehicleInformation: json["myVehicleInformation"] == null
            ? null
            : MyVehicleInformationModel.fromJson(json["myVehicleInformation"]),
        reviewsCount: parseInt(json['reviewsCount']),
        reviewsSum: parseDouble(json['reviewsSum']),
        walletAmount: json['walletAmount'] ?? "0.0",
        location: json['location'] == null
            ? null
            : LocationLatLng.fromJson(json['location']),
        position: json['position'] == null
            ? null
            : Positions.fromJson(json['position']),
        driverSubscription: json['driver_subscription'] == null
            ? null
            : DriverSubscriptionModel.fromJson(json['driver_subscription']),
        fcmToken: json["fcmToken"],
        createdAt: json["createdAt"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "firstName": firstName,
        "lastName": lastName,
        "availReferredCode": availReferredCode,
        "points": points,
        "fullName": fullName,
        "countryCode": countryCode,
        "referralCode": referralCode,
        "fullPhoneNumber": fullPhoneNumber,
        "phoneNumber": phoneNumber,
        "email": email,
        "profilePic": profilePic,
        "isOnline": isOnline,
        "isDriving": isDriving,
        "documentVerification": isDocumnetVerified,
        "stripeAccountId": stripeAccountId,
        "isNewModel": isNewModel,
        "loginType": loginType,
        "serviceId": serviceId,
        "myVehicleInformation": myVehicleInformation?.toJson(),
        "location": location?.toJson(),
        "reviewsCount": reviewsCount,
        "reviewsSum": reviewsSum,
        "walletAmount": walletAmount,
        "position": position?.toJson(),
        "driver_subscription": driverSubscription?.toJson(),
        "fcmToken": fcmToken,
        "createdAt": createdAt,
        "expiryDateOfPoints": expiryDateOfPoints,
      };
}

class MyVehicleInformationModel {
  String? name;
  String? vehicleNumber;
  String? tinNumber;
  VehicleColorModel? vehicleColorModel;
  CarBrandModel? carBrandModel;
  VehicleModels? vehicleModels;

  MyVehicleInformationModel({
    this.name,
    this.vehicleNumber,
    this.tinNumber,
    VehicleColorModel? vehicleColorModel,
    CarBrandModel? carBrand,
    VehicleModels? vehicleModels,
  })  : vehicleColorModel = vehicleColorModel ?? VehicleColorModel(),
        carBrandModel = carBrand ?? CarBrandModel(),
        vehicleModels = vehicleModels ?? VehicleModels();

  factory MyVehicleInformationModel.fromJson(Map<String, dynamic> json) =>
      MyVehicleInformationModel(
        name: json["name"],
        vehicleNumber: json["vehicleNumber"],
        tinNumber: json["tinNumber"],
        vehicleColorModel: json["vehicleColorModel"] == null
            ? null
            : VehicleColorModel.fromJson(json["vehicleColorModel"]),
        carBrand: json["carBrand"] == null
            ? null
            : CarBrandModel.fromJson(json["carBrand"]),
        vehicleModels: json["vehicleModels"] == null
            ? null
            : VehicleModels.fromJson(json["vehicleModels"]),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "vehicleNumber": vehicleNumber,
        "tinNumber": tinNumber,
        "vehicleColorModel": vehicleColorModel?.toJson(),
        "carBrand": carBrandModel?.toJson(),
        "vehicleModels": vehicleModels?.toJson(),
      };
}

class DriverSubscriptionModel {
  String? id;
  Timestamp? subscriptionDate;
  Timestamp? endSubscriptionDate;

  DriverSubscriptionModel({
    String? id,
    this.subscriptionDate,
    this.endSubscriptionDate,
  }) : id = id ?? CollectionName.adminCommission;

  factory DriverSubscriptionModel.fromJson(Map<String, dynamic> json) =>
      DriverSubscriptionModel(
        id: json["id"],
        subscriptionDate: json["subscription_date"],
        endSubscriptionDate: json["end_subscription_date"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "subscription_date": subscriptionDate,
        "end_subscription_date": endSubscriptionDate,
      };
}

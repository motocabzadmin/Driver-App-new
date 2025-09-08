import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  String? firstName;
  String? lastName;
  String? fullName;
  String? id;
  String? email;
  String? loginType;
  String? points;
  String? profilePic;
  String? fcmToken;
  String? countryCode;
  String? phoneNumber;
  int? reviewsCount;
  double? reviewsSum;
  String? walletAmount;
  bool? isActive;
  Timestamp? createdAt;
  Timestamp? expiryDateOfPoints;
  bool? paymentMethodAdded;
  List<Place>? addressList;
  bool? isNewModel;

  UserModel({
    this.firstName,
    this.lastName,
    this.fullName,
    this.id,
    this.email,
    this.loginType,
    this.profilePic,
    this.fcmToken,
    this.countryCode,
    this.phoneNumber,
    this.points,
    this.reviewsCount,
    this.reviewsSum,
    this.walletAmount,
    this.isActive,
    this.createdAt,
    this.expiryDateOfPoints,
    this.paymentMethodAdded,
    this.addressList,
    this.isNewModel,
  });

  // From JSON
  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        firstName: json['firstName'],
        lastName: json['lastName'],
        points: json['points'],
        fullName: json['fullName'],
        id: json['id'],
        email: json['email'],
        loginType: json['loginType'],
        profilePic: json['profilePic'],
        fcmToken: json['fcmToken'],
        countryCode: json['countryCode'],
        phoneNumber: json['phoneNumber'],
        reviewsCount: int.parse((json['reviewsCount'] ?? 0).toString()),
        reviewsSum: double.parse((json['reviewsSum'] ?? 0).toString()),
        isActive: json['isActive'],
        walletAmount: json['walletAmount'],
        createdAt: json['createdAt'],
        expiryDateOfPoints: json['expiryDateOfPoints'],
        paymentMethodAdded: json['paymentMethodAdded'],
        addressList: json['addressList'] == null
            ? []
            : List<Place>.from(
                json["addressList"]!.map((x) => Place.fromJson(x))),
        isNewModel: json['isNewModel'],
      );

  // To JSON
  Map<String, dynamic> toJson() => {
        "firstName": firstName,
        "lastName": lastName,
        "fullName": fullName,
        "points": points,
        "id": id,
        "email": email,
        "loginType": loginType,
        "profilePic": profilePic,
        "fcmToken": fcmToken,
        "countryCode": countryCode,
        "phoneNumber": phoneNumber,
        "reviewsCount": reviewsCount,
        "reviewsSum": reviewsSum,
        "isActive": isActive,
        "walletAmount": walletAmount,
        "createdAt": createdAt,
        "expiryDateOfPoints": expiryDateOfPoints,
        "paymentMethodAdded": paymentMethodAdded,
        "isNewModel": isNewModel,

        // Serialize the list of places
        "addressList": addressList == null
            ? []
            : List<dynamic>.from(addressList!.map((x) => x.toJson())),
      };
}

class Place {
  String? placeName;
  double? latitude;
  double? longitude;

  Place({this.placeName, this.latitude, this.longitude});

  Place.fromJson(Map<String, dynamic> json) {
    placeName = json['placeName'];
    latitude = json['latitude'];
    longitude = json['longitude'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['placeName'] = placeName;
    data['latitude'] = latitude;
    data['longitude'] = longitude;
    return data;
  }
}

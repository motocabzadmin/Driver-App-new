// To parse this JSON data, do
//
//     final serviceModel = serviceModelFromJson(jsonString);

import 'dart:convert';

import 'package:driver/models/admin_commission.dart';

ServiceModel serviceModelFromJson(String str) =>
    ServiceModel.fromJson(json.decode(str));

String serviceModelToJson(ServiceModel data) => json.encode(data.toJson());

class ServiceModel {
  AdminCommission? adminCommission;
  bool? enable;
  String? id;
  String? image;
  bool? intercityType;
  String? kmCharge;
  bool? offerRate;
  int? rank;
  String? title;

  ServiceModel({
    AdminCommission? adminCommission,
    this.enable,
    this.id,
    this.image,
    this.intercityType,
    this.kmCharge,
    this.offerRate,
    this.rank,
    this.title,
  }) : adminCommission = adminCommission ?? AdminCommission();

  factory ServiceModel.fromJson(Map<String, dynamic> json) => ServiceModel(
        adminCommission: json["adminCommission"] == null
            ? null
            : AdminCommission.fromJson(json["adminCommission"]),
        enable: json["enable"],
        id: json["id"],
        image: json["image"],
        intercityType: json["intercityType"],
        kmCharge: json["kmCharge"],
        offerRate: json["offerRate"],
        rank: json["rank"],
        title: json["title"],
      );

  Map<String, dynamic> toJson() => {
        "adminCommission": adminCommission?.toJson(),
        "enable": enable,
        "id": id,
        "image": image,
        "intercityType": intercityType,
        "kmCharge": kmCharge,
        "offerRate": offerRate,
        "rank": rank,
        "title": title,
      };
}

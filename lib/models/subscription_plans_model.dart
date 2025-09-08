// To parse this JSON data, do
//
//     final subscriptionPlansModel = subscriptionPlansModelFromJson(jsonString);

import 'dart:convert';

SubscriptionPlansModel subscriptionPlansModelFromJson(String str) =>
    SubscriptionPlansModel.fromJson(json.decode(str));

String subscriptionPlansModelToJson(SubscriptionPlansModel data) =>
    json.encode(data.toJson());

class SubscriptionPlansModel {
  String? id;
  String? title;
  String? description;
  String? amount;
  String? duration;
  String? importance;
  bool? isSelected;
  List<String>? planFeatures;

  SubscriptionPlansModel({
    this.id,
    this.title,
    this.description,
    this.amount,
    this.duration,
    this.importance,
    bool? isSelected,
    this.planFeatures,
  }) : isSelected = isSelected ?? false;

  factory SubscriptionPlansModel.fromJson(Map<String, dynamic> json) =>
      SubscriptionPlansModel(
        id: json["id"],
        title: json["title"],
        description: json["description"],
        amount: json["amount"],
        duration: json["duration"],
        importance: json["importance"],
        isSelected: json["isSelected"],
        planFeatures: json["plan_features"] == null
            ? []
            : List<String>.from(json["plan_features"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "description": description,
        "amount": amount,
        "duration": duration,
        "importance": importance,
        "isSelected": isSelected,
        "plan_features": planFeatures == null
            ? []
            : List<dynamic>.from(planFeatures!.map((x) => x)),
      };
}

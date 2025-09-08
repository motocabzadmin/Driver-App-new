// To parse this JSON data, do
//
//     final rewardPackageModel = rewardPackageModelFromJson(jsonString);

import 'dart:convert';

RewardPackageModel rewardPackageModelFromJson(String str) => RewardPackageModel.fromJson(json.decode(str));

String rewardPackageModelToJson(RewardPackageModel data) => json.encode(data.toJson());

class RewardPackageModel {
    String? type;
    String? point;
    String? statement;
    String? description;

    RewardPackageModel({
        this.type,
        this.point,
        this.statement,
        this.description,
    });

    factory RewardPackageModel.fromJson(Map<String, dynamic> json) => RewardPackageModel(
        type: json["type"],
        point: json["point"],
        statement: json["statement"],
        description: json["description"],
    );

    Map<String, dynamic> toJson() => {
        "type": type,
        "point": point,
        "statement": statement,
        "description": description,
    };
}

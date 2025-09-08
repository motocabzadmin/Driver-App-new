// To parse this JSON data, do
//
//     final vehicleModels = vehicleModelsFromJson(jsonString);

import 'dart:convert';

VehicleModels vehicleModelsFromJson(String str) => VehicleModels.fromJson(json.decode(str));

String vehicleModelsToJson(VehicleModels data) => json.encode(data.toJson());

class VehicleModels {
    String? brandId;
    String? id;
    String? name;

    VehicleModels({
        this.brandId,
        this.id,
        this.name,
    });

    factory VehicleModels.fromJson(Map<String, dynamic> json) => VehicleModels(
        brandId: json["brandId"],
        id: json["id"],
        name: json["name"],
    );

    Map<String, dynamic> toJson() => {
        "brandId": brandId,
        "id": id,
        "name": name,
    };
}

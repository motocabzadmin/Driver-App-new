// To parse this JSON data, do
//
//     final vehicleColorModel = vehicleColorModelFromJson(jsonString);

import 'dart:convert';

VehicleColorModel vehicleColorModelFromJson(String str) => VehicleColorModel.fromJson(json.decode(str));

String vehicleColorModelToJson(VehicleColorModel data) => json.encode(data.toJson());

class VehicleColorModel {
    String? id;
    String? hex;
    String? name;

    VehicleColorModel({
        this.id,
        this.hex,
        this.name,
    });

    factory VehicleColorModel.fromJson(Map<String, dynamic> json) => VehicleColorModel(
        id: json["id"],
        hex: json["hex"],
        name: json["name"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "hex": hex,
        "name": name,
    };
}
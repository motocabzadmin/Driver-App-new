import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:driver/utils/convert_values.dart';

class LeastCurrentBid {
  String? driverId;
  double? bidAmount;
  Timestamp? updatedAt;

  LeastCurrentBid({
    this.driverId,
    this.bidAmount,
    this.updatedAt,
  });

  /// Factory constructor to create a  from a JSON map
  factory LeastCurrentBid.fromJson(Map<String, dynamic> json) =>
      LeastCurrentBid(
        driverId: json['driverId'],
        bidAmount: parseDouble(json['bidAmount'].toString()),
        updatedAt: json['updatedAt'],
      );

  /// Convert the model to a JSON map
  Map<String, dynamic> toJson() => {
        'driverId': driverId,
        'bidAmount': bidAmount,
        'updatedAt': updatedAt,
      };
}

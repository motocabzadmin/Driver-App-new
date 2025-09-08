import 'package:cloud_firestore/cloud_firestore.dart';

class TransferAmountModel {
  String? amount;
  Timestamp? createdDate;
  String? id;
  String? userId;
  String? driverName;
  String? driverEmail;
  String? driverPhoneNumber;
  String? vehicleName;
  String? vehiclePlateNumber;
  String? status;
  String? adminNote;
  String? driverCountryCode;
  String? driverNumber;

  TransferAmountModel({
    this.amount,
    this.createdDate,
    this.id,
    this.userId,
    this.driverName,
    this.driverEmail,
    this.driverPhoneNumber,
    this.vehicleName,
    this.vehiclePlateNumber,
    this.status,
    this.adminNote,
    this.driverCountryCode,
    this.driverNumber,
  });

  factory TransferAmountModel.fromJson(Map<String, dynamic> json) =>
      TransferAmountModel(
        amount: json['amount'],
        createdDate: json['createdDate'],
        id: json['id'],
        userId: json['userId'],
        driverName: json['driverName'],
        driverEmail: json['driverEmail'],
        driverPhoneNumber: json['driverPhoneNumber'],
        vehicleName: json['vehicleName'],
        vehiclePlateNumber: json['vehiclePlateNumber'],
        status: json['status'],
        adminNote: json['adminNote'],
        driverCountryCode: json['driverCountryCode'],
        driverNumber: json['driverNumber'],
      );

  Map<String, dynamic> toJson() => {
        'amount': amount,
        'createdDate': createdDate,
        'id': id,
        'userId': userId,
        'driverName': driverName,
        'driverEmail': driverEmail,
        'driverPhoneNumber': driverPhoneNumber,
        'vehicleName': vehicleName,
        'vehiclePlateNumber': vehiclePlateNumber,
        'status': status,
        'adminNote': adminNote,
        'driverCountryCode': driverCountryCode,
        'driverNumber': driverNumber,
      };
}

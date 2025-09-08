import 'package:cloud_firestore/cloud_firestore.dart';

class WithDrawHistoryModel {
  String? amount;
  Timestamp? createdDate;
  String? id;
  String? userId;
  String? adminNote;
  String? note;
  Timestamp? paymentDate;
  String? paymentStatus;

  WithDrawHistoryModel({
    this.amount,
    this.createdDate,
    this.id,
    this.userId,
    this.adminNote,
    this.note,
    this.paymentDate,
    this.paymentStatus
  });

  factory WithDrawHistoryModel.fromJson(Map<String, dynamic> json) =>
      WithDrawHistoryModel(
        amount: json['amount'],
        createdDate: json['createdDate'],
        id: json['id'],
        userId: json['userId'],
        adminNote: json['adminNote'],
        note: json['note'],
        paymentDate: json['paymentDate'],
        paymentStatus: json['paymentStatus'],
      );

  Map<String, dynamic> toJson() => {
    'amount': amount,
    'createdDate': createdDate,
    'id': id,
    'userId': userId,
    'adminNote': adminNote,
    'note': note,
    'paymentDate': paymentDate,
    'paymentStatus': paymentStatus,
  };
}

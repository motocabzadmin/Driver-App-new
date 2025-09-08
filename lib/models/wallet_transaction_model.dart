import 'package:cloud_firestore/cloud_firestore.dart';

class WalletTransactionModel {
  String? amount;
  Timestamp? createdDate;
  String? id;
  String? userId;
  String? transactionId;
  String? paymentType;
  String? note;
  String? orderType;
  String? userType;
  String? cardNumber;

  WalletTransactionModel(
      {this.amount,
      this.createdDate,
      this.id,
      this.userId,
      this.transactionId,
      this.paymentType,
      this.note,
      this.orderType,
      this.cardNumber,
      this.userType});

  factory WalletTransactionModel.fromJson(Map<String, dynamic> json) =>
      WalletTransactionModel(
        amount: json['amount'],
        createdDate: json['createdDate'],
        id: json['id'],
        userId: json['userId'],
        transactionId: json['transactionId'],
        paymentType: json['paymentType'],
        note: json['note'],
        orderType: json['orderType'],
        userType: json['userType'],
        cardNumber: json['cardNumber'],
      );

  Map<String, dynamic> toJson() => {
        'amount': amount,
        'createdDate': createdDate,
        'id': id,
        'userId': userId,
        'transactionId': transactionId,
        'paymentType': paymentType,
        'note': note,
        'orderType': orderType,
        'userType': userType,
        'cardNumber': cardNumber,
      };
}

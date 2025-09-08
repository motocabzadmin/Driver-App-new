// To parse this JSON data, do
//
//     final bankDetailsModel = bankDetailsModelFromJson(jsonString);

import 'dart:convert';

BankDetailsModel bankDetailsModelFromJson(String str) => BankDetailsModel.fromJson(json.decode(str));

String bankDetailsModelToJson(BankDetailsModel data) => json.encode(data.toJson());

class BankDetailsModel {
    String? userId;
    String? bankName;
    String? holderName;
    String? branchName;
    String? accountNumber;
    String? otherInformation;

    BankDetailsModel({
        this.userId,
        this.bankName,
        this.holderName,
        this.branchName,
        this.accountNumber,
        this.otherInformation,
    });

    factory BankDetailsModel.fromJson(Map<String, dynamic> json) => BankDetailsModel(
        userId: json["userId"],
        bankName: json["bankName"],
        holderName: json["holderName"],
        branchName: json["branchName"],
        accountNumber: json["accountNumber"],
        otherInformation: json["otherInformation"],
    );

    Map<String, dynamic> toJson() => {
        "userId": userId,
        "bankName": bankName,
        "holderName": holderName,
        "branchName": branchName,
        "accountNumber": accountNumber,
        "otherInformation": otherInformation,
    };
}

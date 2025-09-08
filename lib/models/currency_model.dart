import 'package:cloud_firestore/cloud_firestore.dart';

class CurrencyModel {
  Timestamp? createdAt;
  String? symbol;
  String? code;
  bool? enable;
  bool? symbolAtRight;
  String? name;
  int? decimalDigits;
  String? id;
  Timestamp? updatedAt;

  CurrencyModel(
      {this.createdAt,
      this.symbol,
      this.code,
      this.enable,
      this.symbolAtRight,
      this.name,
      this.decimalDigits,
      this.id,
      this.updatedAt});

  factory CurrencyModel.fromJson(Map<String, dynamic> json) => CurrencyModel(
    createdAt : json['createdAt'],
    symbol : json['symbol'],
    code : json['code'],
    enable : json['enable'],
    symbolAtRight : json['symbolAtRight'],
    name : json['name'],
    decimalDigits : json['decimalDigits'] != null
        ? int.parse(json['decimalDigits'].toString())
        : 2,
    id : json['id'],
    updatedAt : json['updatedAt'],
  );

  Map<String, dynamic> toJson() => {
    'createdAt' : createdAt,
    'symbol' : symbol,
    'code' : code,
    'enable' : enable,
    'symbolAtRight' : symbolAtRight,
    'name' : name,
    'decimalDigits' : decimalDigits,
    'id' : id,
    'updatedAt' : updatedAt,
  };
}

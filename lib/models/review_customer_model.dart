import 'package:cloud_firestore/cloud_firestore.dart';

class ReviewCustomerModel {
  double? rating;
  String? id;
  String? customerId;
  String? driverId;
  String? reviewerName;
  String? comment;
  Timestamp? date;

  ReviewCustomerModel(
      {this.rating,
      this.id,
      this.customerId,
      this.driverId,
      this.reviewerName,
      String? comment,
      this.date})
      : comment = comment ?? '';

  factory ReviewCustomerModel.fromJson(Map<String, dynamic> json) =>
      ReviewCustomerModel(
        rating: double.parse((json['rating'] ?? 0).toString()),
        id: json['id'],
        customerId: json['customerId'],
        driverId: json['driverId'],
        comment: json['comment'],
        reviewerName: json['reviewerName'],
        date: json['date'],
      );

  Map<String, dynamic> toJson() => {
        'rating': rating,
        'id': id,
        'customerId': customerId,
        'driverId': driverId,
        'comment': comment,
        'reviewerName': reviewerName,
        'date': date,
      };
}

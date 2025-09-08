import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:driver/models/review_customer_model.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/fire_store_utils.dart';
import 'package:driver/views/widgets/loader_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RatingController extends GetxController {
  ReviewCustomerModel reviewCustomerModel = ReviewCustomerModel();
  TextEditingController commentController = TextEditingController();

  setReviewModel(ReviewCustomerModel reviewModel) {
    reviewCustomerModel = reviewModel;
    Future.delayed(Duration.zero, () => update());
  }

  /*==========================================================================>
    Loading
  <===========================================================================*/
  bool? isLoading;
  setLoading(bool value) {
    isLoading = value;
    if (value) {
      loaderDialog();
    } else {
      Get.back();
    }
  }

  // Rating the passenger
  double passengerRating = 0.0;
  setPassengerRating(double rating) {
    passengerRating = rating;
    update();
  }

  onRatingComplete() async {
    reviewCustomerModel.rating = passengerRating;
    reviewCustomerModel.date = Timestamp.now();
    reviewCustomerModel.comment = commentController.text;
    reviewCustomerModel.reviewerName = Constants.driverFullName;
    setLoading(true);
    try {
      await FireStoreUtils.setReview(reviewCustomerModel);
      passengerRating = 0.0;
      update();
      setLoading(false);
      Get.back();
    } catch (e) {
      setLoading(false);
      debugPrint("Errorr===========>$e");
    }
  }
}

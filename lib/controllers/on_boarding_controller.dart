import 'package:driver/helper/router_helper.dart';
import 'package:driver/models/custom_models/onboarding_model.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnBoardingController extends GetxController {
  final PageController pageController = PageController(initialPage: 0);

  int currentPage = 0;
  int totalPages = 3;

  List<OnBoardingModel> onBoardingModel = [
    OnBoardingModel(
        title: Constants.receiveRideAlerts, 
        description: Constants.onBoardingDescription1,
        image: Images.onBoardingImage1,),
    OnBoardingModel(
        title: Constants.respondToRequests,
        description: Constants.onBoardingDescription2,
        image: Images.onBoardingImage2,),
    OnBoardingModel(
        title: Constants.completeTheRide,
        description: Constants.onBoardingDescription3,
        image: Images.onBoardingImage3,),
  ];

  void nextPageBySlide(int page) {
    currentPage = page;
    update();
  }

  void nextPageByButton() {
    if (currentPage < totalPages - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      update();

    } else {
      // Go to Login
      Get.offAllNamed(RouterHelper.signUpScreen);
      // updateFullPhoneNumber();
    }
  }

  // Future<void> updateFullPhoneNumber() async {
  //   final driverUserCollection = FirebaseFirestore.instance.collection('users');
  //   try {
  //     final snapshot = await driverUserCollection.get();

  //     if (snapshot.docs.isEmpty) {
  //       debugPrint('No documents found in the collection.');
  //       return;
  //     }
  //     for (var doc in snapshot.docs) {
  //       final data = doc.data();
  //       final countryCode = data['countryCode'] as String?;
  //       final phoneNumber = data['phoneNumber'] as String?;
  //       if (countryCode != null && phoneNumber != null) {
  //         final fullPhoneNumber = '$countryCode$phoneNumber';
  //         await doc.reference.update({'fullPhoneNumber': fullPhoneNumber});
  //         debugPrint('Updated document ${doc.id} with fullPhoneNumber: $fullPhoneNumber');
  //       } else {
  //         await doc.reference.delete();
  //         debugPrint('Skipping document ${doc.id} due to missing fields.');
  //       }
  //     }

  //     debugPrint('Successfully updated all documents with fullPhoneNumber.');
  //   } catch (e) {
  //     debugPrint('Error updating fullPhoneNumber: $e');
  //   }
  // }

}

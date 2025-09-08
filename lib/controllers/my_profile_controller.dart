import 'dart:io';

import 'package:country_code_picker/country_code_picker.dart';
import 'package:driver/helper/connection_checker.dart';
import 'package:driver/models/driver_user_model.dart';
import 'package:driver/models/review_customer_model.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/fire_store_utils.dart';
import 'package:driver/utils/upload_media.dart';
import 'package:driver/views/widgets/loader_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyProfileController extends GetxController {
  @override
  onInit() {
    Future.delayed(Duration.zero, () => getDriver());
    customCountryList.sort((a, b) =>
        a.name!.toLowerCase().trim().compareTo(b.name!.toLowerCase().trim()));
    super.onInit();
  }
  /*=======================================================================
  Scafold Key 
  ========================================================================*/

  GlobalKey<ScaffoldState> myprofileScaffoldKey = GlobalKey<ScaffoldState>();
  GlobalKey<FormState> updateProfileFormKey = GlobalKey<FormState>();

  // on Side Menu Open
  onSideMenuTap() async {
    if (myprofileScaffoldKey.currentState!.isDrawerOpen) {
      myprofileScaffoldKey.currentState!.closeDrawer();
    } else {
      myprofileScaffoldKey.currentState!.openDrawer();
    }
    debugPrint("Side Menu");
  }

  /*=======================================================================
  TextFields  
  ========================================================================*/
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController emailController = TextEditingController();

  // File? profileImage;

  setProfileImage(File? image) async {
    setLoading(true);
    final hasInternet = await checkInternet(() => setProfileImage(image));
    if (!hasInternet) {
      setLoading(false);
      return;
    }

    if (image != null) {
      String imageURL =
          await UploadMedia.uploadUserImageToFireStorage(image: image);
      bool isUpdated =
          await FireStoreUtils.updateDriverProfilePicture(imageURL);
      if (isUpdated) {
        driverUserModel.profilePic = imageURL;
        update();
      }
      setLoading(false);
      debugPrint("Image Path Access from Main File => ${image.path}");
      debugPrint(
          "Image Path Access from UserModel => ${driverUserModel.profilePic}");
    } else {
      setLoading(false);
    }
  }

  List<CountryCode> customCountryList = [
    CountryCode(
      code: "ET",
      dialCode: "+251",
      name: Constants.ethiopia,
    ),
    CountryCode(
      code: "GH",
      dialCode: "+233",
      name: Constants.ghana,
    ),
    CountryCode(
      code: "KE",
      dialCode: "+254",
      name: Constants.kenya,
    ),
    CountryCode(
      code: "NG",
      dialCode: "+234",
      name: Constants.nigeria,
    ),
    CountryCode(
      code: "PK",
      dialCode: "+92",
      name: Constants.pakistan,
    ),
    CountryCode(
      code: "ZA",
      dialCode: "+27",
      name: Constants.southAfrica,
    ),
    CountryCode(
      code: "UG",
      dialCode: "+256",
      name: Constants.uganda,
    ),
    CountryCode(
      code: "US",
      dialCode: "+1",
      name: Constants.unitedState,
    ),
    // Add more countries as needed
  ];
  int getPhoneNumberCount(String value) {
    // Determine the max length based on country code
    return value == "+92" || value == "+254" || value == "+1"
        ? 10
        : value == "+251" ||
                value == "+233" ||
                value == "+27" ||
                value == "+256"
            ? 9
            : value == "+234"
                ? 11
                : 0; // Default case, you may adjust for other countries
  }

  /*=======================================================================
  Chack if name is updated  
  ========================================================================*/
  bool isNameUpdated = false;
  checkIsNameUpdated() {
    if (driverUserModel.firstName != firstNameController.text.trim()) {
      isNameUpdated = true;
    } else if (driverUserModel.lastName != lastNameController.text.trim()) {
      isNameUpdated = true;
    } else {
      isNameUpdated = false;
    }
    update();
  }

  /*=======================================================================
  Loading  
  ========================================================================*/
  bool? isLoading;
  setLoading(bool value) {
    isLoading = value;
    if (value) {
      loaderDialog();
    } else {
      Get.back();
    }
  }

  /*=======================================================================
  Get Driver  
  ========================================================================*/
  MyDriverUserModel driverUserModel = MyDriverUserModel();

  Future<void> getDriver() async {
    setLoading(true);
    final hasInternet = await checkInternet(() => getDriver());
    if (!hasInternet) {
      setLoading(false);
      return;
    }

    try {
      driverUserModel = await FireStoreUtils.getCurrentDriver();
      firstNameController.text = driverUserModel.firstName ?? '';
      lastNameController.text = driverUserModel.lastName ?? '';
      phoneNumberController.text = driverUserModel.phoneNumber ?? '';
      emailController.text = driverUserModel.email ?? '';
      Constants.driverPic = driverUserModel.profilePic ?? '';
      Constants.isDriverDocumentVerified =
          driverUserModel.isDocumnetVerified ?? false;
      Constants.driverFirstName =
          driverUserModel.firstName ?? Constants.anonymous.tr;
      Constants.driverFullName =
          driverUserModel.fullName ?? Constants.anonymous.tr;
      Constants.driverReviewsSum = (driverUserModel.reviewsSum ?? 0.0)
          .toString(); // It Must be 0-5 in between
      Constants.driverReviewsCount =
          (driverUserModel.reviewsCount ?? 0).toString();
      Constants.driverSubscriptionModel =
          driverUserModel.driverSubscription ?? DriverSubscriptionModel();
      debugPrint("Driver User Fetched");

      setLoading(false);
      update(); // Notify listeners to update the UI
    } catch (e) {
      setLoading(false);
      debugPrint("Error fetching Driver orders: $e");
    }
  }

  /*=======================================================================
  Update Driver  
  ========================================================================*/
  Future<void> updateDriver() async {
    setLoading(true);
    final hasInternet = await checkInternet(() => updateDriver());
    if (!hasInternet) {
      setLoading(false);
      return;
    }
    bool isUpdated = await FireStoreUtils.updateDriverName(
        firstNameController.text.trim(), lastNameController.text.trim());
    if (isUpdated) {
      driverUserModel.firstName = firstNameController.text.trim();
      driverUserModel.lastName = lastNameController.text.trim();
      driverUserModel.fullName =
          "${firstNameController.text.trim()} ${lastNameController.text.trim()}";
      Constants.driverFirstName =
          driverUserModel.firstName ?? Constants.anonymous.tr;
      Constants.driverFullName =
          driverUserModel.fullName ?? Constants.anonymous.tr;
    }
    try {
      setLoading(false);
      update(); // Notify listeners to update the UI
    } catch (e) {
      setLoading(false);
      debugPrint("Error Updating Driver orders: $e");
    }
  }

  /*=======================================================================
    Rider's Ratings  
  ========================================================================*/
  int totalRides = 0;
  List<ReviewCustomerModel> reviewModelList = [];
  Future getDriverRating() async {
    setLoading(true);
    final hasInternet = await checkInternet(() => getDriverRating());
    if (!hasInternet) {
      setLoading(false);
      return;
    }
    try {
      totalRides = await FireStoreUtils.getDriverTotalRides();
      reviewModelList = await FireStoreUtils.getDriverRatings();
      setLoading(false);
    } catch (error) {
      totalRides = 0;
      reviewModelList = [];
      setLoading(false);
      debugPrint("Errror : $error");
    }
  }
}

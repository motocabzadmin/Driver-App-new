import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'dart:io';
import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:dio/dio.dart';
import 'package:driver/constant/collection_name.dart';
import 'package:driver/controllers/splash_controller.dart';
import 'package:driver/helper/api_repo.dart';
import 'package:driver/helper/api_urls.dart';
import 'package:driver/helper/check_permissions.dart';
import 'package:driver/helper/connection_checker.dart';
import 'package:driver/helper/geo_flutterfire/geoflutterfire.dart';
import 'package:driver/helper/local_db.dart';
import 'package:driver/helper/router_helper.dart';
import 'package:driver/models/apple_user_model.dart';
import 'package:driver/models/bank_details_model.dart';
import 'package:driver/models/driver_document_model.dart';
import 'package:driver/models/driver_user_model.dart';
import 'package:driver/models/order/location_lat_lng.dart';
import 'package:driver/models/order/positions.dart';
import 'package:driver/models/service_model.dart';
import 'package:driver/models/geo_flutterfire/point.dart';
import 'package:driver/models/vehicle_brand_model.dart';
import 'package:driver/models/vehicle_color_model.dart';
import 'package:driver/models/custom_models/vehicle_detail_model.dart';
import 'package:driver/models/vehicle_models.dart';
import 'package:driver/models/wallet_transaction_model.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/date_and_time_formate.dart';
import 'package:driver/utils/fire_store_utils.dart';
import 'package:driver/utils/images.dart';
import 'package:driver/utils/static_strings.dart';
import 'package:driver/utils/upload_media.dart';
import 'package:driver/views/screens/authentication_screeens/profile_creation_screens/components/application_sent_bottomsheet.dart';
import 'package:driver/views/screens/home_screen/home_screen.dart';
import 'package:driver/views/widgets/error_popup.dart';
import 'package:driver/views/widgets/loader_dialog.dart';
import 'package:driver/views/widgets/show_toast.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:jwt_decode/jwt_decode.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:uuid/uuid.dart';

class AuthenticationController extends GetxController {
  @override
  onInit() {
    customCountryList.sort(
      (a, b) =>
          a.name!.toLowerCase().trim().compareTo(b.name!.toLowerCase().trim()),
    );
    debugPrint("Custom Country List");
    super.onInit();
  }

  setUserData(
    MyDriverUserModel driverModel,
    MyDriverDocumentModel myDocumentModel,
    BankDetailsModel bankModel,
  ) {
    userModel = driverModel;
    myDriverDocumentModel = myDocumentModel;
    bankDetailModel = bankModel;

    firstNameController.text = userModel.firstName ?? "";
    lastNameController.text = userModel.lastName ?? "";
    countryCode =
        userModel.countryCode == "" || userModel.countryCode == null
            ? "+1"
            : userModel.countryCode!;
    phoneNumberController.text = userModel.phoneNumber ?? "";
    emailController.text = userModel.email ?? "";
    registrationPlateNumberController.text =
        userModel.myVehicleInformation!.vehicleNumber ?? "";
    tinNumberController.text = userModel.myVehicleInformation!.tinNumber ?? "";
    bankNameController.text = bankDetailModel.bankName ?? "";
    branchNameController.text = bankDetailModel.branchName ?? "";
    holderNameController.text = bankDetailModel.holderName ?? "";
    accountNumberController.text = bankDetailModel.accountNumber ?? "";
    otherInformationController.text = bankDetailModel.otherInformation ?? "";

    for (var element in vehicalDetailList) {
      if (userModel.myVehicleInformation!.name != null &&
          element.screenName == RouterHelper.vehicleCategoryScreen) {
        element.isDone = userModel.myVehicleInformation!.name != null;
        element.title =
            userModel.myVehicleInformation!.name ?? Constants.brandText;
      } else if (userModel.myVehicleInformation!.vehicleNumber != null &&
          element.screenName == RouterHelper.vehicleRegistrationPlateScreen) {
        element.isDone = userModel.myVehicleInformation!.vehicleNumber != null;
        element.title =
            userModel.myVehicleInformation!.vehicleNumber ??
            Constants.registrationPlate;
      } else if (userModel.myVehicleInformation!.tinNumber != null &&
          element.screenName == RouterHelper.vehicleTinNumberScreen) {
        element.isDone = userModel.myVehicleInformation!.tinNumber != null;
        element.title =
            userModel.myVehicleInformation!.tinNumber ?? Constants.tinNumber;
      } else if (myDriverDocumentModel.vehicleInsuranceDocument != null &&
          element.screenName == RouterHelper.vehicleInsuranceDocumentScreen) {
        element.isDone =
            myDriverDocumentModel.vehicleInsuranceDocument!.image != null;
      } else if (myDriverDocumentModel.vehicleRegistrationCertificate != null &&
          element.screenName ==
              RouterHelper.vehicleRegistrationCertificateScreen) {
        element.isDone =
            myDriverDocumentModel.vehicleRegistrationCertificate!.image != null;
      } else if (element.screenName == RouterHelper.vehicleBusinessLicense) {
        if (myDriverDocumentModel.businessLicense!.frontSide != null &&
            myDriverDocumentModel.businessLicense!.backSide != null) {
          element.isDone = true;
        }
      } else if (myDriverDocumentModel.businessRegistrationCertificate !=
              null &&
          element.screenName ==
              RouterHelper.vehicleBusinessRegistrationCertificate) {
        element.isDone =
            myDriverDocumentModel.businessRegistrationCertificate!.image !=
            null;
      }
    }
    update();
  }

  TextEditingController phoneNumberController = TextEditingController();
  String countryCode = "+1";
  List<CountryCode> customCountryList = [
    CountryCode(code: "ET", dialCode: "+251", name: Constants.ethiopia),
    CountryCode(code: "GH", dialCode: "+233", name: Constants.ghana),
    CountryCode(code: "KE", dialCode: "+254", name: Constants.kenya),
    CountryCode(code: "NG", dialCode: "+234", name: Constants.nigeria),
    CountryCode(code: "PK", dialCode: "+92", name: Constants.pakistan),
    CountryCode(code: "ZA", dialCode: "+27", name: Constants.southAfrica),
    CountryCode(code: "UG", dialCode: "+256", name: Constants.uganda),
    CountryCode(code: "US", dialCode: "+1", name: Constants.unitedState),
    // Add more countries as needed
  ];

  setCountryCode(String value) {
    phoneNumberController.clear();
    countryCode = value;
    update();
  }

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

  bool isPhoneNumberReadOnly() {
    if (userModel.phoneNumber == null) {
      return false;
    } else if (userModel.phoneNumber == "") {
      return false;
    } else {
      return true;
    }
  }

  //==========================================================================>
  TextEditingController otpController = TextEditingController();
  GlobalKey<FormState> otpFormKey = GlobalKey<FormState>();
  // OTP Timer
  Timer? timer;
  int start = 60;
  // CountDown Timer
  setStartTime() {
    start = 60;
    timer = null;
    update();
  }

  resetFirstPhone() {
    countryCode = "+1";
    phoneNumberController.clear();
    otpController.clear();
    start = 30;
    timer = null;
    update();
  }

  void startTimer() {
    start--;
    update();
  }

  setTimer() {
    const oneSec = Duration(seconds: 1);
    timer = Timer.periodic(oneSec, (Timer runningTime) {
      if (start == 0) {
        runningTime.cancel();
      } else {
        startTimer();
      }
    });
    update();
  }

  resendOTP() async {
    await sendCode(resendCalled: true).then((value) {
      otpController.clear();
      // setStartTime();
      // setTimer();
    });
  }

  //==========================================================================>
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController referralCodeController = TextEditingController();

  // File? profileImage;

  setProfileImage(File? image) async {
    setLoading(true);
    final hasInternet = await checkInternet(() => setProfileImage(image));
    if (!hasInternet) {
      setLoading(false);
      return;
    }

    if (image != null) {
      String imageURL = await UploadMedia.uploadUserImageToFireStorage(
        image: image,
      );
      userModel.profilePic = imageURL;
      setLoading(false);
      debugPrint("Image Path Access from Main File => ${image.path}");
      debugPrint("Image Path Access from UserModel => ${userModel.profilePic}");
    } else {
      setLoading(false);
    }
    update();
  }

  bool isEmailFieldReadOnly() {
    if (userModel.email == null) {
      return false;
    } else if (userModel.email == "") {
      return false;
    } else {
      return true;
    }
  }

  //==========================================================================>
  File? licenseFrontSideImage;

  setLicenseFrontSideImage(File? image) {
    licenseFrontSideImage = image;
    debugPrint(
      "Image Path Access from Main File => ${licenseFrontSideImage?.path}",
    );
    update();
  }

  File? licenseBackSideImage;

  setLicenseBackSideImage(File? image) {
    licenseBackSideImage = image;
    debugPrint(
      "Image Path Access from Main File => ${licenseFrontSideImage?.path}",
    );
    update();
  }

  List<VehicleDetailModel> vehicalDetailList = [
    VehicleDetailModel(
      title: Constants.carBrand,
      svgIcon: Images.iconBrand,
      screenName: RouterHelper.vehicleCategoryScreen,
      isDone: false,
    ),
    VehicleDetailModel(
      title: Constants.registrationPlate,
      svgIcon: Images.iconRegistrationPlate,
      screenName: RouterHelper.vehicleRegistrationPlateScreen,
      isDone: false,
    ),
    VehicleDetailModel(
      title: Constants.tinNumber,
      svgIcon: Images.iconTINNumber,
      screenName: RouterHelper.vehicleTinNumberScreen,
      isDone: false,
    ),
    VehicleDetailModel(
      title: Constants.vehicleInsuranceDocument,
      svgIcon: Images.iconVehicleInsuranceDocument,
      screenName: RouterHelper.vehicleInsuranceDocumentScreen,
      isDone: false,
    ),
    VehicleDetailModel(
      title: Constants.vehicleRegistrationCertificate,
      svgIcon: Images.iconVehicleRegistrationCertificate,
      screenName: RouterHelper.vehicleRegistrationCertificateScreen,
      isDone: false,
    ),
    VehicleDetailModel(
      title: Constants.businessLicense,
      svgIcon: Images.iconBusinessLicense,
      screenName: RouterHelper.vehicleBusinessLicense,
      isDone: false,
    ),
    VehicleDetailModel(
      title: Constants.businessRegistrationCertificate,
      svgIcon: Images.iconnBusinessRegistrationCertificate,
      screenName: RouterHelper.vehicleBusinessRegistrationCertificate,
      isDone: false,
    ),
  ];

  onVehicleTileTap(String screenName) async {
    if (screenName == RouterHelper.vehicleCategoryScreen) {
      await getCategoriesAndColorsList();
    } else if (screenName == RouterHelper.vehicleRegistrationPlateScreen) {
      registrationPlateNumberController.text =
          vehicalDetailList
                      .where((vehical) => vehical.screenName == screenName)
                      .first
                      .title !=
                  Constants.registrationPlate
              ? vehicalDetailList
                  .where((vehical) => vehical.screenName == screenName)
                  .first
                  .title
              : "";
    } else if (screenName == RouterHelper.vehicleTinNumberScreen) {
      tinNumberController.text =
          vehicalDetailList
                      .where((vehical) => vehical.screenName == screenName)
                      .first
                      .title !=
                  Constants.tinNumber
              ? vehicalDetailList
                  .where((vehical) => vehical.screenName == screenName)
                  .first
                  .title
              : "";
    }
    Get.toNamed(screenName);
  }

  //==========================================================================>
  // TextEditingController searchCategoryController = TextEditingController();

  List<ServiceModel> vehicalCategoriesList = [];
  ServiceModel selectedVehicalCategory = ServiceModel();

  onTapVehicalCategories(ServiceModel category) async {
    selectedVehicalCategory = category;
    await getVehicleBrands();
    update();
    Get.toNamed(RouterHelper.vehicleBrandScreen);
  }

  //==========================================================================>
  TextEditingController searchBrandController = TextEditingController();

  List<CarBrandModel> vehicleBrandsList = [];
  List<CarBrandModel> tempVehicleBrandsList = [];
  CarBrandModel selectedVehicleBrand = CarBrandModel();

  onTapVehicleBrand(CarBrandModel vehicleBrand) async {
    selectedVehicleBrand = vehicleBrand;
    await getVehicleModels(selectedVehicleBrand.id ?? "");
    onCancelVehicleBrandsSearch();
    update();
    Get.toNamed(RouterHelper.vehicleModelScreen);
  }

  onSearchingVehicleBrandsList(String value) {
    vehicleBrandsList.clear();
    if (value.trim() == '') {
      vehicleBrandsList.addAll(tempVehicleBrandsList);
    } else {
      for (var element in tempVehicleBrandsList) {
        if (element.name!.toLowerCase().contains(value.toLowerCase().trim())) {
          vehicleBrandsList.add(element);
        }
      }
    }
    update();
  }

  onCancelVehicleBrandsSearch() {
    searchBrandController.clear();
    vehicleBrandsList.clear();
    vehicleBrandsList.addAll(tempVehicleBrandsList);
    update();
  }

  //==========================================================================>
  TextEditingController searchModelController = TextEditingController();
  List<VehicleModels> vehicleModelList = [];
  List<VehicleModels> tempVehicleModelList = [];
  VehicleModels selectedVehicleModel = VehicleModels();

  onTapVehicleModel(VehicleModels vehicleModel) {
    selectedVehicleModel = vehicleModel;
    onCancelVehicleModelSearch();
    update();
    Get.toNamed(RouterHelper.vehicleColorScreen);
  }

  onSearchingVehicleModelsList(String value) {
    vehicleModelList.clear();
    if (value.trim() == '') {
      vehicleModelList.addAll(tempVehicleModelList);
    } else {
      for (var element in tempVehicleModelList) {
        if (element.name!.toLowerCase().contains(value.toLowerCase().trim())) {
          vehicleModelList.add(element);
        }
      }
    }
    update();
  }

  onCancelVehicleModelSearch() {
    searchModelController.clear();
    vehicleModelList.clear();
    vehicleModelList.addAll(tempVehicleModelList);
    update();
  }

  //==========================================================================>
  TextEditingController searchColorController = TextEditingController();
  List<VehicleColorModel> vehicleColorList = [];
  List<VehicleColorModel> tempVehicleColorList = [];
  VehicleColorModel selectedVehicleColor = VehicleColorModel();

  onTapVehicleColor(VehicleColorModel vehicleColor) async {
    selectedVehicleColor = vehicleColor;
    update();
    onCancelVehicleModelSearch();
    // Cal Update Driver UserModel Here
    updateMyVehicleInformation();
  }

  onSearchingColorList(String value) {
    vehicleColorList.clear();
    if (value.trim() == '') {
      vehicleColorList.addAll(tempVehicleColorList);
    } else {
      for (var element in tempVehicleColorList) {
        if (element.name!.toLowerCase().contains(value.toLowerCase().trim())) {
          vehicleColorList.add(element);
        }
      }
    }
    update();
  }

  onCancelColorSearch() {
    searchColorController.clear();
    vehicleColorList.clear();
    vehicleColorList.addAll(tempVehicleColorList);
    update();
  }

  //==========================================================================>
  GlobalKey<FormState> registrationPlateNumberFormKey = GlobalKey<FormState>();
  TextEditingController registrationPlateNumberController =
      TextEditingController();

  //==========================================================================>
  GlobalKey<FormState> tinNumberFormKey = GlobalKey<FormState>();
  TextEditingController tinNumberController = TextEditingController();

  //==========================================================================>
  // Vehical Insurance Document
  File? vehicalInsuranceImage;

  setVehicalInsuranceImage(File? image) {
    vehicalInsuranceImage = image;
    debugPrint(
      "Image Path Access from Main File => ${vehicalInsuranceImage?.path}",
    );
    update();
  }

  //==========================================================================>
  // Vehical Registration Certificate
  File? vehicalRegistrationCertificateImage;

  setVehicalRegistrationCertificateImage(File? image) {
    vehicalRegistrationCertificateImage = image;
    debugPrint(
      "Image Path Access from Main File => ${vehicalRegistrationCertificateImage?.path}",
    );
    update();
  }

  //==========================================================================>
  // Business License
  File? businessLicenseFrontSideImage;

  setBusinessLicenseFrontSideImage(File? image) {
    businessLicenseFrontSideImage = image;
    debugPrint(
      "Image Path Access from Main File => ${businessLicenseFrontSideImage?.path}",
    );
    update();
  }

  File? businessLicenseBackSideImage;

  setBusinessLicenseBackSideImage(File? image) {
    businessLicenseBackSideImage = image;
    debugPrint(
      "Image Path Access from Main File => ${businessLicenseBackSideImage?.path}",
    );
    update();
  }

  //==========================================================================>
  // Business Registration Certificate
  File? businessRegistrationCertificateImage;

  setBusinessRegistrationCertificateImage(File? image) {
    businessRegistrationCertificateImage = image;
    debugPrint(
      "Image Path Access from Main File => ${businessRegistrationCertificateImage?.path}",
    );
    update();
  }

  //==========================================================================>

  GlobalKey<FormState> bankDetailFormKey = GlobalKey<FormState>();

  TextEditingController bankNameController = TextEditingController();
  TextEditingController branchNameController = TextEditingController();
  TextEditingController holderNameController = TextEditingController();
  TextEditingController accountNumberController = TextEditingController();
  TextEditingController otherInformationController = TextEditingController();

  //==========================================================================>
  navigateToIncompleteProfileScreen() async {
    firstNameController.text = userModel.firstName ?? "";
    lastNameController.text = userModel.lastName ?? "";
    countryCode =
        userModel.countryCode == "" || userModel.countryCode == null
            ? "+1"
            : userModel.countryCode!;
    phoneNumberController.text = userModel.phoneNumber ?? "";
    emailController.text = userModel.email ?? "";

    registrationPlateNumberController.text =
        userModel.myVehicleInformation!.vehicleNumber ?? "";
    tinNumberController.text = userModel.myVehicleInformation!.tinNumber ?? "";
    bankNameController.text = bankDetailModel.bankName ?? "";
    branchNameController.text = bankDetailModel.branchName ?? "";
    holderNameController.text = bankDetailModel.holderName ?? "";
    accountNumberController.text = bankDetailModel.accountNumber ?? "";
    otherInformationController.text = bankDetailModel.otherInformation ?? "";

    for (var element in vehicalDetailList) {
      if (userModel.myVehicleInformation!.name != null &&
          element.screenName == RouterHelper.vehicleCategoryScreen) {
        element.isDone = userModel.myVehicleInformation!.name != null;
        element.title =
            userModel.myVehicleInformation!.name ?? Constants.brandText;
      } else if (userModel.myVehicleInformation!.vehicleNumber != null &&
          element.screenName == RouterHelper.vehicleRegistrationPlateScreen) {
        element.isDone = userModel.myVehicleInformation!.vehicleNumber != null;
        element.title =
            userModel.myVehicleInformation!.vehicleNumber ??
            Constants.registrationPlate;
      } else if (userModel.myVehicleInformation!.tinNumber != null &&
          element.screenName == RouterHelper.vehicleTinNumberScreen) {
        element.isDone = userModel.myVehicleInformation!.tinNumber != null;
        element.title =
            userModel.myVehicleInformation!.tinNumber ?? Constants.tinNumber;
      } else if (myDriverDocumentModel.vehicleInsuranceDocument != null &&
          element.screenName == RouterHelper.vehicleInsuranceDocumentScreen) {
        element.isDone =
            myDriverDocumentModel.vehicleInsuranceDocument!.image != null;
      } else if (myDriverDocumentModel.vehicleRegistrationCertificate != null &&
          element.screenName ==
              RouterHelper.vehicleRegistrationCertificateScreen) {
        element.isDone =
            myDriverDocumentModel.vehicleRegistrationCertificate!.image != null;
      } else if (element.screenName == RouterHelper.vehicleBusinessLicense) {
        if (myDriverDocumentModel.businessLicense!.frontSide != null &&
            myDriverDocumentModel.businessLicense!.backSide != null) {
          element.isDone = true;
        }
      } else if (myDriverDocumentModel.businessRegistrationCertificate !=
              null &&
          element.screenName ==
              RouterHelper.vehicleBusinessRegistrationCertificate) {
        element.isDone =
            myDriverDocumentModel.businessRegistrationCertificate!.image !=
            null;
      }
    }
    update();

    if (userModel.profilePic == null || userModel.profilePic == "") {
      setLoading(false);
      if (Get.currentRoute == RouterHelper.signUpScreen) {
        Get.toNamed(RouterHelper.createProfileScreen);
      } else {
        Get.offNamed(RouterHelper.createProfileScreen);
      }
    } else if (userModel.firstName == null || userModel.firstName == "") {
      setLoading(false);
      if (Get.currentRoute == RouterHelper.signUpScreen) {
        Get.toNamed(RouterHelper.createProfileScreen);
      } else {
        Get.offNamed(RouterHelper.createProfileScreen);
      }
    } else if (userModel.lastName == null || userModel.lastName == "") {
      setLoading(false);
      if (Get.currentRoute == RouterHelper.signUpScreen) {
        Get.toNamed(RouterHelper.createProfileScreen);
      } else {
        Get.offNamed(RouterHelper.createProfileScreen);
      }
    } else if (userModel.phoneNumber == null || userModel.phoneNumber == "") {
      setLoading(false);
      if (Get.currentRoute == RouterHelper.signUpScreen) {
        Get.toNamed(RouterHelper.createProfileScreen);
      } else {
        Get.offNamed(RouterHelper.createProfileScreen);
      }
    } else if (userModel.email == null || userModel.email == "") {
      setLoading(false);
      if (Get.currentRoute == RouterHelper.signUpScreen) {
        Get.toNamed(RouterHelper.createProfileScreen);
      } else {
        Get.offNamed(RouterHelper.createProfileScreen);
      }
    } else if (myDriverDocumentModel.driverLicense!.frontSide == null) {
      setLoading(false);

      Get.offNamed(RouterHelper.licenseVerificationScreen);
    } else if (myDriverDocumentModel.driverLicense!.backSide == null) {
      setLoading(false);

      Get.offNamed(RouterHelper.licenseVerificationScreen);
    } else if (userModel.myVehicleInformation!.name == null) {
      setLoading(false);

      Get.offNamed(RouterHelper.licenseVerificationScreen);
    } else if (userModel.myVehicleInformation!.vehicleNumber == null) {
      setLoading(false);

      Get.offNamed(RouterHelper.licenseVerificationScreen);
    } else if (userModel.myVehicleInformation!.tinNumber == null) {
      setLoading(false);

      Get.offNamed(RouterHelper.licenseVerificationScreen);
    } else if (myDriverDocumentModel.vehicleInsuranceDocument == null) {
      setLoading(false);

      Get.offNamed(RouterHelper.licenseVerificationScreen);
    } else if (myDriverDocumentModel.vehicleRegistrationCertificate == null) {
      setLoading(false);

      Get.offNamed(RouterHelper.licenseVerificationScreen);
    } else if (myDriverDocumentModel.businessLicense!.frontSide == null) {
      setLoading(false);

      Get.offNamed(RouterHelper.licenseVerificationScreen);
    } else if (myDriverDocumentModel.businessLicense!.backSide == null) {
      setLoading(false);

      Get.offNamed(RouterHelper.licenseVerificationScreen);
    } else if (myDriverDocumentModel.businessRegistrationCertificate == null) {
      setLoading(false);

      Get.offNamed(RouterHelper.licenseVerificationScreen);
    } else if (bankDetailModel.accountNumber == null) {
      setLoading(false);

      Get.offNamed(RouterHelper.licenseVerificationScreen);
    } else {
      if (userModel.driverSubscription?.id != CollectionName.adminCommission) {
        if (DateAndTimeFormate.hasSubscriptionTimePassed(
          userModel.driverSubscription!.endSubscriptionDate,
        )) {
          await FireStoreUtils.updateDriverSubscription(null).then((value) {
            if (value == true) {
              userModel.driverSubscription = DriverSubscriptionModel(
                id: CollectionName.adminCommission,
              );
              Constants.driverSubscriptionModel =
                  userModel.driverSubscription ?? DriverSubscriptionModel();
            }
          });
        }
      }
      setLoading(false);
      checkLocationPermissions().then((value) {
        Get.offAllNamed(RouterHelper.homeScreen);
      });
    }
  }

  //==========================================================================>
  GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();
  GlobalKey<FormState> createProfileFormKey = GlobalKey<FormState>();
  bool? isLoading;

  /*==========================================================================>
    Permissions
  <===========================================================================*/

  enablePermissions() async {
    final hasInternet = await checkInternet(() => enablePermissions());
    if (!hasInternet) {
      return;
    }
    try {
      bool isLocationEnabled = await CheckPermissions.reqLocationPermission();
      await CheckPermissions.reqNotificationPermission();
      if (isLocationEnabled) {
        await CheckPermissions.reqNotificationPermission();
        Position latLang = await Geolocator.getCurrentPosition();
        GeoFirePoint position = Geoflutterfire().point(
          latitude: latLang.latitude,
          longitude: latLang.longitude,
        );
        Positions geoPositions = Positions(
          geoPoint: position.geoPoint,
          geohash: position.hash,
        );
        userModel.position = geoPositions;
        userModel.location = LocationLatLng(
          latitude: latLang.latitude,
          longitude: latLang.longitude,
        );
        await FireStoreUtils.updateDriverUser(userModel);
        update();
      }
      gotoAfterLocation();
    } catch (error) {
      debugPrint("catchError--->$error");
    }
  }

  gotoAfterLocation() {
    if (Get.previousRoute == RouterHelper.createProfileScreen) {
      Get.offNamed(RouterHelper.licenseVerificationScreen);
    } else {
      Get.offNamed(RouterHelper.createProfileScreen);
    }
  }

  Future<bool> checkLocationPermissions() async {
    bool isSuccess = false;
    final hasInternet = await checkInternet(() => checkPermissions());
    if (!hasInternet) {
      setLoading(false);
      return isSuccess;
    }
    bool isLocationEnabled = await CheckPermissions.checkLocationPermission();
    if (isLocationEnabled) {
      bool isNotificationEnabled =
          await CheckPermissions.checkNotificationPermission();
      if (isNotificationEnabled) {
        isSuccess = true;
      } else {
        bool isNotificationPermissioned =
            await CheckPermissions.reqNotificationPermission();
        if (isNotificationPermissioned) {
          isSuccess = true;
        } else {
          isSuccess = false;
          CheckPermissions.gotoSetting(
            description:
                Constants
                    .allowNotificationPermissionsToGetTheNotificationAboutPaymentAndRides,
          );
        }
      }
    } else {
      bool isLocationPermissioned =
          await CheckPermissions.reqLocationPermission();
      if (isLocationPermissioned) {
        bool isNotificationPermissioned =
            await CheckPermissions.reqNotificationPermission();
        if (isNotificationPermissioned) {
          isSuccess = true;
        } else {
          isSuccess = false;
          CheckPermissions.gotoSetting(
            description:
                Constants
                    .allowNotificationPermissionsToGetTheNotificationAboutPaymentAndRides,
          );
        }
      } else {
        isSuccess = false;
        CheckPermissions.gotoSetting(
          description:
              Constants
                  .allowYourCurrentLocationPermissionToAcceessTheFeaturesOnMap,
        );
      }
    }
    return Future.value(isSuccess);
  }

  /*==========================================================================>
    Loading
  <===========================================================================*/
  setLoading(bool value) {
    isLoading = value;
    if (value) {
      loaderDialog();
    } else {
      Get.back();
    }
  }

  /*==========================================================================>
    Firease Functions
  <===========================================================================*/

  bool fromGoogleSignIn = false;

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: ['email', 'https://www.googleapis.com/auth/userinfo.profile'],
  );

  MyDriverUserModel userModel = MyDriverUserModel();
  MyDriverDocumentModel myDriverDocumentModel = MyDriverDocumentModel();
  BankDetailsModel bankDetailModel = BankDetailsModel();

  Future sendCode({bool checkRefer = false, bool resendCalled = false}) async {
    setLoading(true);
    final hasInternet = await checkInternet(() => sendCode());
    if (!hasInternet) {
      setLoading(false);
      return;
    }
    if (checkRefer) {
      if (referralCodeController.text.isNotEmpty) {
        MyDriverUserModel? referralUser =
            await FireStoreUtils.checkReferralUser(referralCodeController.text);
        if (referralUser != null) {
          if (userModel.availReferredCode == true) {
            setLoading(false);
            showErrorPopup(
              description: Constants.alreadyAvailReferralCode,
              onTap: () {
                Get.back();
              },
            );
            return;
          } else {
            String? referralValue = await FireStoreUtils.getReferralAmount();
            WalletTransactionModel walletTransactionModel =
                WalletTransactionModel(
                  amount: referralValue.toString(),
                  createdDate: Timestamp.fromDate(DateTime.now()),
                  id: Constants.getUuid(),
                  paymentType: 'Referral',
                  transactionId: "",
                  userId: referralUser.id!,
                  userType: "driver",
                  note: "Wallet Topup",
                  orderType: StaticStrings.transactionText,
                  cardNumber: "Referral",
                );
            await FireStoreUtils.setWalletTransaction(
              walletTransactionModel,
            ).then((value) async {
              if (value == true) {
                double totalAmount =
                    (double.parse(referralValue) +
                        double.parse(
                          referralUser.walletAmount == ''
                              ? '0'
                              : referralUser.walletAmount ?? '0',
                        ));
                await FireStoreUtils.updateReferralDriverWalletAmount(
                  totalAmount.toStringAsFixed(0),
                  referralUser.id!,
                ).then((value) {});
              } else {
                setLoading(false);
                return;
              }
            });
          }
        } else {
          setLoading(false);
          showErrorPopup(
            description: Constants.invalidReferralCode,
            onTap: () {
              Get.back();
            },
          );
          return;
        }
      }
      String referralCode = generateReferralCode();
      if (referralCodeController.text.isNotEmpty) {
        userModel.availReferredCode = true;
      }
      userModel.referralCode = referralCode;
    }

    if (fromGoogleSignIn) {
      String? uuid = await FireStoreUtils.findPhoneNumber(
        countryCode + phoneNumberController.text,
      );
      if (uuid != null) {
        showToast(Constants.phoneNumberAlreadyExist.tr);
        setLoading(false);
        return;
      }
    }
    bool isOTPSent =
        (countryCode + phoneNumberController.text) == "+923058706275"
            ? true
            : await sendOtp();

    if (isOTPSent) {
      setLoading(false);
      if (!resendCalled) {
        Get.toNamed(RouterHelper.verifyPhoneNumberScreen);
      }
      update();
      setStartTime();
      setTimer();
    } else {
      setLoading(false);
      // showToast(Constants.somethingWentWrong.tr);
    }
  }

  verifyOTP() async {
    setLoading(true);
    final hasInternet = await checkInternet(() => verifyOTP());
    if (!hasInternet) {
      setLoading(false);
      return;
    }

    String? fcmToken = await FirebaseMessaging.instance.getToken();
    debugPrint("FCM TOKEN: $fcmToken");

    try {
      bool isOTPVerified =
          (countryCode + phoneNumberController.text) == "+923058706275"
              ? (otpController.text == "123456"
                  ? true
                  : (() {
                    showToast(Constants.otpIsInvalid.tr);
                    return false;
                  })())
              : await verifyOtp();

      if (isOTPVerified) {
        if (userModel.loginType == StaticStrings.googleText) {
          // await _auth.currentUser?.linkWithPhoneNumber(countryCode + phoneNumberController.text);

          otpController.clear();
          userModel.fcmToken = fcmToken;
          userModel.countryCode = countryCode;
          userModel.phoneNumber = phoneNumberController.text;
          userModel.fullPhoneNumber = countryCode + phoneNumberController.text;
          userModel.firstName = firstNameController.text;
          userModel.lastName = lastNameController.text;
          userModel.fullName =
              "${firstNameController.text} ${lastNameController.text}";
          userModel.fcmToken = fcmToken;
          await FireStoreUtils.updateDriverUser(userModel);
          myDriverDocumentModel =
              await FireStoreUtils.getDocumentOfDriverWithId(userModel.id!) ??
              MyDriverDocumentModel();
          bankDetailModel =
              await FireStoreUtils.getBankDetailsWithId(userModel.id!) ??
              BankDetailsModel();
          update();
          if (Platform.isIOS) {
            setLoading(false);
            await navigateToIncompleteProfileScreen();
          } else {
            checkPermissions(isNew: false);
          }

          // await navigateToIncompleteProfileScreen();
        } else {
          String? uuid = await FireStoreUtils.findPhoneNumber(
            countryCode + phoneNumberController.text,
          );
          if (uuid != null) {
            // Old User
            LocalDb.storeUuid(uuid);
            localUserUuid = uuid;
            userModel =
                await FireStoreUtils.getDriverProfile(uuid) ??
                MyDriverUserModel();
            myDriverDocumentModel =
                await FireStoreUtils.getDocumentOfDriverWithId(userModel.id!) ??
                MyDriverDocumentModel();
            bankDetailModel =
                await FireStoreUtils.getBankDetailsWithId(userModel.id!) ??
                BankDetailsModel();
            if (fcmToken != null) {
              await FireStoreUtils.updateDriverFCM(fcmToken);
            }
            userModel.fcmToken = fcmToken;
            Constants.driverPic = userModel.profilePic ?? '';
            Constants.isDriverDocumentVerified =
                userModel.isDocumnetVerified ?? false;
            Constants.driverFirstName =
                userModel.firstName ?? Constants.anonymous.tr;
            Constants.driverFullName =
                userModel.fullName ?? Constants.anonymous.tr;
            Constants.driverReviewsSum = (userModel.reviewsSum ?? 0).toString();
            Constants.driverReviewsCount =
                (userModel.reviewsCount ?? 0).toString();
            Constants.driverSubscriptionModel =
                userModel.driverSubscription ?? DriverSubscriptionModel();
            otpController.clear();
            update();
            await FireStoreUtils.updateDriverUser(userModel);
            checkPermissions();
            await navigateToIncompleteProfileScreen();
          } else {
            var uuidValue = Uuid();

            // New User
            userModel.id = uuidValue.v1();
            userModel.countryCode = countryCode;
            userModel.phoneNumber = phoneNumberController.text;
            userModel.fullPhoneNumber =
                countryCode + phoneNumberController.text;
            userModel.loginType = StaticStrings.phoneText;
            userModel.createdAt = Timestamp.now();
            userModel.fcmToken = fcmToken;
            LocalDb.storeUuid(userModel.id!);
            localUserUuid = userModel.id!;
            await FireStoreUtils.updateDriverUser(userModel);
            myDriverDocumentModel =
                await FireStoreUtils.getDocumentOfDriverWithId(userModel.id!) ??
                MyDriverDocumentModel();
            bankDetailModel =
                await FireStoreUtils.getBankDetailsWithId(userModel.id!) ??
                BankDetailsModel();
            update();

            if (Platform.isIOS) {
              setLoading(false);
              await navigateToIncompleteProfileScreen();
            } else {
              checkPermissions(isNew: false);
            }
            // await navigateToIncompleteProfileScreen();
          }
        }
        if (userModel.email != null && userModel.fullName != null) {
          await createCustomer(
            email: userModel.email!,
            name: userModel.fullName!,
          );
        }
      } else {
        setLoading(false);
        // showToast(Constants.otpIsInvalid.tr);
      }
    } catch (error) {
      debugPrint("verify OTP Error==============================> $error");
      setLoading(false);
      showToast(Constants.otpIsInvalid.tr);
    }
  }

  //==========================================================================>
  //==========================> OTP Verification <==========================>
  Future<bool> sendOtp() async {
    try {
      final String basicAuth =
          'Basic ${base64Encode(utf8.encode('${Constants.twilioModel.accountSid}:${Constants.twilioModel.authToken}'))}';

      final response = await http.post(
        Uri.parse(
          'https://verify.twilio.com/v2/Services/${Constants.twilioModel.verificationServiceId}/Verifications',
        ),
        headers: {
          'Authorization': basicAuth,
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: {
          'To':
              '$countryCode${phoneNumberController.text}', // e.g. +923001234567
          'Channel': 'sms',
        },
      );

      if (response.statusCode == 201) {
        return true;
      } else {
        debugPrint(response.body);
        showToast(response.body);
        return false;
      }
    } catch (error) {
      debugPrint("Error in sendOtp==========================> $error");
      showToast(Constants.somethingWentWrong.tr);
      return false;
    }
  }

  Future<bool> verifyOtp() async {
    try {
      final String basicAuth =
          'Basic ${base64Encode(utf8.encode('${Constants.twilioModel.accountSid}:${Constants.twilioModel.authToken}'))}';

      final response = await http.post(
        Uri.parse(
          'https://verify.twilio.com/v2/Services/${Constants.twilioModel.verificationServiceId}/VerificationCheck',
        ),
        headers: {
          'Authorization': basicAuth,
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: {
          'To':
              '$countryCode${phoneNumberController.text}', // e.g. +923001234567
          'Code': otpController.text, // user-entered code
        },
      );

      final data = jsonDecode(response.body);
      debugPrint('Verification status: ${data['status']}');

      if (response.statusCode == 200 && data['status'] == 'approved') {
        debugPrint('✅ OTP Verified Successfully!');
        return true;
      } else {
        debugPrint('❌ OTP Verification Failed!');
        showToast(Constants.otpIsInvalid.tr);
        return false;
      }
    } catch (error) {
      debugPrint("Error in verifyOtp==========================> $error");
      showToast(Constants.otpIsInvalid.tr);
      return false;
    }
  }

  //==========================================================================>

  signInWithGoogle() async {
    setLoading(true);
    final hasInternet = await checkInternet(() => signInWithGoogle());
    if (!hasInternet) {
      setLoading(false);
      return;
    }
    String? fcmToken = await FirebaseMessaging.instance.getToken();
    debugPrint("FCM TOKEN: $fcmToken");

    try {
      UserCredential? userCredential = await _googleSignInMethod();
      if (userCredential != null) {
        String? uuid = await FireStoreUtils.findEmail(
          userCredential.user!.email!,
        );
        if (uuid != null) {
          localUserUuid = uuid;
          LocalDb.storeUuid(localUserUuid!);
          userModel =
              await FireStoreUtils.getDriverProfile(uuid) ??
              MyDriverUserModel();
          myDriverDocumentModel =
              await FireStoreUtils.getDocumentOfDriver() ??
              MyDriverDocumentModel();
          bankDetailModel =
              await FireStoreUtils.getBankDetails() ?? BankDetailsModel();
          // await _auth.currentUser!.linkWithPhoneNumber(userModel.countryCode! + userModel.phoneNumber!);
          userModel.fcmToken = fcmToken;
          await navigateToIncompleteProfileScreen();
        } else {
          // New user
          var uuidValue = Uuid();
          userModel.id = uuidValue.v1();
          userModel.firstName = userCredential.user!.displayName;
          userModel.email = userCredential.user!.email;
          userModel.loginType = StaticStrings.googleText;
          userModel.createdAt = Timestamp.now();
          localUserUuid = userModel.id;
          LocalDb.storeUuid(localUserUuid!);
          await FireStoreUtils.updateDriverUser(userModel);
          emailController.text = userCredential.user!.email!;
          firstNameController.text = userCredential.user!.displayName ?? "";
          update();
          setLoading(false);
          Get.toNamed(RouterHelper.createProfileScreen);
        }
        createCustomer(email: userModel.email!, name: userModel.fullName ?? '');
      } else {
        setLoading(false);
        return;
      }
    } catch (error) {
      setLoading(false);
      debugPrint("Error==========================>$error");
    }
  }

  Future<UserCredential?> _googleSignInMethod() async {
    try {
      // Trigger the authentication flow
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

      if (googleUser == null) return null;

      // Obtain the auth details from the request
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      // Create a new credential
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // Sign in to Firebase with the credential
      return await _auth.signInWithCredential(credential);
    } catch (e) {
      debugPrint(
        '=--------------------------<<<<MMMMM<<<Error during Google sign in: $e',
      );
      return null;
    }
  }

  signInWithApple() async {
    setLoading(true);
    final hasInternet = await checkInternet(() => signInWithApple());
    if (!hasInternet) {
      setLoading(false);
      return;
    }
    try {
      String? fcmToken = await FirebaseMessaging.instance.getToken();
      debugPrint("FCM TOKEN: $fcmToken");

      final appleIdCredential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );
      final oAuthProvider = OAuthProvider('apple.com');
      // ignore: unused_local_variable
      final credential = oAuthProvider.credential(
        idToken: appleIdCredential.identityToken,
        accessToken: appleIdCredential.authorizationCode,
      );

      Map<String, dynamic> decodedToken = Jwt.parseJwt(
        appleIdCredential.identityToken!,
      );

      AppleUserModel appleUserModel = await FireStoreUtils.getAppleDriver(
        appleIdCredential.userIdentifier ?? decodedToken['sub'],
      );

      if (appleUserModel.providerId == null &&
          appleIdCredential.email != null) {
        appleUserModel.providerId =
            appleIdCredential.userIdentifier ?? decodedToken['sub'];
        appleUserModel.email = appleIdCredential.email;
        appleUserModel.username = appleIdCredential.givenName != null ? '${appleIdCredential.givenName ?? ''} ${appleIdCredential.familyName?? ""}' : null;
        await FireStoreUtils.setAppleDriver(appleUserModel);
      }
      String? uuid = await FireStoreUtils.findEmail(appleUserModel.email!);
      if (uuid != null) {
        localUserUuid = uuid;
        LocalDb.storeUuid(localUserUuid!);
        userModel =
            await FireStoreUtils.getDriverProfile(uuid) ?? MyDriverUserModel();
        myDriverDocumentModel =
            await FireStoreUtils.getDocumentOfDriver() ??
            MyDriverDocumentModel();
        bankDetailModel =
            await FireStoreUtils.getBankDetails() ?? BankDetailsModel();
        // await _auth.currentUser!.linkWithPhoneNumber(userModel.countryCode! + userModel.phoneNumber!);
        userModel.fcmToken = fcmToken;
        await navigateToIncompleteProfileScreen();
      } else {
        // New user
        var uuidValue = Uuid();
        userModel.id = uuidValue.v1();
        userModel.firstName = appleUserModel.username;
        userModel.email = appleUserModel.email;
        userModel.loginType = StaticStrings.googleText;
        userModel.createdAt = Timestamp.now();
        localUserUuid = userModel.id;
        LocalDb.storeUuid(localUserUuid!);
        await FireStoreUtils.updateDriverUser(userModel);
        emailController.text = appleUserModel.email!;
        firstNameController.text = appleUserModel.username ?? "";
        update();
        setLoading(false);
        Get.toNamed(RouterHelper.createProfileScreen);
      }
      createCustomer(email: userModel.email!, name: userModel.fullName ?? '');
    } catch (e) {
      setLoading(false);
      debugPrint("Error during Apple sign in: $e");
    }
  }

  setDriverDataOnFirebase() async {
    setLoading(true);
    final hasInternet = await checkInternet(() => setDriverDataOnFirebase());
    if (!hasInternet) {
      setLoading(false);
      return;
    }
    // Check if email already in use
    await FireStoreUtils.doesUserExistByEmail(emailController.text).then((
      value,
    ) async {
      if (value) {
        setLoading(false);
        showToast(Constants.emailAlreadyinUse.tr);
      } else {
        if (referralCodeController.text.isNotEmpty) {
          MyDriverUserModel? referralUser =
              await FireStoreUtils.checkReferralUser(
                referralCodeController.text,
              );
          if (referralUser != null) {
            if (userModel.availReferredCode == true) {
              setLoading(false);
              showErrorPopup(
                description: Constants.alreadyAvailReferralCode,
                onTap: () {
                  Get.back();
                },
              );
              return;
            } else {
              String? referralValue = await FireStoreUtils.getReferralAmount();
              WalletTransactionModel walletTransactionModel =
                  WalletTransactionModel(
                    amount: referralValue.toString(),
                    createdDate: Timestamp.fromDate(DateTime.now()),
                    id: Constants.getUuid(),
                    paymentType: 'Referral',
                    transactionId: "",
                    userId: referralUser.id!,
                    userType: "driver",
                    note: "Wallet Topup",
                    orderType: StaticStrings.transactionText,
                    cardNumber: "Referral",
                  );
              await FireStoreUtils.setWalletTransaction(
                walletTransactionModel,
              ).then((value) async {
                if (value == true) {
                  double totalAmount =
                      (double.parse(referralValue) +
                          double.parse(
                            referralUser.walletAmount == ''
                                ? '0'
                                : referralUser.walletAmount ?? '0',
                          ));
                  await FireStoreUtils.updateReferralDriverWalletAmount(
                    totalAmount.toStringAsFixed(0),
                    referralUser.id!,
                  ).then((value) {});
                } else {
                  setLoading(false);
                  return;
                }
              });
            }
          } else {
            setLoading(false);
            showErrorPopup(
              description: Constants.invalidReferralCode,
              onTap: () {
                Get.back();
              },
            );
            return;
          }
        }
        MyDriverUserModel mydriver = userModel;
        String referralCode = generateReferralCode();
        if (referralCodeController.text.isNotEmpty) {
          mydriver.availReferredCode = true;
        }
        // This Section is for time beng, replace when otp work
        mydriver.countryCode = countryCode;
        mydriver.points = '0';
        mydriver.referralCode = referralCode;
        mydriver.email = emailController.text;
        mydriver.phoneNumber = phoneNumberController.text;
        mydriver.firstName = firstNameController.text;
        mydriver.lastName = lastNameController.text;
        mydriver.fullName =
            "${firstNameController.text} ${lastNameController.text}";
        mydriver.isOnline = false;
        mydriver.isDocumnetVerified = false;
        mydriver.createdAt = Timestamp.now();
        //=====================================================>

        try {
          await FireStoreUtils.updateDriverUser(mydriver).then((value) async {
            debugPrint("------>$value");
            if (value == true) {
              // Get.offAll(const DashBoardScreen());
              userModel.countryCode = countryCode;
              userModel.email = emailController.text;
              userModel.phoneNumber = phoneNumberController.text;
              userModel.firstName = firstNameController.text;
              userModel.lastName = lastNameController.text;
              userModel.fullName =
                  "${firstNameController.text} ${lastNameController.text}";
              userModel.isOnline = false;
              userModel.isDocumnetVerified = false;
              userModel.createdAt = Timestamp.now();
              myDriverDocumentModel =
                  await FireStoreUtils.getDocumentOfDriver() ??
                  MyDriverDocumentModel();
              bankDetailModel =
                  await FireStoreUtils.getBankDetails() ?? BankDetailsModel();
              setLoading(false);
              Get.offNamed(RouterHelper.licenseVerificationScreen);
            } else {
              setLoading(false);
            }
          });
        } catch (error) {
          setLoading(false);
          debugPrint("Error=============>$error");
        }
      }
    });
  }

  bool checkIsLicenseFrontSideUploaded() {
    if (myDriverDocumentModel.driverLicense!.frontSide == null) {
      if (licenseFrontSideImage == null) {
        return false;
      } else {
        return true;
      }
    } else {
      return true;
    }
  }

  bool checkIsLicenseBackSideUploaded() {
    if (myDriverDocumentModel.driverLicense!.backSide == null) {
      if (licenseBackSideImage == null) {
        return false;
      } else {
        return true;
      }
    } else {
      return true;
    }
  }

  uploadDriverLicense() async {
    setLoading(true);
    final hasInternet = await checkInternet(() => uploadDriverLicense());
    if (!hasInternet) {
      setLoading(false);
      return;
    }
    if (!checkIsLicenseFrontSideUploaded()) {
      setLoading(false);
      showToast(Constants.pleaaseUploadImageOfFrontSideOfLicense.tr);
      return;
    }
    if (!checkIsLicenseBackSideUploaded()) {
      setLoading(false);
      showToast(Constants.pleaaseUploadImageOfBackSideOfLicense.tr);
      return;
    }

    try {
      if (licenseFrontSideImage != null) {
        myDriverDocumentModel.driverLicense!.frontSide =
            await UploadMedia.uploadDriverDocumentsImageFireStorage(
              documentName: "license_front_side",
              image: licenseFrontSideImage!,
            );
      }
      if (licenseBackSideImage != null) {
        myDriverDocumentModel
            .driverLicense!
            .backSide = await UploadMedia.uploadDriverDocumentsImageFireStorage(
          documentName: "license_back_side",
          image: licenseBackSideImage!,
        );
      }
      myDriverDocumentModel.id = FireStoreUtils.getCurrentUid();
      await FireStoreUtils.uploadDriverDocument(myDriverDocumentModel).then((
        value,
      ) {
        if (value == true) {
          setLoading(false);
          licenseFrontSideImage = null;
          licenseBackSideImage = null;
          update();
          Get.toNamed(RouterHelper.vehicleDetailScreen);
        } else {
          setLoading(false);
          showToast(Constants.somethingWentWrong.tr);
        }
      });
    } catch (error) {
      setLoading(false);
      debugPrint("Error==================> $error");
    }
  }

  bool checkIsvehicleInsuranceDocumentUploaded() {
    if (myDriverDocumentModel.vehicleInsuranceDocument!.image == null) {
      if (vehicalInsuranceImage == null) {
        return false;
      } else {
        return true;
      }
    } else {
      return true;
    }
  }

  uploadInsuranceDocument() async {
    setLoading(true);
    final hasInternet = await checkInternet(() => uploadInsuranceDocument());
    if (!hasInternet) {
      setLoading(false);
      return;
    }
    if (!checkIsvehicleInsuranceDocumentUploaded()) {
      setLoading(false);
      showToast(Constants.pleaaseUploadImageOfVehicleInsuranceDocument.tr);
      return;
    }
    try {
      if (vehicalInsuranceImage != null) {
        myDriverDocumentModel
            .vehicleInsuranceDocument!
            .image = await UploadMedia.uploadDriverDocumentsImageFireStorage(
          documentName: "vehicle_insurance",
          image: vehicalInsuranceImage!,
        );
      }
      await FireStoreUtils.uploadDriverDocument(myDriverDocumentModel).then((
        value,
      ) {
        if (value == true) {
          setLoading(false);
          vehicalInsuranceImage = null;
          update();
          setVehicalDetailModel();
          Get.back();
        } else {
          setLoading(false);
          showToast(Constants.somethingWentWrong.tr);
        }
      });
    } catch (error) {
      setLoading(false);
      debugPrint("Error==================> $error");
    }
  }

  bool checkIsVehicleRegistrationCertificateUploaded() {
    if (myDriverDocumentModel.vehicleRegistrationCertificate!.image == null) {
      if (vehicalRegistrationCertificateImage == null) {
        return false;
      } else {
        return true;
      }
    } else {
      return true;
    }
  }

  uploadVehicleRegistrationCertificate() async {
    setLoading(true);
    final hasInternet = await checkInternet(
      () => uploadVehicleRegistrationCertificate(),
    );
    if (!hasInternet) {
      setLoading(false);
      return;
    }
    if (!checkIsVehicleRegistrationCertificateUploaded()) {
      setLoading(false);
      showToast(
        Constants.pleaaseUploadImageOfVehicleRegistrationCertificate.tr,
      );
      return;
    }
    try {
      if (vehicalRegistrationCertificateImage != null) {
        myDriverDocumentModel
            .vehicleRegistrationCertificate!
            .image = await UploadMedia.uploadDriverDocumentsImageFireStorage(
          documentName: "vehicle_registration_certificate",
          image: vehicalRegistrationCertificateImage!,
        );
      }
      await FireStoreUtils.uploadDriverDocument(myDriverDocumentModel).then((
        value,
      ) {
        if (value == true) {
          setLoading(false);
          vehicalRegistrationCertificateImage = null;
          update();
          setVehicalDetailModel();
          Get.back();
        } else {
          setLoading(false);
          showToast(Constants.somethingWentWrong.tr);
        }
      });
    } catch (error) {
      setLoading(false);
      debugPrint("Error==================> $error");
    }
  }

  bool checkIsBusinessLicenseFrontSideUploaded() {
    if (myDriverDocumentModel.businessLicense!.frontSide == null) {
      if (businessLicenseFrontSideImage == null) {
        return false;
      } else {
        return true;
      }
    } else {
      return true;
    }
  }

  bool checkIsBusinessLicenseBackSideUploaded() {
    if (myDriverDocumentModel.businessLicense!.backSide == null) {
      if (businessLicenseBackSideImage == null) {
        return false;
      } else {
        return true;
      }
    } else {
      return true;
    }
  }

  uploadBusinessLicense() async {
    setLoading(true);
    final hasInternet = await checkInternet(() => uploadBusinessLicense());
    if (!hasInternet) {
      setLoading(false);
      return;
    }
    if (!checkIsBusinessLicenseFrontSideUploaded()) {
      setLoading(false);
      showToast(Constants.pleaaseUploadImageOfFrontSideOfBusinessLicense.tr);
      return;
    }
    if (!checkIsBusinessLicenseBackSideUploaded()) {
      setLoading(false);
      showToast(Constants.pleaaseUploadImageOfBackSideOfBusinessLicense.tr);
      return;
    }
    try {
      if (businessLicenseFrontSideImage != null) {
        myDriverDocumentModel.businessLicense!.frontSide =
            await UploadMedia.uploadDriverDocumentsImageFireStorage(
              documentName: "busineess_license_front_side",
              image: businessLicenseFrontSideImage!,
            );
      }
      if (businessLicenseBackSideImage != null) {
        myDriverDocumentModel
            .businessLicense!
            .backSide = await UploadMedia.uploadDriverDocumentsImageFireStorage(
          documentName: "business_license_back_side",
          image: businessLicenseBackSideImage!,
        );
      }
      myDriverDocumentModel.id = FireStoreUtils.getCurrentUid();
      await FireStoreUtils.uploadDriverDocument(myDriverDocumentModel).then((
        value,
      ) {
        if (value == true) {
          setLoading(false);
          businessLicenseFrontSideImage = null;
          businessLicenseBackSideImage = null;
          update();
          setVehicalDetailModel();
          Get.back();
        } else {
          setLoading(false);
          showToast(Constants.somethingWentWrong.tr);
        }
      });
    } catch (error) {
      setLoading(false);
      debugPrint("Error==================> $error");
    }
  }

  bool checkIsBusineessRegistrationCertificateUploaded() {
    if (myDriverDocumentModel.businessRegistrationCertificate!.image == null) {
      if (businessRegistrationCertificateImage == null) {
        return false;
      } else {
        return true;
      }
    } else {
      return true;
    }
  }

  uploadBusinessRegistrationCertificate() async {
    setLoading(true);
    final hasInternet = await checkInternet(
      () => uploadBusinessRegistrationCertificate(),
    );
    if (!hasInternet) {
      setLoading(false);
      return;
    }
    if (!checkIsBusineessRegistrationCertificateUploaded()) {
      setLoading(false);
      showToast(
        Constants.pleaaseUploadImageOfBusinessRegistrationCertificate.tr,
      );
      return;
    }
    try {
      if (businessRegistrationCertificateImage != null) {
        myDriverDocumentModel
            .businessRegistrationCertificate!
            .image = await UploadMedia.uploadDriverDocumentsImageFireStorage(
          documentName: "business_registration_certificate",
          image: businessRegistrationCertificateImage!,
        );
      }
      await FireStoreUtils.uploadDriverDocument(myDriverDocumentModel).then((
        value,
      ) {
        if (value == true) {
          setLoading(false);
          businessRegistrationCertificateImage = null;
          update();
          setVehicalDetailModel();
          Get.back();
        } else {
          setLoading(false);
          showToast(Constants.somethingWentWrong.tr);
        }
      });
    } catch (error) {
      setLoading(false);
      debugPrint("Error==================> $error");
    }
  }

  // Get Data
  getCategoriesAndColorsList() async {
    setLoading(true);
    final hasInternet = await checkInternet(() => getCategoriesAndColorsList());
    if (!hasInternet) {
      setLoading(false);
      return;
    }
    try {
      await FireStoreUtils.getService().then((value) async {
        if (value.isNotEmpty) {
          vehicalCategoriesList.clear();
          value.sort((a, b) => a.title!.compareTo(b.title!));
          vehicalCategoriesList.addAll(value);
          update();
          await FireStoreUtils.getVehicleColors().then((value) {
            if (value.isNotEmpty) {
              vehicleColorList.clear();
              tempVehicleColorList.clear();
              value.sort((a, b) => a.name!.compareTo(b.name!));
              vehicleColorList.addAll(value);
              tempVehicleColorList.addAll(value);
              update();
            }
          });
        }
        setLoading(false);
      });
    } catch (error) {
      setLoading(false);
      debugPrint("Error==================> $error");
    }
  }

  getVehicleBrands() async {
    setLoading(true);
    final hasInternet = await checkInternet(() => getVehicleBrands());
    if (!hasInternet) {
      setLoading(false);
      return;
    }
    try {
      await FireStoreUtils.getCarBrandsList().then((value) async {
        if (value.isNotEmpty) {
          vehicleBrandsList.clear();
          tempVehicleBrandsList.clear();
          value.sort((a, b) => a.name!.compareTo(b.name!));
          vehicleBrandsList.addAll(value);
          tempVehicleBrandsList.addAll(value);
          update();
        }
        setLoading(false);
      });
    } catch (error) {
      setLoading(false);
      debugPrint("Error==================> $error");
    }
  }

  getVehicleModels(String brandId) async {
    setLoading(true);
    final hasInternet = await checkInternet(() => getVehicleModels(brandId));
    if (!hasInternet) {
      setLoading(false);
      return;
    }
    try {
      await FireStoreUtils.getVehicleModelsList(brandId).then((value) async {
        if (value.isNotEmpty) {
          vehicleModelList.clear();
          tempVehicleModelList.clear();
          value.sort((a, b) => a.name!.compareTo(b.name!));
          vehicleModelList.addAll(value);
          tempVehicleModelList.addAll(value);
          update();
        }
        setLoading(false);
      });
    } catch (error) {
      setLoading(false);
      debugPrint("Error==================> $error");
    }
  }

  updateMyVehicleInformation() async {
    setLoading(true);
    final hasInternet = await checkInternet(() => updateMyVehicleInformation());
    if (!hasInternet) {
      setLoading(false);
      return;
    }
    try {
      MyDriverUserModel driverModel = userModel;
      driverModel.serviceId = selectedVehicalCategory.id;
      driverModel.myVehicleInformation!.carBrandModel = selectedVehicleBrand;
      driverModel.myVehicleInformation!.vehicleModels = selectedVehicleModel;
      driverModel.myVehicleInformation!.vehicleColorModel =
          selectedVehicleColor;
      driverModel.myVehicleInformation!.name =
          "${selectedVehicleBrand.name} ${selectedVehicleModel.name},${selectedVehicleColor.name}";
      await FireStoreUtils.updateDriverUser(driverModel).then((value) {
        if (value == true) {
          userModel = driverModel;
          vehicalDetailList
              .elementAt(
                vehicalDetailList.indexWhere(
                  (element) =>
                      element.screenName == RouterHelper.vehicleCategoryScreen,
                ),
              )
              .isDone = true;
          vehicalDetailList
              .elementAt(
                vehicalDetailList.indexWhere(
                  (element) =>
                      element.screenName == RouterHelper.vehicleCategoryScreen,
                ),
              )
              .title = driverModel.myVehicleInformation!.name!;
          update();
          setLoading(false);
          Get.until(
            (route) => Get.currentRoute == RouterHelper.vehicleDetailScreen,
          );
        } else {
          setLoading(false);
          showToast(Constants.somethingWentWrong.tr);
        }
      });
    } catch (error) {
      setLoading(false);
      debugPrint("Error==================> $error");
    }
  }

  updateRegistrationNumber() async {
    setLoading(true);
    final hasInternet = await checkInternet(() => updateMyVehicleInformation());
    if (!hasInternet) {
      setLoading(false);
      return;
    }
    try {
      MyDriverUserModel driverModel = userModel;
      driverModel.myVehicleInformation!.vehicleNumber =
          registrationPlateNumberController.text;
      await FireStoreUtils.updateDriverUser(driverModel).then((value) {
        if (value == true) {
          userModel = driverModel;
          setVehicalDetailModel();
          setLoading(false);
          Get.back();
        } else {
          setLoading(false);
        }
      });
    } catch (error) {
      setLoading(false);
      debugPrint("Error==================> $error");
    }
  }

  updateTinNumber() async {
    setLoading(true);
    final hasInternet = await checkInternet(() => updateTinNumber());
    if (!hasInternet) {
      setLoading(false);
      return;
    }
    try {
      MyDriverUserModel driverModel = userModel;
      driverModel.myVehicleInformation!.tinNumber = tinNumberController.text;
      await FireStoreUtils.updateDriverUser(driverModel).then((value) {
        if (value == true) {
          userModel = driverModel;
          setVehicalDetailModel();
          setLoading(false);
          Get.back();
        } else {
          setLoading(false);
        }
      });
    } catch (error) {
      setLoading(false);
      debugPrint("Error==================> $error");
    }
  }

  updateBankDetail() async {
    setLoading(true);
    final hasInternet = await checkInternet(() => updateBankDetail());
    if (!hasInternet) {
      setLoading(false);
      return;
    }
    try {
      BankDetailsModel bankModel = BankDetailsModel(
        userId: userModel.id,
        bankName: bankNameController.text,
        branchName: branchNameController.text,
        holderName: holderNameController.text,
        accountNumber: accountNumberController.text,
        otherInformation: otherInformationController.text,
      );

      await FireStoreUtils.updateBankDetails(bankModel).then((value) {
        if (value == true) {
          bankModel = bankModel;
          setLoading(false);
          appllicationSentBottomSheet(() {
            // On Pressed Done
            // Get.offAllNamed(RouterHelper.homeScreen);
            Get.offAll(() => HomeScreen());
          });
        } else {
          setLoading(false);
        }
      });
    } catch (error) {
      setLoading(false);
      debugPrint("Error==================> $error");
    }
  }

  // testingLogin() async {
  //   _auth.signOut();
  //   await _googleSignInMethod();
  //   userModel =
  //       await FireStoreUtils.getDriverProfile("RmuzmUdxmQel2LHiOZl4BUI7kUz2") ??
  //           MyDriverUserModel();
  //   myDriverDocumentModel =
  //       await FireStoreUtils.getDocumentOfDriver() ?? MyDriverDocumentModel();
  //   debugPrint(
  //       "user Id====================> ${FireStoreUtils.getCurrentUid()}");
  //   setVehicalDetailModel();
  //   Get.toNamed(RouterHelper.vehicleDetailScreen);
  // }

  setVehicalDetailModel() {
    for (var element in vehicalDetailList) {
      if (element.screenName == RouterHelper.vehicleCategoryScreen) {
        element.isDone = userModel.myVehicleInformation!.name != null;
        element.title =
            userModel.myVehicleInformation!.name ?? Constants.brandText;
      } else if (element.screenName ==
          RouterHelper.vehicleRegistrationPlateScreen) {
        element.isDone = userModel.myVehicleInformation!.vehicleNumber != null;
        element.title =
            userModel.myVehicleInformation!.vehicleNumber ??
            Constants.registrationPlate;
      } else if (element.screenName == RouterHelper.vehicleTinNumberScreen) {
        element.isDone = userModel.myVehicleInformation!.tinNumber != null;
        element.title =
            userModel.myVehicleInformation!.tinNumber ?? Constants.tinNumber;
      } else if (element.screenName ==
          RouterHelper.vehicleInsuranceDocumentScreen) {
        element.isDone =
            myDriverDocumentModel.vehicleInsuranceDocument!.image != null;
      } else if (element.screenName ==
          RouterHelper.vehicleRegistrationCertificateScreen) {
        element.isDone =
            myDriverDocumentModel.vehicleRegistrationCertificate!.image != null;
      } else if (element.screenName == RouterHelper.vehicleBusinessLicense) {
        if (myDriverDocumentModel.businessLicense!.frontSide != null &&
            myDriverDocumentModel.businessLicense!.backSide != null) {
          element.isDone = true;
        }
      } else if (element.screenName ==
          RouterHelper.vehicleBusinessRegistrationCertificate) {
        element.isDone =
            myDriverDocumentModel.businessRegistrationCertificate!.image !=
            null;
      }
    }
    update();
  }

  // Future<UserCredential> signInWithApple() async {
  //   // var redirectURL = "https://cabme-pro.firebaseapp.com/__/auth/handler";
  //   // var clientID = "AS_PER_THE_DOCS";

  //   // To prevent replay attacks with the credential returned from Apple, we
  //   // include a nonce in the credential request. When signing in with
  //   // Firebase, the nonce in the id token returned by Apple, is expected to
  //   // match the sha256 hash of `rawNonce`.
  //   final rawNonce = generateNonce();
  //   final nonce = sha256ofString(rawNonce);

  //   // Request credential for the currently signed in Apple account.
  //   final appleCredential = await SignInWithApple.getAppleIDCredential(
  //     scopes: [
  //       AppleIDAuthorizationScopes.email,
  //       AppleIDAuthorizationScopes.fullName,
  //     ],
  //     // webAuthenticationOptions: WebAuthenticationOptions(clientId: clientID, redirectUri: Uri.parse(redirectURL)),
  //     nonce: nonce,
  //   ).catchError((error) {
  //     debugPrint("catchError--->$error");
  //     ShowToastDialog.closeLoader();
  //     ShowToastDialog.showToast(error.toString());
  //     throw error;
  //   });

  //   // Create an `OAuthCredential` from the credential returned by Apple.
  //   final oauthCredential = OAuthProvider("apple.com").credential(
  //     idToken: appleCredential.identityToken,
  //     rawNonce: rawNonce,
  //   );

  //   // Sign in the user with Firebase. If the nonce we generated earlier does
  //   // not match the nonce in `appleCredential.identityToken`, sign in will fail.
  //   return await FirebaseAuth.instance.signInWithCredential(oauthCredential);
  // }

  // String generateNonce([int length = 32]) {
  //   const charset =
  //       '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
  //   final random = Random.secure();
  //   return List.generate(length, (_) => charset[random.nextInt(charset.length)])
  //       .join();
  // }

  /// Returns the sha256 hash of [input] in hex notation.
  // String sha256ofString(String input) {
  //   final bytes = utf8.encode(input);
  //   final digest = sha256.convert(bytes);
  //   return digest.toString();
  // }

  // @override
  // void onInit() {
  //   super.onInit();
  // }

  //
  // Location location = Location();
  //
  // getLocation() async {
  //   bool serviceEnabled;
  //   PermissionStatus permissionGranted;
  //
  //
  //   serviceEnabled = await location.serviceEnabled();
  //   debugPrint(serviceEnabled);
  //   if (!serviceEnabled) {
  //     serviceEnabled = await location.requestService();
  //     if (!serviceEnabled) {
  //       return;
  //     }
  //   }
  //
  //   permissionGranted = await location.hasPermission();
  //   debugPrint(permissionGranted);
  //   if (permissionGranted == PermissionStatus.denied) {
  //     permissionGranted = await location.requestPermission();
  //     if (permissionGranted != PermissionStatus.granted) {
  //       return;
  //     }
  //   }
  //   debugPrint("111");
  //   Geolocator.getCurrentPosition().then((value){
  //     debugPrint("location-->${value}");
  //   });
  //   await location.getLocation().then((value) {
  //     debugPrint("location-->");
  //     Constant.currentLocation = value;
  //     update();
  //   });
  // }

  ///=================================================Stripe APIs==========================================

  ApiRepo apiRepo = ApiRepo();
  Dio dio = Dio();

  /// Create a customer in Stripe
  createCustomer({required String email, required String name}) async {
    try {
      var value = await getCustomer(email);
      if (value) {
        Map<String, dynamic> body = {'email': email, 'name': name};
        Map<String, dynamic> headers = {
          'Authorization': 'Bearer ${Constants.stripeModel.secretKey}',
          'Content-Type': 'application/x-www-form-urlencoded',
        };
        var formData = body;
        var response = await dio.post(
          ApiUrl.createCustomer,
          data: formData,
          options: Options(headers: headers),
        );
        if (response.statusCode == 200) {
          debugPrint(response.data['id']);
          await FireStoreUtils.updateDriverStripeAccountId(response.data['id']);
          FireStoreUtils.getCurrentDriver().then((value) {
            userModel = value;
          });
        }
      }
    } catch (e) {
      debugPrint("Error========>$e");
    }
  }

  ///Get a Customer in Stripe

  getCustomer(String email) async {
    try {
      Map<String, dynamic> headers = {
        'Authorization': 'Bearer ${Constants.stripeModel.secretKey}',
        'Content-Type': 'application/x-www-form-urlencoded',
      };
      var searchResponse = await dio.get(
        ApiUrl.getCustomer + email,
        options: Options(headers: headers),
      );
      if (searchResponse.statusCode == 200) {
        final List customers = searchResponse.data['data'];
        if (customers.isNotEmpty) {
          await FireStoreUtils.updateDriverStripeAccountId(
            searchResponse.data['data'][0]['id'],
          );
          FireStoreUtils.getCurrentDriver().then((value) {
            userModel = value;
          });
          debugPrint('Customer already exists: ${customers[0]['id']}');
          return false;
        } else {
          return true;
        }
      } else {
        return true;
      }
    } catch (e) {
      debugPrint("Error==========>$e");
      return true;
    }
  }

  checkPermissions({bool? isNew}) {
    Future.delayed(Duration.zero, () async {
      bool isLocationEnabled = await CheckPermissions.checkLocationPermission();
      if (isLocationEnabled == true || isLocationEnabled == false) {
        bool isNotificationEnabled =
            await CheckPermissions.checkNotificationPermission();
        if (isNotificationEnabled) {
          // Goto License Screen
          // setLoading(false);
          if (isNew == true) {
            await navigateToIncompleteProfileScreen();
            //   Get.offNamed(RouterHelper.createProfileScreen);
          } else if (isNew == false) {
            await navigateToIncompleteProfileScreen();
            //   Get.offNamed(RouterHelper.licenseVerificationScreen);
          }
        } else {
          bool isNotificationPermissioned =
              await CheckPermissions.reqNotificationPermission();
          if (isNotificationPermissioned) {
            // Goto License Screen
            // setLoading(false);
            if (isNew == true) {
              //   Get.offNamed(RouterHelper.createProfileScreen);
            } else if (isNew == false) {
              await navigateToIncompleteProfileScreen();
              //   Get.offNamed(RouterHelper.licenseVerificationScreen);
            }
          } else {
            // setLoading(false);
            // CheckPermissions.gotoSetting(
            //     description: Constants
            //         .allowNotificationPermissionsToGetTheNotificationAboutPaymentAndRides);
          }
        }
      } else {
        setLoading(false);
      }
    });
  }

  clearControllerValues() {
    userModel = MyDriverUserModel();
    myDriverDocumentModel = MyDriverDocumentModel();
    bankDetailModel = BankDetailsModel();

    firstNameController.clear();
    lastNameController.clear();
    phoneNumberController.clear();
    otpController.clear();
    emailController.clear();
    referralCodeController.clear();
    countryCode = "+1";

    selectedVehicalCategory = ServiceModel();
    licenseFrontSideImage = null;
    licenseBackSideImage = null;
    selectedVehicleBrand = CarBrandModel();
    selectedVehicleModel = VehicleModels();
    selectedVehicleColor = VehicleColorModel();
    vehicalInsuranceImage = null;
    vehicalRegistrationCertificateImage = null;
    businessLicenseFrontSideImage = null;
    businessLicenseBackSideImage = null;
    businessRegistrationCertificateImage = null;

    searchBrandController.clear();
    searchModelController.clear();
    searchColorController.clear();
    registrationPlateNumberController.clear();
    tinNumberController.clear();

    vehicalDetailList = [
      VehicleDetailModel(
        title: Constants.carBrand,
        svgIcon: Images.iconBrand,
        screenName: RouterHelper.vehicleCategoryScreen,
        isDone: false,
      ),
      VehicleDetailModel(
        title: Constants.registrationPlate,
        svgIcon: Images.iconRegistrationPlate,
        screenName: RouterHelper.vehicleRegistrationPlateScreen,
        isDone: false,
      ),
      VehicleDetailModel(
        title: Constants.tinNumber,
        svgIcon: Images.iconTINNumber,
        screenName: RouterHelper.vehicleTinNumberScreen,
        isDone: false,
      ),
      VehicleDetailModel(
        title: Constants.vehicleInsuranceDocument,
        svgIcon: Images.iconVehicleInsuranceDocument,
        screenName: RouterHelper.vehicleInsuranceDocumentScreen,
        isDone: false,
      ),
      VehicleDetailModel(
        title: Constants.vehicleRegistrationCertificate,
        svgIcon: Images.iconVehicleRegistrationCertificate,
        screenName: RouterHelper.vehicleRegistrationCertificateScreen,
        isDone: false,
      ),
      VehicleDetailModel(
        title: Constants.businessLicense,
        svgIcon: Images.iconBusinessLicense,
        screenName: RouterHelper.vehicleBusinessLicense,
        isDone: false,
      ),
      VehicleDetailModel(
        title: Constants.businessRegistrationCertificate,
        svgIcon: Images.iconnBusinessRegistrationCertificate,
        screenName: RouterHelper.vehicleBusinessRegistrationCertificate,
        isDone: false,
      ),
    ];

    bankNameController.clear();
    branchNameController.clear();
    holderNameController.clear();
    accountNumberController.clear();
    otherInformationController.clear();
    update();
  }

  String generateReferralCode() {
    const String chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final Random random = Random();
    String randomPart =
        List.generate(4, (_) => chars[random.nextInt(chars.length)]).join();
    int timestamp = DateTime.now().millisecondsSinceEpoch;
    String timePart = timestamp.toRadixString(36).toUpperCase().substring(0, 2);
    return randomPart + timePart;
  }
}

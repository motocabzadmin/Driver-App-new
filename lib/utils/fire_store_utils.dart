import 'dart:async';
import 'dart:developer';
import 'dart:math' show cos, sqrt, asin;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:driver/constant/collection_name.dart';
import 'package:driver/constant/constant.dart';
import 'package:driver/controllers/bidding_controller.dart';
import 'package:driver/controllers/live_tracking_controller.dart';
import 'package:driver/controllers/splash_controller.dart';
import 'package:driver/helper/local_db.dart';
import 'package:driver/helper/router_helper.dart';
import 'package:driver/models/admin_commission.dart';
import 'package:driver/models/apple_user_model.dart';
import 'package:driver/models/bank_details_model.dart';
import 'package:driver/models/currency_model.dart';
import 'package:driver/models/driver_document_model.dart';
import 'package:driver/models/driver_user_model.dart';
import 'package:driver/models/my_income_model.dart';
import 'package:driver/models/order/driver_id_accept_reject.dart';
import 'package:driver/models/order/location_lat_lng.dart';
import 'package:driver/models/order_model/sub_model/driver_views_model.dart';
import 'package:driver/models/service_model.dart';
import 'package:driver/models/stripe_model.dart';
import 'package:driver/models/subscription_plans_model.dart';
import 'package:driver/models/transfer_amount_model.dart';
import 'package:driver/models/twilio_model.dart';
import 'package:driver/models/user_model.dart';
import 'package:driver/models/order_model/new_order_model.dart';
import 'package:driver/models/order_model/sub_model/driver_bid_model.dart';
import 'package:driver/models/review_customer_model.dart';
import 'package:driver/models/vehicle_brand_model.dart';
import 'package:driver/models/vehicle_color_model.dart';
import 'package:driver/models/vehicle_models.dart';
import 'package:driver/models/wallet_transaction_model.dart';
import 'package:driver/models/withdraw_history_model.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/date_and_time_formate.dart';
import 'package:driver/utils/static_strings.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class FireStoreUtils {
  static FirebaseFirestore fireStore = FirebaseFirestore.instance;
  static FirebaseAuth auth = FirebaseAuth.instance;

  static Future<bool> isLogin() async {
    bool isLogin = false;
    String uuidValue = await LocalDb.getUuid ?? '';
    if (uuidValue != '') {
      isLogin = await userExitOrNot(uuidValue);
      MyDriverUserModel user = await getCurrentDriver();
      Constants.driverPic = user.profilePic ?? '';
      Constants.isDriverDocumentVerified = user.isDocumnetVerified ?? false;
      Constants.driverFirstName = user.firstName ?? Constants.anonymous.tr;
      Constants.driverFullName = user.fullName ?? Constants.anonymous.tr;
      Constants.driverReviewsSum = (user.reviewsSum ?? 0).toString();
      Constants.driverReviewsCount = (user.reviewsCount ?? 0).toString();
      Constants.driverSubscriptionModel =
          user.driverSubscription ?? DriverSubscriptionModel();
    } else {
      isLogin = false;
    }
    return isLogin;
  }

  static Future<void> logOut() async {
    LocalDb.storeUuid('');
    localUserUuid = null;
    // if (auth.currentUser != null) {
    await auth.signOut();
    // }
  }

  getGoogleAPIKey() async {
    await fireStore
        .collection(CollectionName.settings)
        .doc("globalKey")
        .get()
        .then((value) {
          if (value.exists) {
            Constants.mapAPIKey = value.data()!["googleMapKey"];
            Constants.inviteLink = value.data()!["driver_invite_link"];
          }
        });

    await fireStore
        .collection(CollectionName.settings)
        .doc("notification_setting")
        .get()
        .then((value) {
          if (value.exists) {
            if (value.data() != null) {
              Constant.senderId = value.data()!['senderId'].toString();
              Constant.jsonNotificationFileURL =
                  value.data()!['serviceJson'].toString();
            }
          }
        });

    await fireStore
        .collection(CollectionName.settings)
        .doc("globalValue")
        .get()
        .then((value) {
          if (value.exists) {
            Constants.distanceType = value.data()!["distanceType"];
            Constants.radius = value.data()!["radius"];
            Constants.minimumAmountToWithdrawal =
                value.data()!["minimumAmountToWithdrawal"];
            Constants.minimumDepositToRideAccept =
                value.data()!["minimumDepositToRideAccept"];
          }
        });

    await fireStore
        .collection(CollectionName.settings)
        .doc("referral")
        .get()
        .then((value) {
          if (value.exists) {
            Constant.referralAmount = value.data()!["referralAmount"];
          }
        });

    await fireStore
        .collection(CollectionName.settings)
        .doc("global")
        .get()
        .then((value) {
          if (value.exists) {
            Constants.termsAndConditionsHTML =
                value.data()!["termsAndConditions"];
            Constants.privacyPolicyHTML = value.data()!["privacyPolicy"];
            Constants.appVersion = value.data()!["appVersion"];
          }
        });
    await fireStore
        .collection(CollectionName.settings)
        .doc("contact_us")
        .get()
        .then((value) {
          if (value.exists) {
            Constant.supportURL = value.data()!["supportURL"];
          }
        });
  }

  static String getCurrentUid() {
    debugPrint(localUserUuid);
    return localUserUuid!;
  }

  static Future<String?> findPhoneNumber(String phoneNumber) async {
    String? userId;
    await fireStore
        .collection(CollectionName.driverUsers)
        .where("fullPhoneNumber", isEqualTo: phoneNumber)
        .get()
        .then((value) {
          if (value.docs.isNotEmpty) {
            userId = value.docs.first.data()['id'];
          }
        });
    return userId;
  }

  static Future getStripe() async {
    try {
      final doc =
          await fireStore
              .collection(CollectionName.settings)
              .doc("stripe")
              .get();

      final data = doc.data();
      if (doc.exists && data != null) {
        Constants.stripeModel = StripeModel.fromJson(data);
        Stripe.publishableKey = Constants.stripeModel.publicKey ?? '';
        await Stripe.instance.applySettings();
        debugPrint("Stripe Model: ${Constants.stripeModel.toJson()}");
      } else {
        debugPrint("Stripe document does not exist or has no data.");
      }
    } catch (e) {
      debugPrint("Error fetching Stripe data: $e");
    }
  }

  static Future getTwilio() async {
    try {
      final doc =
          await fireStore
              .collection(CollectionName.settings)
              .doc("twilio")
              .get();

      final data = doc.data();
      if (doc.exists && data != null) {
        Constants.twilioModel = TwilioModel.fromJson(data);
        debugPrint("Twilio Model: ${Constants.twilioModel.toJson()}");
      } else {
        debugPrint("Twilio document does not exist or has no data.");
      }
    } catch (e) {
      debugPrint("Error fetching Twilio data: $e");
    }
  }

  static Future<String?> findEmail(String email) async {
    String? userId;
    await fireStore
        .collection(CollectionName.driverUsers)
        .where("email", isEqualTo: email)
        .get()
        .then((value) {
          if (value.docs.isNotEmpty) {
            userId = value.docs.first.data()['id'];
          }
        });
    return userId;
  }

  static Future<AppleUserModel> getAppleDriver(String providerId) async {
    AppleUserModel appleUserModel = AppleUserModel();
    try {
      final querySnapshot =
          await fireStore
              .collection(CollectionName.appleDrivers)
              .where("providerId", isEqualTo: providerId)
              .get();

      if (querySnapshot.docs.isNotEmpty) {
        final data = querySnapshot.docs.first.data();
        appleUserModel = AppleUserModel.fromJson(data);
      }
    } catch (e) {
      log("Error fetching Apple driver: $e");
    }
    return appleUserModel;
  }

  static Future<bool> setAppleDriver(AppleUserModel appleUserModel) async {
    bool isSet = false;
    try {
      await fireStore
          .collection(CollectionName.appleDrivers)
          .doc(appleUserModel.providerId)
          .set(appleUserModel.toJson())
          .whenComplete(() {
            isSet = true;
          })
          .catchError((error) {
            log("Failed to set Apple driver: $error");
            isSet = false;
          });
    } catch (e) {
      log("Error setting Apple driver: $e");
      isSet = false;
    }
    return isSet;
  }

  static Future<MyDriverUserModel?> getDriverProfile(String uuid) async {
    MyDriverUserModel? driverModel;
    await fireStore
        .collection(CollectionName.driverUsers)
        .doc(uuid)
        .get()
        .then((value) {
          if (value.exists) {
            driverModel = MyDriverUserModel.fromJson(value.data()!);
            Constants.isDriverDocumentVerified =
                driverModel?.isDocumnetVerified ?? false;
          }
        })
        .catchError((error) {
          log("Failed to update user: $error");
          driverModel = null;
        });
    return driverModel;
  }

  static Future<bool> updateDriverProfilePicture(String profilePicUrl) async {
    bool isUpdated = false;
    try {
      // Update the `profilePic` field in the Firestore document
      await fireStore
          .collection(CollectionName.driverUsers)
          .doc(getCurrentUid())
          .update({
            CollectionName.profilePic:
                profilePicUrl, // Update the profilePic field with the new URL
          })
          .then((value) {
            Constants.driverPic = profilePicUrl;
            isUpdated = true;
          });
    } catch (error) {
      log("Failed to update user profile picture: $error");
      isUpdated = false;
    }

    return isUpdated;
  }

  static Future<bool> updateDriverFCM(String fcmToken) async {
    bool isUpdated = false;
    try {
      // Update the `profilePic` field in the Firestore document
      await fireStore
          .collection(CollectionName.driverUsers)
          .doc(getCurrentUid())
          .update({CollectionName.fcmToken: fcmToken})
          .then((value) {
            isUpdated = true;
          });
    } catch (error) {
      log("Failed to update user FCM: $error");
      isUpdated = false;
    }

    return isUpdated;
  }

  static Future<bool> updateDriverName(
    String firstName,
    String lastName,
  ) async {
    bool isUpdated = false;
    try {
      // Update the `profilePic` field in the Firestore document
      await fireStore
          .collection(CollectionName.driverUsers)
          .doc(getCurrentUid())
          .update({
            CollectionName.firstName: firstName,
            CollectionName.lastName: lastName,
            CollectionName.fullName: "$firstName $lastName",
          })
          .then((value) {
            isUpdated = true;
          });
    } catch (error) {
      log("Failed to update user profile picture: $error");
      isUpdated = false;
    }

    return isUpdated;
  }

  static Future<MyDriverUserModel> getCurrentDriver() async {
    MyDriverUserModel driverModel = MyDriverUserModel();
    await fireStore
        .collection(CollectionName.driverUsers)
        .doc(getCurrentUid())
        .get()
        .then((value) {
          if (value.exists) {
            debugPrint("${value.data()!}");
            driverModel = MyDriverUserModel.fromJson(value.data()!);
            Constants.isDriverDocumentVerified =
                driverModel.isDocumnetVerified ?? false;
          }
        })
        .catchError((error) {
          log("Failed to update user: $error");
          driverModel = MyDriverUserModel();
        });
    return driverModel;
  }

  static Future<UserModel?> getCustomer(String uuid) async {
    UserModel? userModel;
    await fireStore
        .collection(CollectionName.users)
        .doc(uuid)
        .get()
        .then((value) {
          if (value.exists) {
            userModel = UserModel.fromJson(value.data()!);
          }
        })
        .catchError((error) {
          log("Failed to update user: $error");
          userModel = null;
        });
    return userModel;
  }

  static Future<bool> updateUser(UserModel userModel) async {
    bool isUpdate = false;
    await fireStore
        .collection(CollectionName.users)
        .doc(userModel.id)
        .set(userModel.toJson())
        .whenComplete(() {
          isUpdate = true;
        })
        .catchError((error) {
          log("Failed to update user: $error");
          isUpdate = false;
        });
    return isUpdate;
  }

  static Future<List<SubscriptionPlansModel>> getSubscriptionPlans() async {
    List<SubscriptionPlansModel> subscriptionPlans = [];
    try {
      await fireStore
          .collection(CollectionName.subscriptionPlans)
          .get()
          .then((value) {
            for (var element in value.docs) {
              SubscriptionPlansModel documentModel =
                  SubscriptionPlansModel.fromJson(element.data());
              subscriptionPlans.add(documentModel);
            }
          })
          .catchError((error) {
            log(error.toString());
          });
    } catch (e) {
      debugPrint('Error fetching subscription plans: $e');
    }

    return subscriptionPlans;
  }

  static Future<AdminCommission> getAdminCommission() async {
    AdminCommission adminCommission = AdminCommission();
    try {
      await fireStore
          .collection(CollectionName.settings)
          .doc(CollectionName.adminCommission)
          .get()
          .then((value) {
            if (value.exists && value.data() != null) {
              adminCommission = AdminCommission.fromJson(
                value.data() as Map<String, dynamic>,
              );
            }
          });
    } catch (e) {
      debugPrint('Error fetching adminCommission: $e');
    }
    return adminCommission;
  }

  static Future<bool> updateDriverSubscription(
    DriverSubscriptionModel? model,
  ) async {
    bool isUpdate = false;
    try {
      await fireStore
          .collection(CollectionName.driverUsers)
          .doc(getCurrentUid())
          .update({CollectionName.driverSubscription: model?.toJson()})
          .whenComplete(() {
            isUpdate = true;
          })
          .catchError((error) {
            log("Failed to update user: $error");
            isUpdate = false;
          });
    } catch (e) {
      isUpdate = false;
      debugPrint('Error update DriverSubscription: $e');
    }
    return isUpdate;
  }

  // Future<PaymentModel?> getPayment() async {
  //   PaymentModel? paymentModel;
  //   await fireStore
  //       .collection(CollectionName.settings)
  //       .doc("payment")
  //       .get()
  //       .then((value) {
  //     paymentModel = PaymentModel.fromJson(value.data()!);
  //   });
  //   return paymentModel;
  // }

  Future<CurrencyModel?> getCurrency() async {
    CurrencyModel? currencyModel;
    await fireStore
        .collection(CollectionName.currency)
        .where(CollectionName.enable, isEqualTo: true)
        .get()
        .then((value) {
          if (value.docs.isNotEmpty) {
            currencyModel = CurrencyModel.fromJson(value.docs.first.data());
          }
        });
    return currencyModel;
  }

  static Future<bool> updateDriverUser(MyDriverUserModel userModel) async {
    bool isUpdate = false;
    await fireStore
        .collection(CollectionName.driverUsers)
        .doc(userModel.id)
        .set(userModel.toJson())
        .whenComplete(() {
          isUpdate = true;
        })
        .catchError((error) {
          log("Failed to update user: $error");
          isUpdate = false;
        });
    return isUpdate;
  }

  static Future<MyDriverUserModel?> checkReferralUser(String code) async {
    MyDriverUserModel? driverModel;
    try {
      var querySnapshot =
          await fireStore
              .collection(CollectionName.driverUsers)
              .where('referralCode', isEqualTo: code)
              .limit(1)
              .get();
      if (querySnapshot.docs.isNotEmpty) {
        driverModel = MyDriverUserModel.fromJson(
          querySnapshot.docs.first.data(),
        );
      } else {
        driverModel = null;
      }
    } catch (error) {
      log("Failed to fetch user: $error");
      driverModel = null;
    }
    return driverModel;
  }

  static Future<bool> updateDriverStatus(bool isOnline) async {
    bool isUpdate = false;
    await fireStore
        .collection(CollectionName.driverUsers)
        .doc(getCurrentUid())
        .update({'isOnline': isOnline})
        .catchError((error) {
          log("Failed to update user: $error");
          isUpdate = false;
        });
    return isUpdate;
  }

  static Future<bool> updateDriverWalletAmount(String amount) async {
    bool isUpdate = false;
    await fireStore
        .collection(CollectionName.driverUsers)
        .doc(getCurrentUid())
        .update({CollectionName.walletAmount: amount})
        .catchError((error) {
          log("Failed to update user: $error");
          isUpdate = false;
        });
    return isUpdate;
  }

  static Future<bool> updateReferralDriverWalletAmount(
    String amount,
    String uuid,
  ) async {
    bool isUpdate = false;
    await fireStore
        .collection(CollectionName.driverUsers)
        .doc(uuid)
        .update({CollectionName.walletAmount: amount})
        .catchError((error) {
          log("Failed to update user: $error");
          isUpdate = false;
        });
    return isUpdate;
  }

  static Future<bool> updateDriverStripeAccountId(
    String stripeAccountId,
  ) async {
    bool isUpdate = false;
    await fireStore
        .collection(CollectionName.driverUsers)
        .doc(getCurrentUid())
        .set({'stripeAccountId': stripeAccountId}, SetOptions(merge: true))
        .catchError((error) {
          log("Failed to update user: $error");
          isUpdate = false;
        });
    FireStoreUtils.getCurrentDriver();
    return isUpdate;
  }

  static Future getPrivacyPolicyAndtermsAndConditions() async {
    await fireStore
        .collection(CollectionName.settings)
        .doc("global")
        .get()
        .then((value) {
          if (value.exists) {
            Constants.termsAndConditionsHTML =
                value.data()!["termsAndConditions"];
            Constants.privacyPolicyHTML = value.data()!["privacyPolicy"];
            Constants.appVersion = value.data()!["appVersion"];
          }
        });
  }

  static Future getRideDistanceAndPoints() async {
    await fireStore
        .collection(CollectionName.settings)
        .doc("points")
        .get()
        .then((value) {
          if (value.exists) {
            Constants.rideDistanceValue =
                value.data()!["distance_value"].toString();
            Constants.ridePointsValue =
                value.data()!["points_value"].toString();
            Constants.referralPoints =
                value.data()!["referral_value"].toString();
            Constants.riderReferralPointsValue =
                value.data()!["Rider"]["points"].toString();
            Constants.driverReferralPointsValue =
                value.data()!["Gold"]["points"].toString();
            Constants.transferAmountValue =
                value.data()!["transfer_amount"].toString();
          }
        });
  }

  static Future getDriverRewardData() async {
    dynamic driverData;
    await fireStore
        .collection(CollectionName.settings)
        .doc("points")
        .get()
        .then((value) {
          if (value.exists) {
            driverData = value.data()!;
          }
        });
    return driverData;
  }

  static Future<String> getReferralAmount() async {
    String? referralValue;
    await fireStore
        .collection(CollectionName.settings)
        .doc("points")
        .get()
        .then((value) {
          if (value.exists) {
            referralValue = (value.data()!["referral_value"] ?? 0).toString();
          } else {
            referralValue = "0";
          }
        });
    return referralValue!;
  }

  static Future<DriverIdAcceptReject?> getAcceptedOrders(
    String orderId,
    String driverId,
  ) async {
    DriverIdAcceptReject? driverIdAcceptReject;
    await fireStore
        .collection(CollectionName.orders)
        .doc(orderId)
        .collection("acceptedDriver")
        .doc(driverId)
        .get()
        .then((value) async {
          if (value.exists) {
            driverIdAcceptReject = DriverIdAcceptReject.fromJson(value.data()!);
          }
        })
        .catchError((error) {
          log("Failed to update user: $error");
          driverIdAcceptReject = null;
        });
    return driverIdAcceptReject;
  }

  static Future<DriverIdAcceptReject?> getInterCItyAcceptedOrders(
    String orderId,
    String driverId,
  ) async {
    DriverIdAcceptReject? driverIdAcceptReject;
    await fireStore
        .collection(CollectionName.ordersIntercity)
        .doc(orderId)
        .collection("acceptedDriver")
        .doc(driverId)
        .get()
        .then((value) async {
          if (value.exists) {
            driverIdAcceptReject = DriverIdAcceptReject.fromJson(value.data()!);
          }
        })
        .catchError((error) {
          log("Failed to update user: $error");
          driverIdAcceptReject = null;
        });
    return driverIdAcceptReject;
  }

  static Future<bool> userExitOrNot(String uid) async {
    bool isExit = false;

    await fireStore
        .collection(CollectionName.driverUsers)
        .doc(uid)
        .get()
        .then((value) {
          if (value.exists) {
            isExit = true;
          } else {
            isExit = false;
          }
        })
        .catchError((error) {
          log("Failed to update user: $error");
          isExit = false;
        });
    return isExit;
  }

  static Future<bool> doesUserExistByEmail(String email) async {
    try {
      debugPrint(email);

      // Query the 'users' collection for a document with the matching email
      QuerySnapshot querySnapshot =
          await fireStore
              .collection(CollectionName.driverUsers)
              .where(CollectionName.email, isEqualTo: email)
              .get();

      // Check if any document exists with the given email
      if (querySnapshot.docs.isNotEmpty) {
        return true; // User with the given email exists
      } else {
        return false; // No user found with the given email
      }
    } catch (e) {
      // Handle any errors (e.g., network issues, Firestore issues)
      debugPrint('Error checking user existence by email: $e');
      return false; // Return false in case of an error
    }
  }

  static Future<bool> isPhoneNumberInUse(String fullPhoneNumber) async {
    try {
      debugPrint('Checking phone number: $fullPhoneNumber');
      // Query the 'users' collection for a document with the matching phone number
      QuerySnapshot querySnapshot =
          await fireStore
              .collection(CollectionName.driverUsers)
              .where(CollectionName.fullPhoneNumber, isEqualTo: fullPhoneNumber)
              .get();

      // Check if any document exists with the given phone number
      if (querySnapshot.docs.isNotEmpty) {
        return true; // Phone number is already in use
      } else {
        return false; // Phone number is not in use
      }
    } catch (e) {
      // Handle any errors (e.g., network issues, Firestore issues)
      debugPrint('Error checking phone number existence: $e');
      return false; // Returning false in case of an error
    }
  }

  // static Future<List<DocumentModel>> getDocumentList() async {
  //   List<DocumentModel> documentList = [];
  //   await fireStore
  //       .collection(CollectionName.documents)
  //       .where('enable', isEqualTo: true)
  //       .where('isDeleted', isEqualTo: false)
  //       .get()
  //       .then((value) {
  //     for (var element in value.docs) {
  //       DocumentModel documentModel = DocumentModel.fromJson(element.data());
  //       documentList.add(documentModel);
  //     }
  //   }).catchError((error) {
  //     log(error.toString());
  //   });
  //   return documentList;
  // }

  static Future<List<VehicleColorModel>> getVehicleColors() async {
    List<VehicleColorModel> vechileColorsList = [];
    await fireStore.collection(CollectionName.colors).get().then((value) {
      for (var element in value.docs) {
        VehicleColorModel documentModel = VehicleColorModel.fromJson(
          element.data(),
        );
        vechileColorsList.add(documentModel);
      }
    });
    return vechileColorsList;
  }

  static Future<String> getCurrentServiceName(String id) async {
    String service = "";
    await fireStore
        .collection(CollectionName.service)
        .where(CollectionName.id, isEqualTo: id)
        .get()
        .then((value) {
          ServiceModel documentModel = ServiceModel.fromJson(
            value.docs.first.data(),
          );
          service = documentModel.title ?? '';
        })
        .catchError((error) {
          log(error.toString());
        });
    return service;
  }

  static Future<List<ServiceModel>> getService() async {
    List<ServiceModel> serviceList = [];
    await fireStore
        .collection(CollectionName.service)
        .where('enable', isEqualTo: true)
        .get()
        .then((value) {
          for (var element in value.docs) {
            ServiceModel documentModel = ServiceModel.fromJson(element.data());
            serviceList.add(documentModel);
          }
        })
        .catchError((error) {
          log(error.toString());
        });
    return serviceList;
  }

  static Future<List<CarBrandModel>> getCarBrandsList() async {
    List<CarBrandModel> carBrandsList = [];
    await fireStore.collection(CollectionName.brands).get().then((value) {
      for (var element in value.docs) {
        CarBrandModel documentModel = CarBrandModel.fromJson(element.data());
        carBrandsList.add(documentModel);
      }
    });
    return carBrandsList;
  }

  static Future<List<VehicleModels>> getVehicleModelsList(
    String brandId,
  ) async {
    List<VehicleModels> vehicleModelsList = [];
    await fireStore
        .collection(CollectionName.models)
        .where("brandId", isEqualTo: brandId)
        .get()
        .then((value) {
          for (var element in value.docs) {
            VehicleModels documentModel = VehicleModels.fromJson(
              element.data(),
            );
            vehicleModelsList.add(documentModel);
          }
        });
    return vehicleModelsList;
  }

  static Future<MyDriverDocumentModel?> getDocumentOfDriver() async {
    MyDriverDocumentModel? driverDocumentModel;
    await fireStore
        .collection(CollectionName.driverDocument)
        .doc(getCurrentUid())
        .get()
        .then((value) async {
          if (value.exists) {
            driverDocumentModel = MyDriverDocumentModel.fromJson(value.data()!);
          }
        });
    return driverDocumentModel;
  }

  static Future<MyDriverDocumentModel?> getDocumentOfDriverWithId(
    String id,
  ) async {
    MyDriverDocumentModel? driverDocumentModel;
    await fireStore
        .collection(CollectionName.driverDocument)
        .doc(id)
        .get()
        .then((value) async {
          if (value.exists) {
            driverDocumentModel = MyDriverDocumentModel.fromJson(value.data()!);
          }
        });
    return driverDocumentModel;
  }

  // Update driver LatLan
  static Future<void> updateDriverLocation({
    required String orderId,
    required LocationLatLng location,
  }) async {
    try {
      DocumentReference<Map<String, dynamic>> orderDoc = fireStore
          .collection(CollectionName.orders)
          .doc(orderId);
      await orderDoc.update({
        "${CollectionName.selectedDriver}.${CollectionName.location}": {
          CollectionName.latitude: location.latitude,
          CollectionName.longitude: location.longitude,
        },
      });
      debugPrint("Driver location updated successfully.");
    } catch (e) {
      debugPrint("Error updating driver location: $e");
      rethrow;
    }
  }

  static Future<void> updateDriverIsDriving(bool isDriving) async {
    try {
      final docRef = fireStore
          .collection(CollectionName.driverUsers)
          .doc(getCurrentUid());

      final docSnap = await docRef.get();

      if (docSnap.exists) {
        final data = docSnap.data();
        if (data != null && data.containsKey(CollectionName.isDriving)) {
          // Key exists, update it
          await docRef.update({CollectionName.isDriving: isDriving});
        } else {
          // Key does not exist, set it (merge to avoid overwriting)
          await docRef.set({
            CollectionName.isDriving: isDriving,
          }, SetOptions(merge: true));
        }
        log("Updated Driver isDriving Successfully!");
      }
    } catch (e) {
      debugPrint("Error updating driver isDriving: $e");
    }
  }

  static Future<void> updateDriverCurrentLocation({
    required double currentLatitude,
    required double currentLongitude,
  }) async {
    try {
      await fireStore
          .collection(CollectionName.driverUsers)
          .doc(getCurrentUid())
          .update({
            CollectionName.location: {
              CollectionName.latitude: currentLatitude,
              CollectionName.longitude: currentLongitude,
            },
          })
          .whenComplete(() {
            log("Updated Driver Location Successfully!");
          })
          .catchError((error) {
            log("Failed to update Driver Location: $error");
          });
    } catch (e) {
      debugPrint("Error updating driver location: $e");
    }
  }

  static Future<bool> uploadDriverDocument(
    MyDriverDocumentModel documents,
  ) async {
    bool isAdded = false;
    await fireStore
        .collection(CollectionName.driverDocument)
        .doc(getCurrentUid())
        .set(documents.toJson())
        .then((value) {
          isAdded = true;
        })
        .catchError((error) {
          isAdded = false;
          log(error.toString());
        });

    return isAdded;
  }

  // static Future<List<VehicleTypeModel>?> getVehicleType() async {
  //   List<VehicleTypeModel> vehicleList = [];
  //   await fireStore
  //       .collection(CollectionName.vehicleType)
  //       .where('enable', isEqualTo: true)
  //       .get()
  //       .then((value) async {
  //     for (var element in value.docs) {
  //       VehicleTypeModel vehicleModel =
  //           VehicleTypeModel.fromJson(element.data());
  //       vehicleList.add(vehicleModel);
  //     }
  //   });
  //   return vehicleList;
  // }

  // static Future<List<DriverRulesModel>?> getDriverRules() async {
  //   List<DriverRulesModel> driverRulesModel = [];
  //   await fireStore
  //       .collection(CollectionName.driverRules)
  //       .where('enable', isEqualTo: true)
  //       .where('isDeleted', isEqualTo: false)
  //       .get()
  //       .then((value) async {
  //     for (var element in value.docs) {
  //       DriverRulesModel vehicleModel =
  //           DriverRulesModel.fromJson(element.data());
  //       driverRulesModel.add(vehicleModel);
  //     }
  //   });
  //   return driverRulesModel;
  // }
  static Future<NewOrderModel> checkDriverActiveRide() async {
    NewOrderModel orderModel = NewOrderModel();
    try {
      QuerySnapshot<Map<String, dynamic>> querySnapshot =
          await fireStore
              .collection(CollectionName.orders)
              .where(CollectionName.status, isEqualTo: StaticStrings.inProgress)
              .where(CollectionName.driverId, isEqualTo: getCurrentUid())
              .orderBy(
                "${CollectionName.leastCurrentBid}.${CollectionName.updatedAt}",
                descending: true,
              )
              .limit(1)
              .get();

      // Check if any documents were returned
      if (querySnapshot.docs.isNotEmpty) {
        final document = querySnapshot.docs.first;
        final data = document.data();
        orderModel = NewOrderModel.fromJson(data);

        return orderModel; // Return the first matching document
      } else {
        debugPrint('No matching order found');
        return orderModel;
      }
    } catch (e) {
      debugPrint("Error updating driverBidList: $e");
      return orderModel; // Indicate failure
    }
  }

  static Future<bool> updateOrder(
    String orderId,
    DriverBidsModel driverBid,
  ) async {
    try {
      DocumentReference<Map<String, dynamic>> orderRef = fireStore
          .collection(CollectionName.orders)
          .doc(orderId);

      DocumentSnapshot<Map<String, dynamic>> existingOrderSnapshot =
          await orderRef.get();

      if (existingOrderSnapshot.exists) {
        // If the document exists, update the existing document
        await orderRef.update({
          CollectionName.driverId: driverBid.driverId,
          CollectionName.status: StaticStrings.inProgress,
          CollectionName.selectedDriver: driverBid.toJson(),
          CollectionName.finalRate: driverBid.bidAmount?.toString(),
        });
        debugPrint("Driver bid updated successfully.");
      } else {
        // If no document exists
        debugPrint("Can't Updaate.");
      }

      return true; // Indicate successful operation
    } catch (e) {
      debugPrint("Error updating driverBidList: $e");
      return false; // Indicate failure
    }
  }

  static Future<List<QueryDocumentSnapshot<Map<String, dynamic>>>>
  getMyOrders() async {
    List<QueryDocumentSnapshot<Map<String, dynamic>>> orders = [];
    try {
      final ordersSnapshot =
          await FirebaseFirestore.instance
              .collection(CollectionName.orders)
              .where(CollectionName.driverId, isEqualTo: getCurrentUid())
              .get();
      orders = ordersSnapshot.docs;
    } catch (error) {
      debugPrint("Error===========>$error");
    }
    return orders;
  }

  static StreamController<List<NewOrderModel>>? getOrderRequestController;

  static Stream<List<NewOrderModel>> getNewOrders(
    double? latitude,
    double? longitude,
    String orderType,
  ) async* {
    if (latitude == null || longitude == null) {
      yield [];
      return;
    }
    try {
      final currentTime = DateTime.now();
      final DateTime minTimestamp = currentTime.subtract(
        Duration(seconds: Constants.totalTimer),
      );
      getOrderRequestController =
          StreamController<List<NewOrderModel>>.broadcast();
      final radius = double.parse(Constants.radius);

      Query<Map<String, dynamic>> query =
          orderType == ""
              ? fireStore
                  .collection(CollectionName.orders)
                  .where(
                    CollectionName.serviceId,
                    whereIn: Constants.validServicesList,
                  )
                  .where(
                    CollectionName.status,
                    isEqualTo: StaticStrings.pendingText,
                  )
                  .where(
                    "${CollectionName.leastCurrentBid}.${CollectionName.updatedAt}",
                    isGreaterThanOrEqualTo: Timestamp.fromDate(minTimestamp),
                  )
                  .orderBy(
                    "${CollectionName.leastCurrentBid}.${CollectionName.updatedAt}",
                    descending: true,
                  )
                  .limit(3) // Get only the top 3 documents
              : fireStore
                  .collection(CollectionName.orders)
                  .where(
                    CollectionName.serviceId,
                    whereIn: Constants.validServicesList,
                  )
                  .where(
                    CollectionName.status,
                    isEqualTo: StaticStrings.pendingText,
                  )
                  .where(CollectionName.orderType, isEqualTo: orderType)
                  .where(
                    "${CollectionName.leastCurrentBid}.${CollectionName.updatedAt}",
                    isGreaterThanOrEqualTo: Timestamp.fromDate(minTimestamp),
                  )
                  .orderBy(
                    "${CollectionName.leastCurrentBid}.${CollectionName.updatedAt}",
                    descending: true,
                  )
                  .limit(3); // Get only the top 3 documents

      query
          .snapshots()
          .listen((querySnapshot) async {
            debugPrint(
              "Query triggered, found ${querySnapshot.docs.length} documents",
            );
            List<NewOrderModel> ordersList = [];

            // Process documents concurrently
            await Future.wait(
              querySnapshot.docs.map((document) async {
                if (localUserUuid != null) {
                  final data = document.data();
                  NewOrderModel orderModel = NewOrderModel.fromJson(data);

                  double distance = _calculateDistance(
                    point1: LatLng(latitude, longitude),
                    point2: LatLng(
                      orderModel.sourceLocationLAtLng?.latitude ?? 0,
                      orderModel.sourceLocationLAtLng?.longitude ?? 0,
                    ),
                  );

                  if (distance <= radius) {
                    debugPrint("in Radius");

                    // Fetch driver bids concurrently
                    // final driversBidListRef = await fireStore
                    //     .collection(CollectionName.orders)
                    //     .doc(orderModel.id)
                    //     .collection(CollectionName.driverBidsList)
                    //     .get();

                    // orderModel.driverBidsList = driversBidListRef.docs
                    //     .map((doc) => DriverBidsModel.fromJson(doc.data()))
                    //     .toList();

                    // // Remove bids by current user
                    // orderModel.driverBidsList?.removeWhere((driverModel) =>
                    //     driverModel.driverId == FireStoreUtils.getCurrentUid());

                    ordersList.add(orderModel);
                  }
                }
              }).toList(),
            );
            debugPrint("Shufflled");

            // Shuffle the results for randomnes
            ordersList.shuffle();

            if (getOrderRequestController == null ||
                getOrderRequestController!.isClosed) {
              debugPrint("Stream Closed");
              getOrderRequestController =
                  StreamController<List<NewOrderModel>>.broadcast();
            }
            debugPrint("Push the updated list to the stream controller");
            // Push the updated list to the stream controller
            getOrderRequestController?.sink.add(ordersList);
          })
          .onError((error) {
            debugPrint("Firestore Query Error: $error");
          });

      debugPrint("Called : On Stream");
    } catch (e) {
      debugPrint("Error processing Firestore query: $e");
      debugPrint("Called : Off Stream");
    }

    yield* getOrderRequestController?.stream ?? Stream.empty();
  }

  static closeOrderStream() async {
    if (getOrderRequestController != null) {
      if (!getOrderRequestController!.isClosed) {
        debugPrint("Called : On Cancel Stream");
        // getOrderRequestController?.sink.add([]); // Emit empty list
        await getOrderRequestController!.close(); // Close the controller
        // getOrderRequestController = null;
      }
    }
  }

  /// Get Bidded DriversList
  static Stream<List<DriverBidsModel>> getDriversBidding(
    String orderId,
  ) async* {
    QuerySnapshot<Map<String, dynamic>> driversBidListRef =
        await fireStore
            .collection(CollectionName.orders)
            .doc(orderId)
            .collection(CollectionName.driverBidsList)
            .orderBy('timestamp', descending: false) // Order by timestamp
            .get();
    // Get the current driverBidList or initialize it as an empty list
    List<DriverBidsModel> driverBidList =
        driversBidListRef.docs
            .map((doc) => DriverBidsModel.fromJson(doc.data()))
            .toList();
    yield driverBidList.toList();
  }

  // static StreamController<List<DriverBidModel>>?
  //     getBiddingDriversListController;

  // static Stream<List<DriverBidModel>> getDriversBidding(String orderId
  //     // double? latitude, double? longLatitude)
  //     ) async* {
  //   getBiddingDriversListController =
  //       StreamController<List<DriverBidModel>>.broadcast();
  //   List<DriverBidModel> driversList = [];
  //   Query<Map<String, dynamic>> query = fireStore
  //       .collection(CollectionName.orders)
  //       .where('id', isEqualTo: orderId);

  //   query.get().then((QuerySnapshot<Map<String, dynamic>> snapshot) {
  //     for (var doc in snapshot.docs) {
  //       // Access the order data
  //       Map<String, dynamic> orderData = doc.data();
  //       NewOrderModel orderModel = NewOrderModel.fromJson(orderData);

  //       // Access driversBids if it exists
  //       if (orderModel.driverBidList != null) {
  //         for (var driverBid in orderModel.driverBidList!) {
  //           if (!driverBid.driverId!.contains(FireStoreUtils.getCurrentUid())) {
  //             driversList.add(driverBid);
  //           }
  //         }
  //       }
  //     }
  //     // Push the updated list to the stream controller
  //     getBiddingDriversListController!.sink.add(driversList);
  //   }).catchError((error) {
  //     debugPrint('Error fetching data: $error');
  //   });

  //   yield* getBiddingDriversListController!.stream;
  // }

  // closeDriverBiddingStream() {
  //   if (getBiddingDriversListController != null) {
  //     getBiddingDriversListController!.close();
  //   }
  // }
  //===========================================================
  // Accept Instant Ride
  static Future<bool> acceptInstantRide(
    String orderId,
    DriverBidsModel driverBid,
  ) async {
    try {
      // Reference to the driverBidsList subcollection under the specific order
      CollectionReference<Map<String, dynamic>> driverBidsListRef = fireStore
          .collection(CollectionName.orders)
          .doc(orderId)
          .collection(CollectionName.driverBidsList);

      // Check if the driverBid for the current driver already exists in the subcollection
      DocumentReference<Map<String, dynamic>> driverBidDocRef =
          driverBidsListRef.doc(driverBid.driverId);

      // Check if the document exists
      DocumentSnapshot<Map<String, dynamic>> existingBidSnapshot =
          await driverBidDocRef.get();
      if (existingBidSnapshot.exists) {
        // If the document exists, update the existing document
        await driverBidDocRef.update({
          CollectionName.bidAmount: driverBid.bidAmount,
          CollectionName.timestamp: driverBid.timestamp,
        });
        debugPrint("Driver bid updated successfully.");
      } else {
        // If no document exists, add a new driver bid document with driverId as the document ID
        await driverBidDocRef.set(driverBid.toJson());
        debugPrint("Driver bid added successfully.");
      }

      DocumentReference<Map<String, dynamic>> orderRef = fireStore
          .collection(CollectionName.orders)
          .doc(orderId);

      DocumentSnapshot<Map<String, dynamic>> existingOrderSnapshot =
          await orderRef.get();

      if (existingOrderSnapshot.exists) {
        // If the document exists, update the existing document
        await orderRef.update({
          "${CollectionName.leastCurrentBid}.${CollectionName.bidAmount}":
              driverBid.bidAmount,
          "${CollectionName.leastCurrentBid}.${CollectionName.driverId}":
              driverBid.driverId,
          "${CollectionName.leastCurrentBid}.${CollectionName.updatedAt}":
              Timestamp.now(),
        });
        debugPrint("Driver bid updated successfully.");
      } else {
        // If no document exists
        debugPrint("Can't Updaate.");
      }

      return true;
    } catch (e) {
      debugPrint("Error updating driverBidList: $e");
      return false; // Indicate failure
    }
  }

  //===========================================================
  // Accept Customer Offer
  static Future<bool> acceptCustomerOffer(
    String orderId,
    DriverBidsModel driverBid,
  ) async {
    try {
      DocumentReference<Map<String, dynamic>> orderRef = fireStore
          .collection(CollectionName.orders)
          .doc(orderId);
      await fireStore.runTransaction((transaction) async {
        DocumentSnapshot<Map<String, dynamic>> existingOrderSnapshot =
            await transaction.get(orderRef);

        if (existingOrderSnapshot.exists) {
          // If the document exists, update the existing document
          await orderRef.update({
            CollectionName.status: StaticStrings.inProgress,
            CollectionName.finalRate: driverBid.customerBidAmount.toString(),
            CollectionName.selectedDriver: driverBid.toJson(),
            CollectionName.driverId: driverBid.driverId,
          });
          debugPrint("Order Assigned successfully.");
        } else {
          // If no document exists
          debugPrint("Can't Assigne Order.");
        }
      });
      return true;
    } catch (e) {
      debugPrint("Error updating driverBidList: $e");
      return false; // Indicate failure
    }
  }

  //===========================================================
  // add DriverViews
  static Future<bool> addODriverView(
    String orderId,
    DriverViewsModel driverView,
  ) async {
    bool isAdded = false;
    try {
      // Reference to the driverViews subcollection of the specific order
      await fireStore
          .collection(CollectionName.orders)
          .doc(orderId)
          .collection(CollectionName.driverViews)
          .doc(driverView.id)
          .set(driverView.toJson())
          .then((value) => isAdded = true);

      // Add the driverView to the subcollection
      // await driverViewsRef.add(driverView.toJson());
    } catch (e) {
      isAdded = false;
      debugPrint("Error updating driverBidViews: $e");
    }
    return isAdded;
  }

  //===========================================================
  // remove DriverView
  static Future<bool> removeODriverView(
    String orderId,
    String driverViewId,
  ) async {
    bool isDeleted = false;
    try {
      // Reference to the specific document in the driverViews subcollection
      await fireStore
          .collection(CollectionName.orders)
          .doc(orderId)
          .collection(CollectionName.driverViews)
          .doc(driverViewId)
          .delete()
          .then((value) => isDeleted = true);
    } catch (e) {
      isDeleted = false;
      debugPrint("Error removing driverView: $e");
    }
    return isDeleted;
  }

  //===========================================================
  // Updatee Driver Offer
  static Future<bool> updateDriverOffer(
    String orderId,
    double offerRate,
  ) async {
    try {
      // Reference to the orders collection
      CollectionReference<Map<String, dynamic>> ordersRef = fireStore
          .collection(CollectionName.orders);
      // Create a StreamSubscription
      StreamSubscription<QuerySnapshot<Map<String, dynamic>>>? subscription;

      subscription = ordersRef.snapshots().listen((
        QuerySnapshot<Map<String, dynamic>> snapshot,
      ) async {
        if (orderId != "") {
          QueryDocumentSnapshot<Map<String, dynamic>>? doc = snapshot.docs
              .firstWhereOrNull((element) => element.id == orderId);
          NewOrderModel orderModel =
              (doc == null
                  ? NewOrderModel()
                  : NewOrderModel.fromJson(doc.data()));
          if (orderModel.status == StaticStrings.pendingText) {
            // Reference to the driverBidsList subcollection under the specific order
            CollectionReference<Map<String, dynamic>> driverBidsListRef =
                fireStore
                    .collection(CollectionName.orders)
                    .doc(orderId)
                    .collection(CollectionName.driverBidsList);
            // Check if the driverBid for the current driver already exists in the subcollection
            DocumentReference<Map<String, dynamic>> driverBidDocRef =
                driverBidsListRef.doc(getCurrentUid());
            // Get all bids in the driverBidsList subcollection
            QuerySnapshot<Map<String, dynamic>> driverSnapshot =
                await driverBidsListRef.get();
            List<DriverBidsModel> driversList = [];
            if (driverSnapshot.docs.isNotEmpty) {
              for (var bidDoc in driverSnapshot.docs) {
                final bidData = bidDoc.data();
                final bid = DriverBidsModel.fromJson(bidData);
                driversList.add(bid);
              }
            }

            // Check if the document exists
            DocumentSnapshot<Map<String, dynamic>> existingBidSnapshot =
                await driverBidDocRef.get();
            if (existingBidSnapshot.exists) {
              // If the document exists, update the existing document
              await driverBidDocRef.update({
                CollectionName.customerBidAmount: offerRate,
              });
              debugPrint("Driver offer updated successfully.");
            }
          }
          // Cancel the subscription after execution
          await subscription?.cancel();
          debugPrint("Firestore listener cancelled.");
        }
      });

      return true;
    } catch (e) {
      debugPrint("Error updating driverBidList: $e");
      return false; // Indicate failure
    }
  }

  //===========================================================
  // addOrReplaceDriverOffer
  static Future<bool> addOrReplaceDriverOffer(
    String orderId,
    DriverBidsModel driverBid,
  ) async {
    try {
      // Get the order document
      DocumentSnapshot<Map<String, dynamic>> orderSnapshot =
          await fireStore.collection(CollectionName.orders).doc(orderId).get();

      if (!orderSnapshot.exists) {
        debugPrint("Order not found.");
        return false;
      }

      NewOrderModel orderModel = NewOrderModel.fromJson(orderSnapshot.data()!);

      // Only continue if status is pending
      if (orderModel.status != StaticStrings.pendingText) {
        debugPrint("Order is not pending.");
        return false;
      }

      // Reference to driver bids
      CollectionReference<Map<String, dynamic>> driverBidsRef = fireStore
          .collection(CollectionName.orders)
          .doc(orderId)
          .collection(CollectionName.driverBidsList);

      DocumentReference<Map<String, dynamic>> driverBidDocRef = driverBidsRef
          .doc(driverBid.driverId);

      // Check if driver's bid already exists
      DocumentSnapshot<Map<String, dynamic>> existingBid =
          await driverBidDocRef.get();

      if (existingBid.exists) {
        // Update existing bid
        await driverBidDocRef.update({
          CollectionName.bidAmount: driverBid.bidAmount,
          CollectionName.timestamp: driverBid.timestamp,
          CollectionName.isCustomerBidding: driverBid.isCustomerBidding,
          CollectionName.distance: driverBid.distance,
          CollectionName.reachTime: driverBid.reachTime,
        });
        debugPrint("Driver offer updated.");
      } else {
        // Create new bid
        await driverBidDocRef.set(driverBid.toJson());
        debugPrint("Driver offer added.");
      }

      // Update leastCurrentBid atomically if on bidding screen
      if (Get.currentRoute == RouterHelper.biddingScreen) {
        await fireStore.runTransaction((transaction) async {
          transaction.update(orderSnapshot.reference, {
            "${CollectionName.leastCurrentBid}.${CollectionName.bidAmount}":
                driverBid.bidAmount,
            "${CollectionName.leastCurrentBid}.${CollectionName.updatedAt}":
                driverBid.timestamp,
          });
          debugPrint("leastCurrentBid updated.");
        });
      }

      return true;
    } catch (e) {
      debugPrint("Error in addOrReplaceDriverOffer: $e");
      return false;
    }
  }

  //===========================================================
  //Update addOrReplaceDriverBid
  static Future<bool> addOrReplaceDriverBid(
    String? orderId,
    DriverBidsModel driverBid,
  ) async {
    try {
      if (orderId == null) return false;

      final ordersRef = fireStore.collection(CollectionName.orders);
      final orderDocRef = ordersRef.doc(orderId);
      final driverBidsListRef = orderDocRef.collection(
        CollectionName.driverBidsList,
      );
      final driverBidDocRef = driverBidsListRef.doc(driverBid.driverId);

      // Run everything in a single transaction
      return await fireStore.runTransaction((transaction) async {
        // Get current order data
        final orderSnapshot = await transaction.get(orderDocRef);
        if (!orderSnapshot.exists) return false;

        final orderData = orderSnapshot.data()!;
        final orderModel = NewOrderModel.fromJson(orderData);
        final currentLeastBid =
            orderModel.leastCurrentBid?.bidAmount ?? double.infinity;

        // Add or update the driver's bid
        final existingBidSnapshot = await transaction.get(driverBidDocRef);
        if (existingBidSnapshot.exists) {
          transaction.update(driverBidDocRef, {
            CollectionName.bidAmount: driverBid.bidAmount,
            CollectionName.timestamp: driverBid.timestamp,
          });
        } else {
          transaction.set(driverBidDocRef, driverBid.toJson());
        }

        // Only update leastCurrentBid if this bid is lower
        if (driverBid.bidAmount! < currentLeastBid) {
          transaction.update(orderDocRef, {
            "${CollectionName.leastCurrentBid}.${CollectionName.bidAmount}":
                driverBid.bidAmount,
            "${CollectionName.leastCurrentBid}.${CollectionName.driverId}":
                driverBid.driverId,
            "${CollectionName.leastCurrentBid}.${CollectionName.updatedAt}":
                Timestamp.now(),
          });
        }

        return true;
      });
    } catch (e) {
      debugPrint("Error in addOrReplaceDriverBid: $e");
      return false;
    }
  }

  //===========================================================
  // Listen Selected Driver
  static Future<bool?> isSelectedDriver(String orderId) async {
    bool? isCurrentUser;
    DocumentReference<Map<String, dynamic>> orderDoc = fireStore
        .collection(CollectionName.orders)
        .doc(orderId);

    // Fetch the current order data
    DocumentSnapshot<Map<String, dynamic>> orderSnapShot = await orderDoc.get();
    final orderData = orderSnapShot.data()!;

    final selectedDriver = orderData[CollectionName.selectedDriver];

    if (selectedDriver == null) {
      isCurrentUser = null;
    } else {
      if (selectedDriver["driverId"] == null) {
        // Do nothing if selectedDriver is null
        if (orderData[CollectionName.status] != StaticStrings.pendingText) {
          isCurrentUser = false;
        } else {
          isCurrentUser = null;
        }
      } else {
        final driverId = selectedDriver[CollectionName.driverId];
        if (driverId == getCurrentUid()) {
          // Navigate to the Congratulation screen
          isCurrentUser = true;
        } else {
          // Pop the current screen
          isCurrentUser = false;
        }
      }
    }
    return isCurrentUser;
  }

  //===========================================================
  //remove CurrentDriver from driversList
  static Future<bool> removeDriverBid(String orderId) async {
    try {
      // Reference to the driverBid subcollection under the order
      CollectionReference<Map<String, dynamic>> driverBidsListRef = fireStore
          .collection(CollectionName.orders)
          .doc(orderId)
          .collection(CollectionName.driverBidsList);

      // Reference to the specific driver bid document using the current driverId
      String driverId = getCurrentUid(); // Get the current user ID
      DocumentReference<Map<String, dynamic>> driverBidDocRef =
          driverBidsListRef.doc(driverId);

      // Check if the document exists
      DocumentSnapshot<Map<String, dynamic>> driverBidSnapshot =
          await driverBidDocRef.get();

      if (driverBidSnapshot.exists) {
        // If the document exists, delete the driver bid document
        await driverBidDocRef.delete();
        debugPrint("Driver bid removed successfully.");
      } else {
        debugPrint("No driver bid found to remove.");
      }

      return true; // Indicate successful operation
    } catch (e) {
      debugPrint("Error removing driverBid: $e");
      return false; // Indicate failure
    }
  }

  //===========================================================
  // Get Single Order
  static Future<NewOrderModel> getNewOrder(String orderId) async {
    NewOrderModel orderModel = NewOrderModel();
    await fireStore.collection(CollectionName.orders).doc(orderId).get().then((
      value,
    ) {
      if (value.data() != null) {
        orderModel = NewOrderModel.fromJson(value.data()!);
      }
    });
    return orderModel;
  }

  //===========================================================
  // static updateSelectedDriver(DriverBidsModel driver) async {
  //   try {
  //     // Reference to the specific order document in the Firestore
  //     DocumentReference<Map<String, dynamic>> orderDoc = fireStore
  //         .collection(CollectionName.orders)
  //         .doc("026457b3-3aaa-44bc-a86f-bf324b213347");

  //     // Update the driverWaitingTime key in the order document
  //     await orderDoc.update({
  //       'selectedDriver': driver.toJson(),
  //     });

  //     debugPrint("Driver waiting time updated successfully.");
  //     return true; // Indicate successful operation
  //   } catch (e) {
  //     debugPrint("Error updating driver waiting time: $e");
  //     return false; // Indicate failure
  //   }
  // }

  // Update Driveer Waiting Timer
  static Future<bool> updateDriverWaitingTimer(
    String orderId,
    String time,
  ) async {
    try {
      // Reference to the specific order document in the Firestore
      DocumentReference<Map<String, dynamic>> orderDoc = fireStore
          .collection(CollectionName.orders)
          .doc(orderId);

      // Update the driverWaitingTime key in the order document
      await orderDoc.update({CollectionName.driverWaitingTime: time});

      debugPrint("Driver waiting time updated successfully.");
      return true; // Indicate successful operation
    } catch (e) {
      debugPrint("Error updating driver waiting time: $e");
      return false; // Indicate failure
    }
  }

  // Update Driver Reach Time
  static Future<bool> updateDriverReachTimer(
    String orderId,
    String time,
  ) async {
    try {
      // Reference to the specific order document in the Firestore
      DocumentReference<Map<String, dynamic>> orderDoc = fireStore
          .collection(CollectionName.orders)
          .doc(orderId);

      // Update the driverReachTime key in the order document
      await orderDoc.update({CollectionName.driverReachTime: time});

      debugPrint("Driver Reach time updated successfully.");
      return true; // Indicate successful operation
    } catch (e) {
      debugPrint("Error updating driver waiting time: $e");
      return false; // Indicate failure
    }
  }

  // Update Driver Reach Time
  static Future<bool> updateIsRideStarted(
    String orderId,
    bool isRideStarted,
  ) async {
    try {
      // Reference to the specific order document in the Firestore
      DocumentReference<Map<String, dynamic>> orderDoc = fireStore
          .collection(CollectionName.orders)
          .doc(orderId);

      // Update the driverReachTime key in the order document
      await orderDoc.update({CollectionName.isRideStarted: isRideStarted});

      debugPrint("Driver Arrived updated successfully.");
      return true; // Indicate successful operation
    } catch (e) {
      debugPrint("Error updating driver Arrival: $e");
      return false; // Indicate failure
    }
  }

  // Update Start Time
  static Future<bool> updateRideStartedTime(
    String orderId,
    Timestamp startRideTime,
  ) async {
    try {
      // Reference to the specific order document in the Firestore
      DocumentReference<Map<String, dynamic>> orderDoc = fireStore
          .collection(CollectionName.orders)
          .doc(orderId);

      // Update the driverReachTime key in the order document
      await orderDoc.update({CollectionName.startRideTime: startRideTime});

      debugPrint("Ride Start updated successfully.");
      return true; // Indicate successful operation
    } catch (e) {
      debugPrint("Error updating Ride Start: $e");
      return false; // Indicate failure
    }
  }

  // update Ride Complete Time
  static Future<bool> updateRideEndedTime(
    String orderId,
    Timestamp endRideTime,
    String totalTime,
  ) async {
    try {
      // Reference to the specific order document in the Firestore
      DocumentReference<Map<String, dynamic>> orderDoc = fireStore
          .collection(CollectionName.orders)
          .doc(orderId);

      // Update the driverReachTime key in the order document
      await orderDoc.update({
        CollectionName.endRideTime: endRideTime,
        CollectionName.totalRideTime: totalTime,
      });

      debugPrint("Ride Start updated successfully.");
      return true; // Indicate successful operation
    } catch (e) {
      debugPrint("Error updating Ride Start: $e");
      return false; // Indicate failure
    }
  }

  // Update Ride Completed
  static Future<bool> updateRideStatus(
    String orderId,
    String status,
    bool isPaymentStatus,
  ) async {
    try {
      // Reference to the specific order document in the Firestore
      DocumentReference<Map<String, dynamic>> orderDoc = fireStore
          .collection(CollectionName.orders)
          .doc(orderId);

      // Update the driverReachTime key in the order document
      await orderDoc.update(
        isPaymentStatus
            ? {
              CollectionName.status: status,
              CollectionName.paymentStatus: isPaymentStatus,
            }
            : {CollectionName.status: status},
      );

      debugPrint("Driver completed Ride successfully.");
      return true; // Indicate successful operation
    } catch (e) {
      debugPrint("Error updating driver Arrival: $e");
      return false; // Indicate failure
    }
  }

  static Future<bool> updateRidePoints(String orderId) async {
    try {
      // Reference to the specific order document in the Firestore
      DocumentReference<Map<String, dynamic>> orderDoc = fireStore
          .collection(CollectionName.orders)
          .doc(orderId);

      // Update the driverReachTime key in the order document
      await orderDoc.update({
        CollectionName.ridePoints: Constants.ridePointsValue,
      });

      debugPrint("Driver Arrived updated successfully.");
      return true; // Indicate successful operation
    } catch (e) {
      debugPrint("Error updating driver Arrival: $e");
      return false; // Indicate failure
    }
  }

  //===========================================================
  static late Stream<DocumentSnapshot> orderStream;
  static StreamSubscription<DocumentSnapshot>? orderStreamSubscription;

  static listenForOrderStatus(String orderId) async {
    debugPrint("Listening Order Id $orderId");
    if (orderStreamSubscription != null) {
      orderStreamSubscription!.cancel();
    }
    // orderStream.drain();
    // orderStream =
    //     fireStore.collection(CollectionName.orders).doc(orderId).snapshots();

    orderStreamSubscription = fireStore
        .collection(CollectionName.orders)
        .doc(orderId)
        .snapshots()
        .listen((snapshot) async {
          if (snapshot.exists) {
            final data = snapshot.data() as Map<String, dynamic>;
            NewOrderModel orderModel = NewOrderModel.fromJson(data);
            final status = orderModel.status;

            if (status == StaticStrings.cancelledText) {
              updateDriverIsDriving(false);
              LocalDb.storeRideStartValue(false);
              LocalDb.storeRideStartTimeValue('');
              resumeOrderStatusListner();
              debugPrint("RouterHelper.homeScreen $orderId");
              await Future.delayed(const Duration(seconds: 1));
              if (Get.currentRoute != RouterHelper.homeScreen) {
                Get.offAllNamed(RouterHelper.homeScreen);
              }
              removerOrderStatusListner();
              final biddingController = BiddingController();
              final liveTrackingController = LiveTrackingController();
              biddingController.resetValue();
              liveTrackingController.resetValue();
              liveTrackingController.resetLocalStorageData();
              // Get.until((route) => Get.currentRoute == RouterHelper.homeScreen);
            } else if (status == StaticStrings.completedText) {
              debugPrint("RouterHelper.homeScreen");
              // Get.offAllNamed(RouterHelper.homeScreen);
              updateDriverIsDriving(false);
              removerOrderStatusListner();
              // Get.until((route) => Get.currentRoute == RouterHelper.homeScreen);
            }
          }
        });
  }

  static resumeOrderStatusListner() {
    if (getOrderRequestController == null) {
      if (getOrderRequestController!.isClosed) {
        getOrderRequestController =
            StreamController<List<NewOrderModel>>.broadcast();
      }
    }
  }

  static removerOrderStatusListner() {
    orderStreamSubscription!.cancel();
    // orderStream.drain();
  }

  //===========================================================
  static Future<bool> cancelRide(
    String orderId,
    String cancelReason,
    String cancelReasonDescription,
  ) async {
    try {
      // Reference to the specific order document in the Firestore
      DocumentReference<Map<String, dynamic>> orderDoc = fireStore
          .collection(CollectionName.orders)
          .doc(orderId);

      // Update the driverReachTime key in the order document
      await orderDoc.update({
        CollectionName.status: StaticStrings.cancelledText,
        CollectionName.cancelledBy: StaticStrings.driverText.toLowerCase(),
        CollectionName.cancelReason: cancelReason,
        CollectionName.cancelReasonDescription: cancelReasonDescription,
      });

      debugPrint("Driver cancel Ride successfully.");
      return true; // Indicate successful operation
    } catch (e) {
      debugPrint("Error canceling Ride: $e");
      return false; // Indicate failure
    }
  }

  //===========================================================

  static Future<double> getTodayEarnings() async {
    double earnings = 0.0;
    try {
      // Get today's date (at midnight)
      DateTime now = DateTime.now();
      DateTime startOfDay = DateTime(now.year, now.month, now.day);

      // Convert to a Firestore-compatible timestamp
      Timestamp startOfDayTimestamp = Timestamp.fromDate(startOfDay);

      // Query the Firestore collection
      QuerySnapshot querySnapshot =
          await FirebaseFirestore.instance
              .collection(CollectionName.orders)
              .where(
                CollectionName.status,
                isEqualTo: StaticStrings.completedText,
              ) // Filter for completed status
              .where(
                CollectionName.createdDate,
                isGreaterThanOrEqualTo: startOfDayTimestamp,
              ) // Created today
              .where(
                CollectionName.driverId,
                isEqualTo: getCurrentUid(),
              ) // Match driver ID
              .get();
      for (var document in querySnapshot.docs) {
        final data = document.data() as Map<String, dynamic>;
        NewOrderModel orderModel = NewOrderModel.fromJson(data);
        double finalRate = double.parse(orderModel.finalRate!);
        earnings = double.parse((earnings + finalRate).toStringAsFixed(0));
      }

      return earnings;
    } catch (e) {
      debugPrint("Error canceling Ride: $e");
      return earnings; // Indicate failure
    }
  }

  /*===========================================================
  Get Today's Earnings
  ============================================================*/
  static Future<MyIncomeModel> getTodayEarningsDetail() async {
    MyIncomeModel myIncomeModel = MyIncomeModel();
    double earnings = 0.0;
    double cash = 0.0;
    double card = 0.0;
    double other = 0.0;
    int totalRides = 0;
    double totalDistance = 0.0;
    double serviceFee = 0;
    double yourEarnings = 0;
    double points = 0;
    List<Transactions> transactions = [];

    try {
      // Get today's date (at midnight)
      DateTime now = DateTime.now();
      DateTime startOfDay = DateTime(now.year, now.month, now.day);

      // Convert to a Firestore-compatible timestamp
      Timestamp startOfDayTimestamp = Timestamp.fromDate(startOfDay);

      // Query the Firestore collection
      QuerySnapshot querySnapshot =
          await FirebaseFirestore.instance
              .collection(CollectionName.orders)
              .where(
                CollectionName.status,
                isEqualTo: StaticStrings.completedText,
              ) // Filter for completed status
              .where(
                CollectionName.createdDate,
                isGreaterThanOrEqualTo: startOfDayTimestamp,
              ) // Created today
              .where(CollectionName.driverId, isEqualTo: getCurrentUid())
              .orderBy(CollectionName.createdDate, descending: true)
              .get();
      for (var document in querySnapshot.docs) {
        final data = document.data() as Map<String, dynamic>;
        NewOrderModel orderModel = NewOrderModel.fromJson(data);

        double finalRate = double.parse(orderModel.finalRate!);
        earnings = double.parse((earnings + finalRate).toStringAsFixed(0));

        totalDistance = totalDistance + double.parse(orderModel.distance!);

        if (orderModel.paymentType == StaticStrings.cashText) {
          cash = cash + finalRate;
        } else if (orderModel.paymentType == StaticStrings.cardText) {
          card = card + finalRate;
        } else {
          other = other + finalRate;
        }
        if (Constants.driverSubscriptionModel.id ==
            CollectionName.adminCommission) {
          if (orderModel.adminCommission!.type == 'fix') {
            serviceFee = double.parse(orderModel.adminCommission!.amount!);
            yourEarnings = finalRate - serviceFee;
          } else {
            serviceFee =
                (finalRate *
                    double.parse(orderModel.adminCommission!.amount!)) /
                100;
            yourEarnings = finalRate - serviceFee;
          }
        } else {
          yourEarnings = finalRate;
        }
        if (orderModel.ridePoints != null) {
          points = points + double.parse(orderModel.ridePoints!);
        }

        transactions.add(
          Transactions(
            orderAmount: finalRate,
            serviceFee: serviceFee.toStringAsFixed(0),
            yourEarnings: yourEarnings.toStringAsFixed(0),
            duration: orderModel.totalRideTime,
            totalDistance: double.parse(
              orderModel.distance!,
            ).toStringAsFixed(2),
            timeRequested: DateAndTimeFormate.formatTimestampToTime(
              orderModel.createdDate,
            ),
            dateRequested: DateAndTimeFormate.formatTimestampToFullDate(
              orderModel.createdDate,
            ),
            paymentType: orderModel.paymentType,
            points: orderModel.ridePoints,
            createdDate: DateAndTimeFormate.formatTimestampToTodayTime(
              orderModel.createdDate,
            ),
          ),
        );
      }
      totalRides = querySnapshot.docs.length;
      myIncomeModel = MyIncomeModel(
        totalEarnings: earnings,
        cashEarnings: double.parse(cash.toStringAsFixed(0)),
        cardEarnings: double.parse(card.toStringAsFixed(0)),
        otherEarnings: double.parse(other.toStringAsFixed(0)),
        totalRides: totalRides,
        totalDistance: totalDistance.toStringAsFixed(2),
        totalPoints: points.toStringAsFixed(0),
        transactionHistory: transactions,
      );

      return myIncomeModel;
    } catch (e) {
      debugPrint("Error canceling Ride: $e");
      return myIncomeModel; // Indicate failure
    }
  }

  /*===========================================================
  Get Time Range Earnings
  ============================================================*/
  static Future<MyIncomeModel> getEarningsForTimeRange({
    required DateTime start,
    required DateTime end,
  }) async {
    MyIncomeModel myIncomeModel = MyIncomeModel();
    double earnings = 0.0;
    double cash = 0.0;
    double card = 0.0;
    double other = 0.0;
    int totalRides = 0;
    double totalDistance = 0.0;
    double serviceFee = 0;
    double yourEarnings = 0;
    double points = 0;
    List<Transactions> transactions = [];
    try {
      // Convert to Firestore-compatible timestamps
      Timestamp startTimestamp = Timestamp.fromDate(start);
      Timestamp endTimestamp = Timestamp.fromDate(end);

      // Query the Firestore collection
      QuerySnapshot querySnapshot =
          await FirebaseFirestore.instance
              .collection(CollectionName.orders)
              .where(
                CollectionName.status,
                isEqualTo: StaticStrings.completedText,
              ) // Filter for completed status
              .where(
                CollectionName.createdDate,
                isGreaterThanOrEqualTo: startTimestamp,
              ) // Start date
              .where(
                CollectionName.createdDate,
                isLessThan: endTimestamp,
              ) // End date
              .where(CollectionName.driverId, isEqualTo: getCurrentUid())
              .orderBy(CollectionName.createdDate, descending: true)
              .get();

      for (var document in querySnapshot.docs) {
        final data = document.data() as Map<String, dynamic>;
        NewOrderModel orderModel = NewOrderModel.fromJson(data);

        double finalRate = double.parse(orderModel.finalRate!);
        earnings = double.parse((earnings + finalRate).toStringAsFixed(0));

        totalDistance = totalDistance + double.parse(orderModel.distance!);

        if (orderModel.paymentType == StaticStrings.cashText) {
          cash = cash + finalRate;
        } else if (orderModel.paymentType == StaticStrings.cardText) {
          card = card + finalRate;
        } else {
          other = other + finalRate;
        }
        if (Constants.driverSubscriptionModel.id ==
            CollectionName.adminCommission) {
          if (orderModel.adminCommission!.type == 'fix') {
            serviceFee = double.parse(orderModel.adminCommission!.amount!);
            yourEarnings = finalRate - serviceFee;
          } else {
            serviceFee =
                (finalRate *
                    double.parse(orderModel.adminCommission!.amount!)) /
                100;
            yourEarnings = finalRate - serviceFee;
          }
        } else {
          yourEarnings = finalRate;
        }

        if (orderModel.ridePoints != null) {
          points = points + double.parse(orderModel.ridePoints!);
        }

        transactions.add(
          Transactions(
            orderAmount: finalRate,
            serviceFee: serviceFee.toStringAsFixed(0),
            yourEarnings: yourEarnings.toStringAsFixed(0),
            duration: orderModel.totalRideTime,
            totalDistance: double.parse(
              orderModel.distance!,
            ).toStringAsFixed(2),
            timeRequested: DateAndTimeFormate.formatTimestampToTime(
              orderModel.createdDate,
            ),
            dateRequested: DateAndTimeFormate.formatTimestampToFullDate(
              orderModel.createdDate,
            ),
            paymentType: orderModel.paymentType,
            points: orderModel.ridePoints,
            createdDate: DateAndTimeFormate.formatTimestampToTodayTime(
              orderModel.createdDate,
            ),
          ),
        );
      }
      totalRides = querySnapshot.docs.length;
      myIncomeModel = MyIncomeModel(
        totalEarnings: earnings,
        cashEarnings: double.parse(cash.toStringAsFixed(0)),
        cardEarnings: double.parse(card.toStringAsFixed(0)),
        otherEarnings: double.parse(other.toStringAsFixed(0)),
        totalRides: totalRides,
        totalDistance: totalDistance.toStringAsFixed(2),
        totalPoints: points.toStringAsFixed(0),
        transactionHistory: transactions,
      );

      return myIncomeModel;
    } catch (e) {
      debugPrint("Error fetching earnings: $e");
      return myIncomeModel; // Return earnings even in case of error
    }
  }

  // StreamController<List<OrderModel>>? getNearestOrderRequestController;

  // Stream<List<OrderModel>> getOrders(DriverUserModel driverUserModel,
  //     double? latitude, double? longLatitude) async* {
  //   getNearestOrderRequestController =
  //       StreamController<List<OrderModel>>.broadcast();
  //   List<OrderModel> ordersList = [];
  //   Query<Map<String, dynamic>> query = fireStore
  //       .collection(CollectionName.orders)
  //       .where('serviceId', isEqualTo: driverUserModel.serviceId)
  //       .where('zoneId', whereIn: driverUserModel.zoneIds)
  //       .where('status', isEqualTo: Constant.ridePlaced);
  //   GeoFirePoint center = Geoflutterfire()
  //       .point(latitude: latitude ?? 0.0, longitude: longLatitude ?? 0.0);
  //   Stream<List<DocumentSnapshot>> stream = Geoflutterfire()
  //       .collection(collectionRef: query)
  //       .within(
  //           center: center,
  //           radius: double.parse(Constant.radius),
  //           field: 'position',
  //           strictMode: true);

  //   stream.listen((List<DocumentSnapshot> documentList) {
  //     ordersList.clear();
  //     for (var document in documentList) {
  //       final data = document.data() as Map<String, dynamic>;
  //       OrderModel orderModel = OrderModel.fromJson(data);
  //       if (orderModel.acceptedDriverId != null &&
  //           orderModel.acceptedDriverId!.isNotEmpty) {
  //         if (!orderModel.acceptedDriverId!
  //             .contains(FireStoreUtils.getCurrentUid())) {
  //           ordersList.add(orderModel);
  //         }
  //       } else {
  //         ordersList.add(orderModel);
  //       }
  //     }
  //     getNearestOrderRequestController!.sink.add(ordersList);
  //   });

  //   yield* getNearestOrderRequestController!.stream;
  // }

  // StreamController<List<InterCityOrderModel>>?
  //     getNearestFreightOrderRequestController;

  // Stream<List<InterCityOrderModel>> getFreightOrders(
  //     double? latitude, double? longLatitude) async* {
  //   getNearestFreightOrderRequestController =
  //       StreamController<List<InterCityOrderModel>>.broadcast();
  //   List<InterCityOrderModel> ordersList = [];
  //   Query<Map<String, dynamic>> query = fireStore
  //       .collection(CollectionName.ordersIntercity)
  //       .where('intercityServiceId', isEqualTo: "Kn2VEnPI3ikF58uK8YqY")
  //       .where('status', isEqualTo: Constant.ridePlaced);
  //   GeoFirePoint center = Geoflutterfire()
  //       .point(latitude: latitude ?? 0.0, longitude: longLatitude ?? 0.0);
  //   Stream<List<DocumentSnapshot>> stream = Geoflutterfire()
  //       .collection(collectionRef: query)
  //       .within(
  //           center: center,
  //           radius: double.parse(Constant.radius),
  //           field: 'position',
  //           strictMode: true);

  //   stream.listen((List<DocumentSnapshot> documentList) {
  //     ordersList.clear();
  //     for (var document in documentList) {
  //       final data = document.data() as Map<String, dynamic>;
  //       InterCityOrderModel orderModel = InterCityOrderModel.fromJson(data);
  //       if (orderModel.acceptedDriverId != null &&
  //           orderModel.acceptedDriverId!.isNotEmpty) {
  //         if (!orderModel.acceptedDriverId!
  //             .contains(FireStoreUtils.getCurrentUid())) {
  //           ordersList.add(orderModel);
  //         }
  //       } else {
  //         ordersList.add(orderModel);
  //       }
  //     }
  //     getNearestFreightOrderRequestController!.sink.add(ordersList);
  //   });

  //   yield* getNearestFreightOrderRequestController!.stream;
  // }

  // closeStream() {
  //   if (getNearestOrderRequestController != null) {
  //     getNearestOrderRequestController!.close();
  //   }
  // }

  // closeFreightStream() {
  //   if (getNearestFreightOrderRequestController != null) {
  //     getNearestFreightOrderRequestController!.close();
  //   }
  // }

  // static Future<bool?> setOrder(OrderModel orderModel) async {
  //   bool isAdded = false;
  //   await fireStore
  //       .collection(CollectionName.orders)
  //       .doc(orderModel.id)
  //       .set(orderModel.toJson())
  //       .then((value) {
  //     isAdded = true;
  //   }).catchError((error) {
  //     log("Failed to update user: $error");
  //     isAdded = false;
  //   });
  //   return isAdded;
  // }

  static Future<bool?> bankDetailsIsAvailable() async {
    bool isAdded = false;
    await fireStore
        .collection(CollectionName.bankDetails)
        .doc(FireStoreUtils.getCurrentUid())
        .get()
        .then((value) {
          if (value.exists) {
            isAdded = true;
          } else {
            isAdded = false;
          }
        })
        .catchError((error) {
          log("Failed to update user: $error");
          isAdded = false;
        });
    return isAdded;
  }

  // static Future<OrderModel?> getOrder(String orderId) async {
  //   OrderModel? orderModel;
  //   await fireStore
  //       .collection(CollectionName.orders)
  //       .doc(orderId)
  //       .get()
  //       .then((value) {
  //     if (value.data() != null) {
  //       orderModel = OrderModel.fromJson(value.data()!);
  //     }
  //   });
  //   return orderModel;
  // }

  // static Future<InterCityOrderModel?> getInterCityOrder(String orderId) async {
  //   InterCityOrderModel? orderModel;
  //   await fireStore
  //       .collection(CollectionName.ordersIntercity)
  //       .doc(orderId)
  //       .get()
  //       .then((value) {
  //     if (value.data() != null) {
  //       orderModel = InterCityOrderModel.fromJson(value.data()!);
  //     }
  //   });
  //   return orderModel;
  // }

  // static Future<bool?> acceptRide(
  //     OrderModel orderModel, DriverIdAcceptReject driverIdAcceptReject) async {
  //   bool isAdded = false;
  //   await fireStore
  //       .collection(CollectionName.orders)
  //       .doc(orderModel.id)
  //       .collection("acceptedDriver")
  //       .doc(driverIdAcceptReject.driverId)
  //       .set(driverIdAcceptReject.toJson())
  //       .then((value) {
  //     isAdded = true;
  //   }).catchError((error) {
  //     log("Failed to update user: $error");
  //     isAdded = false;
  //   });
  //   return isAdded;
  // }
  static Future<int> getRiderTotalRides(String id) async {
    int totalRides = 0;
    await fireStore
        .collection(CollectionName.orders)
        .where(CollectionName.userId, isEqualTo: id)
        .where(CollectionName.status, isEqualTo: StaticStrings.completedText)
        .get()
        .then(
          (value) => totalRides = value.docs.length,
        ); // .then((value) => totalRides = value.docs.length);
    return totalRides;
  }

  static Future<List<ReviewCustomerModel>> getRiderRatings(String id) async {
    List<ReviewCustomerModel> reviewCustomerModelList = [];
    try {
      // Fetch data from Firestore
      final querySnapshot =
          await fireStore
              .collection(CollectionName.reviewCustomer)
              .where(CollectionName.customerId, isEqualTo: id)
              .get();

      // Check if there are any documents in the query snapshot
      if (querySnapshot.docs.isNotEmpty) {
        // Populate the ReviewCustomerModel with data from Firestore
        for (var doc in querySnapshot.docs) {
          final data = doc.data();
          final reviewCustomerModel = ReviewCustomerModel.fromJson(data);
          reviewCustomerModelList.add(reviewCustomerModel);
        }
      } else {
        // Handle the case where no documents are found
        debugPrint("No ratings found for customer ID: $id");
      }
    } catch (e) {
      // Handle any errors that occur during the Firestore query
      reviewCustomerModelList = [];
      debugPrint("Error fetching rider ratings: $e");
    }
    return reviewCustomerModelList;
  }

  static Future<int> getDriverTotalRides() async {
    int totalRides = 0;
    await fireStore
        .collection(CollectionName.orders)
        .where(CollectionName.driverId, isEqualTo: getCurrentUid())
        .where(CollectionName.status, isEqualTo: StaticStrings.completedText)
        .get()
        .then((value) => totalRides = value.docs.length);
    return totalRides;
  }

  static Future<List<ReviewCustomerModel>> getDriverRatings() async {
    List<ReviewCustomerModel> reviewCustomerModelList = [];
    try {
      // Fetch data from Firestore
      final querySnapshot =
          await fireStore
              .collection(CollectionName.reviewDriver)
              .where(CollectionName.driverId, isEqualTo: getCurrentUid())
              .get();

      // Check if there are any documents in the query snapshot
      if (querySnapshot.docs.isNotEmpty) {
        // Populate the ReviewCustomerModel with data from Firestore
        for (var doc in querySnapshot.docs) {
          final data = doc.data();
          final reviewCustomerModel = ReviewCustomerModel.fromJson(data);
          reviewCustomerModelList.add(reviewCustomerModel);
        }
      } else {
        // Handle the case where no documents are found
        debugPrint("No ratings found for customer ID: $getCurrentUid()");
      }
    } catch (e) {
      // Handle any errors that occur during the Firestore query
      reviewCustomerModelList = [];
      debugPrint("Error fetching rider ratings: $e");
    }
    return reviewCustomerModelList;
  }

  static Future<bool> setReview(ReviewCustomerModel reviewModel) async {
    bool isAdded = false;
    await fireStore
        .collection(CollectionName.reviewCustomer)
        .doc(reviewModel.id)
        .set(reviewModel.toJson())
        .then((value) async {
          bool isSucceess = await updateCustomerReview(reviewModel.customerId!);
          isAdded = isSucceess;
        })
        .catchError((error) {
          log("Failed to update user: $error");
          isAdded = false;
        });
    return isAdded;
  }

  static Future<bool> updateCustomerReview(String customerId) async {
    bool isSuccess = false;

    try {
      // Fetch the customer document using customerId
      final reviewSnapshot =
          await fireStore
              .collection(CollectionName.reviewCustomer)
              .where(CollectionName.customerId, isEqualTo: customerId)
              .get();
      int reviewCount = 0;
      double reviewSum = 0.0;

      for (var doc in reviewSnapshot.docs) {
        final data = doc.data();
        ReviewCustomerModel reviewData = ReviewCustomerModel.fromJson(data);
        doc.data();
        reviewCount += 1; // Increment the review count
        reviewSum +=
            reviewData.rating ??
            0.0; // Assume 'rating' field holds the review score
      }

      double reviewAverage =
          reviewCount > 0 ? reviewSum / reviewCount : reviewSum;

      // Update the `users` collection
      await fireStore
          .collection(CollectionName.users)
          .doc(customerId)
          .update({
            CollectionName.reviewsCount: reviewCount,
            CollectionName.reviewsSum: double.parse(
              reviewAverage.toStringAsFixed(2),
            ), // Optional: Add average for convenience
          })
          .then((value) {
            isSuccess = true;
          });
    } catch (error) {
      log("Failed to set review or update customer stats: $error");
      isSuccess = false;
    }

    return isSuccess;
  }

  static Future<ReviewCustomerModel> getReview(String orderId) async {
    ReviewCustomerModel reviewModel = ReviewCustomerModel();
    await fireStore
        .collection(CollectionName.reviewCustomer)
        .doc(orderId)
        .get()
        .then((value) {
          if (value.data() != null) {
            reviewModel = ReviewCustomerModel.fromJson(value.data()!);
          }
        });
    return reviewModel;
  }

  // static Future<bool?> setInterCityOrder(InterCityOrderModel orderModel) async {
  //   bool isAdded = false;
  //   await fireStore
  //       .collection(CollectionName.ordersIntercity)
  //       .doc(orderModel.id)
  //       .set(orderModel.toJson())
  //       .then((value) {
  //     isAdded = true;
  //   }).catchError((error) {
  //     log("Failed to update user: $error");
  //     isAdded = false;
  //   });
  //   return isAdded;
  // }

  // static Future<bool?> acceptInterCityRide(InterCityOrderModel orderModel,
  //     DriverIdAcceptReject driverIdAcceptReject) async {
  //   bool isAdded = false;
  //   await fireStore
  //       .collection(CollectionName.ordersIntercity)
  //       .doc(orderModel.id)
  //       .collection("acceptedDriver")
  //       .doc(driverIdAcceptReject.driverId)
  //       .set(driverIdAcceptReject.toJson())
  //       .then((value) {
  //     isAdded = true;
  //   }).catchError((error) {
  //     log("Failed to update user: $error");
  //     isAdded = false;
  //   });
  //   return isAdded;
  // }

  static Future<List<WalletTransactionModel>?> getPaymentHistory() async {
    List<WalletTransactionModel> paymentHistoryModel = [];

    await fireStore
        .collection(CollectionName.walletTransaction)
        .where(CollectionName.userId, isEqualTo: FireStoreUtils.getCurrentUid())
        .where(
          CollectionName.orderType,
          isEqualTo: StaticStrings.transactionText,
        )
        .orderBy(CollectionName.createdDate, descending: true)
        .get()
        .then((value) {
          for (var element in value.docs) {
            WalletTransactionModel paymentModel =
                WalletTransactionModel.fromJson(element.data());
            paymentHistoryModel.add(paymentModel);
          }
        })
        .catchError((error) {
          log(error.toString());
        });
    return paymentHistoryModel;
  }

  static Future<List<WalletTransactionModel>?> getWalletTransaction() async {
    List<WalletTransactionModel> walletTransactionModel = [];

    await fireStore
        .collection(CollectionName.walletTransaction)
        .where(CollectionName.userId, isEqualTo: FireStoreUtils.getCurrentUid())
        .where(CollectionName.orderType, isEqualTo: StaticStrings.topUpText)
        .orderBy(CollectionName.createdDate, descending: true)
        .get()
        .then((value) {
          for (var element in value.docs) {
            WalletTransactionModel taxModel = WalletTransactionModel.fromJson(
              element.data(),
            );
            walletTransactionModel.add(taxModel);
          }
        })
        .catchError((error) {
          log(error.toString());
        });
    return walletTransactionModel;
  }

  static Future<List<TransferAmountModel>?> getTransferAmountRequests() async {
    List<TransferAmountModel> transferAmountModel = [];

    await fireStore
        .collection(CollectionName.transferAmountRequest)
        .where(CollectionName.userId, isEqualTo: FireStoreUtils.getCurrentUid())
        .orderBy(CollectionName.createdDate, descending: true)
        .get()
        .then((value) {
          for (var element in value.docs) {
            TransferAmountModel taxModel = TransferAmountModel.fromJson(
              element.data(),
            );
            transferAmountModel.add(taxModel);
          }
        })
        .catchError((error) {
          log(error.toString());
        });
    return transferAmountModel;
  }

  static Future<List<WithDrawHistoryModel>?> getWithdrawHistory() async {
    List<WithDrawHistoryModel> withdrawHistory = [];

    await fireStore
        .collection(CollectionName.withdrawHistory)
        .where(CollectionName.userId, isEqualTo: FireStoreUtils.getCurrentUid())
        .orderBy(CollectionName.createdDate, descending: true)
        .get()
        .then((value) {
          for (var element in value.docs) {
            WithDrawHistoryModel taxModel = WithDrawHistoryModel.fromJson(
              element.data(),
            );
            withdrawHistory.add(taxModel);
          }
        })
        .catchError((error) {
          log(error.toString());
        });
    return withdrawHistory;
  }

  static Future<bool?> setWalletTransaction(
    WalletTransactionModel walletTransactionModel,
  ) async {
    bool isAdded = false;
    await fireStore
        .collection(CollectionName.walletTransaction)
        .doc(walletTransactionModel.id)
        .set(walletTransactionModel.toJson())
        .then((value) {
          isAdded = true;
        })
        .catchError((error) {
          log("Failed to update user: $error");
          isAdded = false;
        });
    return isAdded;
  }

  static Future<bool?> setTransferAmountRequest(
    TransferAmountModel transferAmountModel,
  ) async {
    bool isAdded = false;
    await fireStore
        .collection(CollectionName.transferAmountRequest)
        .doc(transferAmountModel.id)
        .set(transferAmountModel.toJson())
        .then((value) {
          isAdded = true;
        })
        .catchError((error) {
          log("Failed to update user: $error");
          isAdded = false;
        });
    return isAdded;
  }

  static Future<bool?> setWithDrawHistoryRequest(
    WithDrawHistoryModel withDrawHistoryModel,
  ) async {
    bool isAdded = false;
    await fireStore
        .collection(CollectionName.withdrawalHistory)
        .doc(withDrawHistoryModel.id)
        .set(withDrawHistoryModel.toJson())
        .then((value) {
          isAdded = true;
        })
        .catchError((error) {
          log("Failed to update user: $error");
          isAdded = false;
        });
    return isAdded;
  }

  static Future<bool> updatedDriverWallet({
    required String commissionAmount,
  }) async {
    bool isAdded = false;
    await getDriverProfile(FireStoreUtils.getCurrentUid()).then((value) async {
      if (value != null) {
        MyDriverUserModel userModel = value;
        userModel.walletAmount = (double.parse(userModel.walletAmount!) -
                double.parse(commissionAmount))
            .toStringAsFixed(0);
        await fireStore
            .collection(CollectionName.driverUsers)
            .doc(getCurrentUid())
            .update({CollectionName.walletAmount: userModel.walletAmount});
      } else {
        isAdded = false;
      }
    });
    return isAdded;
  }

  // static Future<List<LanguageModel>?> getLanguage() async {
  //   List<LanguageModel> languageList = [];

  //   await fireStore.collection(CollectionName.languages).get().then((value) {
  //     for (var element in value.docs) {
  //       LanguageModel taxModel = LanguageModel.fromJson(element.data());
  //       languageList.add(taxModel);
  //     }
  //   }).catchError((error) {
  //     log(error.toString());
  //   });
  //   return languageList;
  // }

  // static Future<List<OnBoardingModel>> getOnBoardingList() async {
  //   List<OnBoardingModel> onBoardingModel = [];
  //   await fireStore
  //       .collection(CollectionName.onBoarding)
  //       .where("type", isEqualTo: "driverApp")
  //       .get()
  //       .then((value) {
  //     for (var element in value.docs) {
  //       OnBoardingModel documentModel =
  //           OnBoardingModel.fromJson(element.data());
  //       onBoardingModel.add(documentModel);
  //     }
  //   }).catchError((error) {
  //     log(error.toString());
  //   });
  //   return onBoardingModel;
  // }

  // static Future addInBox(InboxModel inboxModel) async {
  //   return await fireStore
  //       .collection(CollectionName.chat)
  //       .doc(inboxModel.orderId)
  //       .set(inboxModel.toJson())
  //       .then((document) {
  //     return inboxModel;
  //   });
  // }

  // static Future addChat(ConversationModel conversationModel) async {
  //   return await fireStore
  //       .collection(CollectionName.chat)
  //       .doc(conversationModel.orderId)
  //       .collection("thread")
  //       .doc(conversationModel.id)
  //       .set(conversationModel.toJson())
  //       .then((document) {
  //     return conversationModel;
  //   });
  // }

  static Future<BankDetailsModel?> getBankDetails() async {
    BankDetailsModel? bankDetailsModel;
    await fireStore
        .collection(CollectionName.bankDetails)
        .doc(FireStoreUtils.getCurrentUid())
        .get()
        .then((value) {
          if (value.data() != null) {
            bankDetailsModel = BankDetailsModel.fromJson(value.data()!);
          }
        });
    return bankDetailsModel;
  }

  static Future<BankDetailsModel?> getBankDetailsWithId(String id) async {
    BankDetailsModel? bankDetailsModel;
    await fireStore.collection(CollectionName.bankDetails).doc(id).get().then((
      value,
    ) {
      if (value.data() != null) {
        bankDetailsModel = BankDetailsModel.fromJson(value.data()!);
      }
    });
    return bankDetailsModel;
  }

  static Future<bool?> updateBankDetails(
    BankDetailsModel bankDetailsModel,
  ) async {
    bool isAdded = false;
    await fireStore
        .collection(CollectionName.bankDetails)
        .doc(bankDetailsModel.userId)
        .set(bankDetailsModel.toJson())
        .then((value) {
          isAdded = true;
        })
        .catchError((error) {
          log("Failed to update user: $error");
          isAdded = false;
        });
    return isAdded;
  }

  // static Future<bool?> setWithdrawRequest(WithdrawModel withdrawModel) async {
  //   bool isAdded = false;
  //   await fireStore
  //       .collection(CollectionName.withdrawalHistory)
  //       .doc(withdrawModel.id)
  //       .set(withdrawModel.toJson())
  //       .then((value) {
  //     isAdded = true;
  //   }).catchError((error) {
  //     log("Failed to update user: $error");
  //     isAdded = false;
  //   });
  //   return isAdded;
  // }

  // static Future<List<WithdrawModel>> getWithDrawRequest() async {
  //   List<WithdrawModel> withdrawalList = [];
  //   await fireStore
  //       .collection(CollectionName.withdrawalHistory)
  //       .where('userId', isEqualTo: getCurrentUid())
  //       .orderBy('createdDate', descending: true)
  //       .get()
  //       .then((value) {
  //     for (var element in value.docs) {
  //       WithdrawModel documentModel = WithdrawModel.fromJson(element.data());
  //       withdrawalList.add(documentModel);
  //     }
  //   }).catchError((error) {
  //     log(error.toString());
  //   });
  //   return withdrawalList;
  // }

  static Future<bool?> deleteUser() async {
    bool? isDelete;
    try {
      await fireStore
          .collection(CollectionName.driverUsers)
          .doc(FireStoreUtils.getCurrentUid())
          .delete();

      // delete user  from firebase auth
      await auth.currentUser!.delete().then((value) {
        isDelete = true;
      });
    } catch (e, s) {
      log('FireStoreUtils.firebaseCreateNewUser $e $s');
      return false;
    }
    return isDelete;
  }

  // static Future<bool> getIntercityFirstOrderOrNOt(
  //     InterCityOrderModel orderModel) async {
  //   bool isFirst = true;
  //   await fireStore
  //       .collection(CollectionName.ordersIntercity)
  //       .where('userId', isEqualTo: orderModel.userId)
  //       .get()
  //       .then((value) {
  //     if (value.size == 1) {
  //       isFirst = true;
  //     } else {
  //       isFirst = false;
  //     }
  //   });
  //   return isFirst;
  // }

  // static Future updateIntercityReferralAmount(
  //     InterCityOrderModel orderModel) async {
  //   ReferralModel? referralModel;
  //   await fireStore
  //       .collection(CollectionName.referral)
  //       .doc(orderModel.userId)
  //       .get()
  //       .then((value) {
  //     if (value.data() != null) {
  //       referralModel = ReferralModel.fromJson(value.data()!);
  //     } else {
  //       return;
  //     }
  //   });
  //   if (referralModel != null) {
  //     if (referralModel!.referralBy != null &&
  //         referralModel!.referralBy!.isNotEmpty) {
  //       await fireStore
  //           .collection(CollectionName.users)
  //           .doc(referralModel!.referralBy)
  //           .get()
  //           .then((value) async {
  //         DocumentSnapshot<Map<String, dynamic>> userDocument = value;
  //         if (userDocument.data() != null && userDocument.exists) {
  //           try {
  //             UserModel user = UserModel.fromJson(userDocument.data()!);
  //             user.walletAmount = (double.parse(user.walletAmount.toString()) +
  //                     double.parse(Constant.referralAmount.toString()))
  //                 .toString();
  //             updateUser(user);

  //             WalletTransactionModel transactionModel = WalletTransactionModel(
  //                 id: Constant.getUuid(),
  //                 amount: Constant.referralAmount.toString(),
  //                 createdDate: Timestamp.now(),
  //                 paymentType: "Wallet",
  //                 transactionId: orderModel.id,
  //                 userId: orderModel.driverId.toString(),
  //                 orderType: "intercity",
  //                 userType: "customer",
  //                 note: "Referral Amount");

  //             await FireStoreUtils.setWalletTransaction(transactionModel);
  //           } catch (error) {
  //             debugPrint("$error");
  //           }
  //         }
  //       });
  //     } else {
  //       return;
  //     }
  //   }
  // }

  // static Future<bool> getFirestOrderOrNOt(OrderModel orderModel) async {
  //   bool isFirst = true;
  //   await fireStore
  //       .collection(CollectionName.orders)
  //       .where('userId', isEqualTo: orderModel.userId)
  //       .get()
  //       .then((value) {
  //     if (value.size == 1) {
  //       isFirst = true;
  //     } else {
  //       isFirst = false;
  //     }
  //   });
  //   return isFirst;
  // }

  // static Future updateReferralAmount(OrderModel orderModel) async {
  //   ReferralModel? referralModel;
  //   await fireStore
  //       .collection(CollectionName.referral)
  //       .doc(orderModel.userId)
  //       .get()
  //       .then((value) {
  //     if (value.data() != null) {
  //       referralModel = ReferralModel.fromJson(value.data()!);
  //     } else {
  //       return;
  //     }
  //   });
  //   if (referralModel != null) {
  //     if (referralModel!.referralBy != null &&
  //         referralModel!.referralBy!.isNotEmpty) {
  //       await fireStore
  //           .collection(CollectionName.users)
  //           .doc(referralModel!.referralBy)
  //           .get()
  //           .then((value) async {
  //         DocumentSnapshot<Map<String, dynamic>> userDocument = value;
  //         if (userDocument.data() != null && userDocument.exists) {
  //           try {
  //             UserModel user = UserModel.fromJson(userDocument.data()!);
  //             user.walletAmount = (double.parse(user.walletAmount.toString()) +
  //                     double.parse(Constant.referralAmount.toString()))
  //                 .toString();
  //             updateUser(user);

  //             WalletTransactionModel transactionModel = WalletTransactionModel(
  //                 id: Constant.getUuid(),
  //                 amount: Constant.referralAmount.toString(),
  //                 createdDate: Timestamp.now(),
  //                 paymentType: "Wallet",
  //                 transactionId: orderModel.id,
  //                 userId: orderModel.driverId.toString(),
  //                 orderType: "city",
  //                 userType: "customer",
  //                 note: "Referral Amount");

  //             await FireStoreUtils.setWalletTransaction(transactionModel);
  //           } catch (error) {
  //             debugPrint("$error");
  //           }
  //         }
  //       });
  //     } else {
  //       return;
  //     }
  //   }
  // }

  // static Future<List<ZoneModel>?> getZone() async {
  //   List<ZoneModel> airPortList = [];
  //   await fireStore
  //       .collection(CollectionName.zone)
  //       .where('publish', isEqualTo: true)
  //       .get()
  //       .then((value) {
  //     for (var element in value.docs) {
  //       ZoneModel ariPortModel = ZoneModel.fromJson(element.data());
  //       airPortList.add(ariPortModel);
  //     }
  //   }).catchError((error) {
  //     log(error.toString());
  //   });
  //   return airPortList;
  // }
}

double _calculateDistance({required LatLng point1, required LatLng point2}) {
  var p = 0.017453292519943295;
  var c = cos;
  var a =
      0.5 -
      c((point2.latitude - point1.latitude) * p) / 2 +
      c(point1.latitude * p) *
          c(point2.latitude * p) *
          (1 - c((point2.longitude - point1.longitude) * p)) /
          2;
  return 12742000 * asin(sqrt(a));
}

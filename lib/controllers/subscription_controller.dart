import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:driver/constant/collection_name.dart';
import 'package:driver/helper/api_urls.dart';
import 'package:driver/helper/connection_checker.dart';
import 'package:driver/models/admin_commission.dart';
import 'package:driver/models/driver_user_model.dart';
import 'package:driver/models/subscription_plans_model.dart';
import 'package:driver/models/wallet_transaction_model.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/date_and_time_formate.dart';
import 'package:driver/utils/fire_store_utils.dart';
import 'package:driver/utils/static_strings.dart';
import 'package:driver/views/widgets/loader_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';

class SubscriptionController extends GetxController {
  @override
  void onInit() {
    initializeScreenData();
    super.onInit();
  }

  initializeScreenData() {
    Future.delayed(Duration.zero, () async {
      await getDriver();
    });
  }

  /*=======================================================================
  Scafold Key 
  ========================================================================*/

  GlobalKey<ScaffoldState> subscriptionScaffoldKey = GlobalKey<ScaffoldState>();
  // on Side Menu Open
  onSideMenuTap() async {
    if (subscriptionScaffoldKey.currentState!.isDrawerOpen) {
      subscriptionScaffoldKey.currentState!.closeDrawer();
    } else {
      subscriptionScaffoldKey.currentState!.openDrawer();
    }
    debugPrint("Side Menu");
  }

  /*==========================================================================>
    Choose Subscription Plan
  <===========================================================================*/
  int selectedSubscriptionTab = 0;

  setSelectedSubscriptionTab(int value) {
    selectedSubscriptionTab = value;
    update();
  }

  // int selectedSubscriptionIndex = -1;
  AdminCommission adminCommission = AdminCommission();
  SubscriptionPlansModel adminCommisionListModel = SubscriptionPlansModel();
  SubscriptionPlansModel currentSubscribedPlan = SubscriptionPlansModel();
  List<SubscriptionPlansModel> subscrptionPlansList = [];

  setSelectedSubscriptionIndex(SubscriptionPlansModel value) {
    for (var element in subscrptionPlansList) {
      if (element.id == value.id) {
        element.isSelected = !element.isSelected!;
      } else {
        element.isSelected = false;
      }
    }
    update();
  }

  SubscriptionPlansModel? getActiveSubscriptionModel() {
    return subscrptionPlansList.firstWhereOrNull(
      (element) => element.isSelected == true,
    );
  }

  SubscriptionPlansModel? getSelectedSubscriptionModel() {
    return subscrptionPlansList.firstWhereOrNull(
      (element) =>
          element.isSelected == true &&
          element.importance != StaticStrings.activeText,
    );
  }

  SubscriptionPlansModel? getSubscribedPlan() {
    return subscrptionPlansList.firstWhereOrNull(
      (element) => element.id == driverUserModel.driverSubscription?.id,
    );
  }

  bool isAdminCommission() {
    debugPrint(
      "isAdminCommission : ${driverUserModel.driverSubscription?.id == CollectionName.adminCommission}",
    );
    return driverUserModel.driverSubscription?.id ==
        CollectionName.adminCommission;
  }

  checkSelectedSubscriptionPlan() {
    if (!isAdminCommission()) {
      if (subscrptionPlansList.isNotEmpty) {
        for (var element in subscrptionPlansList) {
          if (element.id == driverUserModel.driverSubscription!.id) {
            element.isSelected = true;
          } else {
            element.isSelected = false;
          }
        }
      }
    }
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

  /*=======================================================================
  FireStore Functions
  ========================================================================*/

  // Get Driver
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
      Constants.driverPic = driverUserModel.profilePic ?? '';
      Constants.isDriverDocumentVerified =
          driverUserModel.isDocumnetVerified ?? false;
      Constants.driverFirstName =
          driverUserModel.firstName ?? Constants.anonymous.tr;
      Constants.driverFullName =
          driverUserModel.fullName ?? Constants.anonymous.tr;
      Constants.driverReviewsSum =
          (driverUserModel.reviewsSum ?? 0.0)
              .toString(); // It Must be 0-5 in between
      Constants.driverReviewsCount =
          (driverUserModel.reviewsCount ?? 0).toString();
      Constants.driverSubscriptionModel =
          driverUserModel.driverSubscription ?? DriverSubscriptionModel();
      await getSubscriptionPlans();
      await getAdminCommission();

      debugPrint("Driver User Fetched");
      setLoading(false);
      update(); // Notify listeners to update the UI
    } catch (e) {
      setLoading(false);
      debugPrint("Error fetching Driver orders: $e");
    }
  }

  // Get SubscriptionPlans
  getSubscriptionPlans() async {
    try {
      await FireStoreUtils.getSubscriptionPlans().then((
        subscriptionPlans,
      ) async {
        if (driverUserModel.driverSubscription?.id !=
            CollectionName.adminCommission) {
          if (DateAndTimeFormate.hasSubscriptionTimePassed(
            driverUserModel.driverSubscription!.endSubscriptionDate,
          )) {
            await updateDriverAdminCommission();
          }
        }
        subscrptionPlansList.clear();
        for (var element in subscriptionPlans) {
          if (element.id == CollectionName.adminCommission) {
            adminCommisionListModel = element;
          } else {
            if (element.id == driverUserModel.driverSubscription!.id) {
              element.importance = StaticStrings.activeText;
            }
            subscrptionPlansList.add(element);
          }
          if (element.id == driverUserModel.driverSubscription!.id) {
            currentSubscribedPlan = element;
          }
        }
      });
      // Sort the subscription plans list based on duration
      subscrptionPlansList.sort((a, b) {
        // Define the order of durations
        final order = [
          StaticStrings.translateFromEnglish(Constants.tweelveHrsText),
          StaticStrings.translateFromEnglish(Constants.dayText),
          StaticStrings.translateFromEnglish(Constants.weekText),
          StaticStrings.translateFromEnglish(Constants.monthText),
          StaticStrings.translateFromEnglish(Constants.yearText),
        ];

        // Get the index of each duration in the order list
        int indexA = order.indexOf(a.duration!);
        int indexB = order.indexOf(b.duration!);

        // Compare the indices to sort the list
        return indexA.compareTo(indexB);
      });
    } catch (e) {
      debugPrint("Error fetching Driver orders: $e");
    }
    update();
  }

  // Get AdminCommission
  getAdminCommission() async {
    await FireStoreUtils.getAdminCommission().then((commission) {
      adminCommission = commission;
    });
    update();
  }

  // Update Driver when subscription plan is expired
  Future updateDriverAdminCommission() async {
    await FireStoreUtils.updateDriverSubscription(null).then((value) {
      if (value == true) {
        driverUserModel.driverSubscription = DriverSubscriptionModel(
          id: adminCommisionListModel.id,
        );
        Constants.driverSubscriptionModel =
            driverUserModel.driverSubscription ?? DriverSubscriptionModel();
      }
    });
  }

  /*==========================================================================>
    Make Payment of Subscription
  <===========================================================================*/
  Dio dio = Dio();
  Map<String, dynamic>? paymentIntent;
  Map<String, dynamic>? ephemeralData;

  Future<void> makePayment() async {
    setLoading(true);
    final hasInternet = await checkInternet(() => makePayment());
    if (!hasInternet) {
      setLoading(false);
      return;
    }
    String amount = getSelectedSubscriptionModel()?.amount ?? '';
    String subscriptionName = getSelectedSubscriptionModel()?.title ?? '';
    if (amount != '') {
      if (driverUserModel.stripeAccountId == null) {
        await createCustomer(
          email: driverUserModel.email!,
          name: driverUserModel.fullName!,
        );
      }
      try {
        //STEP 1: Make Payment Intent
        ephemeralData = await createEphemeralKey();
        paymentIntent = await createPaymentIntent(amount, 'usd');
        // getPaymentMethods();
        setLoading(false);
        //STEP 2: Initialize Payment Sheet

        await Stripe.instance
            .initPaymentSheet(
              paymentSheetParameters: SetupPaymentSheetParameters(
                paymentIntentClientSecret: paymentIntent!['client_secret'],
                primaryButtonLabel: Constants.payText.tr,
                customFlow: false,
                appearance: PaymentSheetAppearance(
                  colors: PaymentSheetAppearanceColors(
                    error: AppColors.redPrimary,
                    primary: AppColors.greenPrimary,
                    primaryText:
                        AppColors.isDarkMode()
                            ? AppColors.whitePrimary
                            : AppColors.black,
                    secondaryText:
                        AppColors.isDarkMode()
                            ? AppColors.whitePrimary
                            : AppColors.black,
                    componentText:
                        AppColors.isDarkMode()
                            ? AppColors.whitePrimary
                            : AppColors.black,
                    componentBackground:
                        AppColors.isDarkMode()
                            ? AppColors.darkQuaternary
                            : AppColors.greyTertiary,
                    componentBorder:
                        AppColors.isDarkMode()
                            ? AppColors.darkQuaternary
                            : AppColors.greyTertiary,
                    componentDivider:
                        AppColors.isDarkMode()
                            ? AppColors.darkQuaternary
                            : AppColors.greyTertiary,
                    icon:
                        AppColors.isDarkMode()
                            ? AppColors.greyPrimary
                            : AppColors.darkQuaternary,
                    background:
                        AppColors.isDarkMode()
                            ? AppColors.black
                            : AppColors.whitePrimary,
                    placeholderText:
                        AppColors.isDarkMode()
                            ? AppColors.whitePrimary
                            : AppColors.black,
                  ),
                ),
                style:
                    AppColors.isDarkMode() ? ThemeMode.dark : ThemeMode.light,
                merchantDisplayName: Constants.motocabzLLC,
                customerEphemeralKeySecret: ephemeralData!['secret'],
                customerId: driverUserModel.stripeAccountId!,
              ),
            )
            .then((value) {});

        //STEP 3: Display Payment sheet
        displayPaymentSheet(amount, subscriptionName);
      } catch (err) {
        setLoading(false);
        debugPrint('$err');
      }
    }
  }

  // Create a customer in Stripe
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
          driverUserModel.stripeAccountId = response.data['id'].toString();
          await FireStoreUtils.updateDriverStripeAccountId(
            response.data['id'].toString(),
          );
          FireStoreUtils.getCurrentDriver().then((value) {
            driverUserModel = value;
          });
        }
      }
    } catch (e) {
      debugPrint("Error========>$e");
    }
  }
  //Get a Customer in Stripe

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
          await FireStoreUtils.getCurrentDriver().then((value) {
            driverUserModel = value;
            update();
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

  createEphemeralKey() async {
    try {
      Map<String, dynamic> body = {
        'customer': driverUserModel.stripeAccountId!,
      };
      Map<String, dynamic> headers = {
        'Authorization': 'Bearer ${Constants.stripeModel.secretKey}',
        'Content-Type': 'application/x-www-form-urlencoded',
        'Stripe-Version': '2020-08-27',
      };

      var response = await dio.post(
        'https://api.stripe.com/v1/ephemeral_keys',
        data: body,
        options: Options(headers: headers),
      );

      return response.data;
    } catch (err) {
      debugPrint('Error: $err');
      throw Exception(err.toString());
    }
  }

  createPaymentIntent(String amount, String currency) async {
    double roundedValue = double.parse(amount) * 100;
    String value = roundedValue.toStringAsFixed(0);
    try {
      Map<String, dynamic> body = {
        'amount': value,
        'currency': currency,
        'customer': driverUserModel.stripeAccountId!,
        'description': 'Payment for credit amount',
        // "setup_future_usage": "off_session",
        'payment_method_types[]': ['card'],
        // 'metadata': {
        //   'purpose': 'credit',
        // },
      };
      Map<String, dynamic> headers = {
        'Authorization': 'Bearer ${Constants.stripeModel.secretKey}',
        'Content-Type': 'application/x-www-form-urlencoded',
        // Add more headers as needed
      };
      var response = await dio.post(
        'https://api.stripe.com/v1/payment_intents',
        data: body,
        options: Options(headers: headers),
      );
      return response.data;
    } catch (err) {
      setLoading(false);
      throw Exception(err.toString());
    }
  }

  displayPaymentSheet(String amount, String subscriptionName) async {
    try {
      await Stripe.instance.presentPaymentSheet().then((value) async {
        setLoading(true);
        dynamic transactionResponse = await retrieveTxnId(paymentIntent!['id']);
        String transactionId =
            transactionResponse['data'][0]['balance_transaction'];
        String paymentMethodId =
            transactionResponse['data'][0]['payment_method'];
        String cardLastFourDigit = await fetchCardDetails(paymentMethodId);
        debugPrint(transactionId);
        debugPrint(cardLastFourDigit);
        WalletTransactionModel paymentHistoryModel = WalletTransactionModel(
          amount: amount,
          createdDate: Timestamp.fromDate(DateTime.now()),
          id: Constants.getUuid(),
          paymentType: 'Card',
          transactionId: transactionId,
          userId: FireStoreUtils.getCurrentUid(),
          userType: "driver",
          note: subscriptionName,
          orderType: StaticStrings.transactionText,
          cardNumber: cardLastFourDigit,
        );
        await FireStoreUtils.setWalletTransaction(paymentHistoryModel).then((
          value,
        ) async {
          if (value == true) {
            DriverSubscriptionModel subcribedDriverModel =
                DriverSubscriptionModel(
                  id: getSelectedSubscriptionModel()?.id,
                  subscriptionDate: Timestamp.now(),
                  endSubscriptionDate: calculateEndSubscriptionDate(),
                );
            await FireStoreUtils.updateDriverSubscription(
              subcribedDriverModel,
            ).then((value) {
              if (value == true) {
                driverUserModel.driverSubscription = subcribedDriverModel;
                getSubscriptionPlans();
                update();
              }
            });
            setLoading(false);
            Get.back();
          } else {
            setLoading(false);
          }
        });
        // setLoading(false);
      });
    } catch (e) {
      setLoading(false);
      debugPrint('$e');
    }
  }

  retrieveTxnId(String paymentIntentID) async {
    Dio dio = Dio();
    try {
      Map<String, dynamic> headers = {
        'Authorization': 'Bearer ${Constants.stripeModel.secretKey}',
        'Content-Type': 'application/x-www-form-urlencoded',
        // Add more headers as needed
      };
      var response = await dio.get(
        'https://api.stripe.com/v1/charges?payment_intent=$paymentIntentID',
        options: Options(headers: headers),
      );

      if (response.statusCode == 200) {
        var data = response.data;
        debugPrint("Transaction Id ${data['data'][0]['balance_transaction']}");
        return data;
        // return data['data'][0]['balance_transaction'];
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  fetchCardDetails(String paymentMethodId) async {
    try {
      var response = await dio.get(
        'https://api.stripe.com/v1/payment_methods/$paymentMethodId',
        options: Options(
          headers: {
            'Authorization': 'Bearer ${Constants.stripeModel.secretKey}',
          },
        ),
      );
      final cardDetails = response.data['card'];
      final last4 = cardDetails['last4'];
      return last4;
    } catch (err) {
      debugPrint('Error fetching card details: $err');
      return '';
    }
  }

  // Calculate End Subscription Date
  Timestamp calculateEndSubscriptionDate() {
    String duration = getSelectedSubscriptionModel()?.duration ?? '';
    DateTime now = DateTime.now();

    switch (duration) {
      case StaticStrings.tweelveHrsText:
        return Timestamp.fromDate(now.add(Duration(hours: 12))); // 12 Hrs
      case StaticStrings.dayText:
        return Timestamp.fromDate(now.add(Duration(days: 1))); // Tomorrow
      case StaticStrings.weekText:
        return Timestamp.fromDate(now.add(Duration(days: 6))); // 7 days later
      case StaticStrings.monthText:
        return Timestamp.fromDate(
          now.add(Duration(days: 30)),
        ); // 30 Days / Month
      case StaticStrings.yearText:
        return Timestamp.fromDate(
          DateTime(now.year + 1, now.month, now.day),
        ); // Same day next year
      default:
        throw ArgumentError('Invalid duration: $duration');
    }
  }
}

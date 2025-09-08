import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:dio/dio.dart';
import 'package:driver/helper/api_urls.dart';
import 'package:driver/models/driver_user_model.dart';
import 'package:driver/models/transfer_amount_model.dart';
import 'package:driver/models/wallet_transaction_model.dart';
import 'package:driver/models/withdraw_history_model.dart';
import 'package:driver/themes/app_colors.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/fire_store_utils.dart';
import 'package:driver/utils/static_strings.dart';
import 'package:driver/views/screens/my_wallet_screens/components/thank_you_bottomsheet.dart';
import 'package:driver/views/widgets/extention/int_extension.dart';
import 'package:driver/views/widgets/loader_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class WalletsController extends GetxController {
  bool isTopUpHistorySelected = true;
  GlobalKey<ScaffoldState> myWalletScaffoldKey = GlobalKey<ScaffoldState>();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  TextEditingController driverName = TextEditingController();
  TextEditingController driverEmail = TextEditingController();
  TextEditingController driverPhoneNumber = TextEditingController();
  TextEditingController driverVehicleName = TextEditingController();
  TextEditingController driverVehiclePlateNumber = TextEditingController();
  TextEditingController amountNumber = TextEditingController();

  TextEditingController topUpWalletAmount = TextEditingController();

  bool? isLoading;
  double? textFieldWidth;
  String? userWalletAmount = '';
  // double? topUpWalletAmount = 0.0;
  List<WalletTransactionModel> walletTransactionModel = [];
  List<WalletTransactionModel> paymentHistoryModel = [];
  List<WithDrawHistoryModel> withDrawHistoryModel = [];
  List<TransferAmountModel> transferAmountModel = [];
  MyDriverUserModel? myDriverUserModel = MyDriverUserModel();
  TransferAmountModel? selectedTransferAmountRequest = TransferAmountModel();

  @override
  void onInit() {
    FireStoreUtils.getRideDistanceAndPoints();
    isTopUpHistorySelected = true;
    checkWalletAmount();
    super.onInit();
  }

  onTopUpHistoryValueChange(bool value) {
    isTopUpHistorySelected = value;
    update();
  }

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

  setCountryCode(String value) {
    driverPhoneNumber.clear();
    countryCode = value;
    update();
  }

  // on Side Menu Open
  onSideMenuTap() async {
    if (myWalletScaffoldKey.currentState!.isDrawerOpen) {
      myWalletScaffoldKey.currentState!.closeDrawer();
    } else {
      myWalletScaffoldKey.currentState!.openDrawer();
    }
    debugPrint("Side Menu");
  }

  checkWalletAmount() async {
    Future.delayed(Duration.zero, () {
      // getCustomerWallet(customerId);
      getTraction();
    });
  }

  setTopUpControllerValue() {
    textFieldWidth = 50.w;
    topUpWalletAmount.clear();

    topUpWalletAmount.addListener(() {
      final textLength = topUpWalletAmount.text.length;
      textFieldWidth = 50.w + (textLength * 30.w).clamp(50.w, 300.w);
      if (textFieldWidth! > 225.w) {
        textFieldWidth = 225.w;
      }
      update();
    });
  }

  getTraction() async {
    setLoading(true);
    await FireStoreUtils.getCurrentDriver().then((value) {
      if (value.email != null) {
        myDriverUserModel = value;
      }
    });
    await FireStoreUtils.getWalletTransaction().then((value) {
      if (value != null) {
        walletTransactionModel = value;
      }
    });
    await FireStoreUtils.getTransferAmountRequests().then((value) {
      if (value != null) {
        transferAmountModel = value;
      }
    });
    await FireStoreUtils.getWithdrawHistory().then((value) {
      if (value != null) {
        withDrawHistoryModel = value;
      }
    });
    await FireStoreUtils.getPaymentHistory().then((value) {
      if (value != null) {
        paymentHistoryModel = value;
      }
    });
    update();
    setLoading(false);
  }

  // Get Amount Buttons
  String getAmountButtons(int index) {
    if (index == 9) {
      return ""; //".";
    } else if (index == 10) {
      return "0";
    } else {
      return "${index + 1}";
    }
  }

  String enteredAmount = "";
  String enteredWithDrawAmount = "";

  resetEnteredAmount() {
    enteredAmount = "";
    update();
  }

  bool hasTwoDecimalPlaces() {
    // Regular expression to check if the string has exactly two digits after the decimal point
    RegExp regExp = RegExp(r'^\d+(\.\d{2})?$');
    return regExp.hasMatch(enteredAmount);
  }

  bool hasTwoDecimalPlacesWithdraw() {
    // Regular expression to check if the string has exactly two digits after the decimal point
    RegExp regExp = RegExp(r'^\d+(\.\d{2})?$');
    return regExp.hasMatch(enteredWithDrawAmount);
  }

  // on Keypad Tap
  onKeypadTap(int index) {
    if (enteredAmount == '' && index == 10) {
      return '';
    }
    // Return early if the amount is already at the max length or has two decimals
    else if (enteredAmount.length == 6 ||
        (enteredAmount.contains(".") && enteredAmount.length == 10) ||
        (enteredAmount.contains(".") && hasTwoDecimalPlaces())) {
      if (index != 11) {
        return;
      }
    }
    // Handle keypad input cases
    if (index >= 0 && index <= 8) {
      if (enteredAmount != "0") {
        enteredAmount = "$enteredAmount${index + 1}";
      }
    } else if (index == 9) {
      // Handle decimal point input
      // if (!enteredAmount.contains(".") && enteredAmount.isNotEmpty) {
      //   enteredAmount = "$enteredAmount.";
      // }
    } else if (index == 10) {
      // Handle zero input
      if (enteredAmount != "0") {
        String zero = "0";
        enteredAmount = "$enteredAmount$zero";
      }
    }
    if (index == 11) {
      getValidAmountIsValidStatus();
      if (enterAmountValueIsValid == true) {
        enteredAmount = enteredAmount.substring(0, enteredAmount.length - 1);
      }
    }
    update();
  }

  onWithdrawKeypadTap(int index) {
    if (enteredWithDrawAmount == '' && index == 10) {
      return '';
    }
    // Return early if the amount is already at the max length or has two decimals
    else if (enteredWithDrawAmount.length == 6 ||
        (enteredWithDrawAmount.contains(".") &&
            enteredWithDrawAmount.length == 10) ||
        (enteredWithDrawAmount.contains(".") &&
            hasTwoDecimalPlacesWithdraw())) {
      if (index != 11) {
        return;
      }
    }
    // Handle keypad input cases
    if (index >= 0 && index <= 8) {
      if (enteredWithDrawAmount != "0") {
        enteredWithDrawAmount = "$enteredWithDrawAmount${index + 1}";
      }
    } else if (index == 9) {
      // Handle decimal point input
      // if (!enteredWithDrawAmount.contains(".") &&
      //     enteredWithDrawAmount.isNotEmpty) {
      //   enteredWithDrawAmount = "$enteredWithDrawAmount.";
      // }
    } else if (index == 10) {
      // Handle zero input
      if (enteredWithDrawAmount != "0") {
        String zero = "0";
        enteredWithDrawAmount = "$enteredWithDrawAmount$zero";
      }
    }
    if (index == 11) {
      getWithdrawValidAmountIsValidStatus();
      if (enterAmountValueIsValid == true) {
        enteredWithDrawAmount = enteredWithDrawAmount.substring(
          0,
          enteredWithDrawAmount.length - 1,
        );
      }
    }
    update();
  }

  bool enterAmountValueIsValid = true;

  getValidAmountIsValidStatus({bool? value}) {
    if (value == true) {
      enterAmountValueIsValid = true;
      update();
    } else {
      if ({"", "0", "0.", "0.0", "0.00"}.contains(enteredAmount)) {
        enterAmountValueIsValid = false;
        update();
      } else {
        enterAmountValueIsValid = true;
        update();
      }
    }
  }

  getWithdrawValidAmountIsValidStatus({bool? value}) {
    if (value == true) {
      enterAmountValueIsValid = true;
      update();
    } else {
      if ({"", "0", "0.", "0.0", "0.00"}.contains(enteredWithDrawAmount)) {
        enterAmountValueIsValid = false;
        update();
      } else {
        enterAmountValueIsValid = true;
        update();
      }
    }
  }

  getWithDrawValidAmountIsValidStatus({bool? value}) {
    if (value == true) {
      enterAmountValueIsValid = true;
      update();
    } else {
      if ({"", "0", "0.", "0.0", "0.00"}.contains(enteredWithDrawAmount)) {
        enterAmountValueIsValid = false;
        update();
      } else {
        enterAmountValueIsValid = true;
        update();
      }
    }
  }

  incrementTopUpAmount() {
    double amount = double.tryParse(enteredAmount) ?? 0;
    amount = amount + 1;

    enteredAmount = cleanAmount(amount);
    update();
    // if(topUpWalletAmount.text == '') {
    //   topUpWalletAmount.text = '0';
    // }
    // topUpWalletAmount.text = (double.parse(topUpWalletAmount.text) + 1).toString();
    // update();
  }

  decrementTopUpAmount() {
    if (enteredAmount == "") {
      return;
    }
    if (double.parse(enteredAmount) < 1) {
      enteredAmount = '';
      update();
      return;
    }
    double amount = double.tryParse(enteredAmount)!;
    amount = amount - 1;
    if (amount == 0.0) {
      enteredAmount = "";
    } else {
      enteredAmount = cleanAmount(amount);
    }
    update();
    // if(topUpWalletAmount.text == '') {
    //   topUpWalletAmount.text = '0';
    // }
    // if(double.parse(topUpWalletAmount.text) > 0) {
    //   topUpWalletAmount.text = (double.parse(topUpWalletAmount.text) - 1).toString();
    //   update();
    // }
  }

  incrementWithdrawTopUpAmount() {
    double amount = double.tryParse(enteredWithDrawAmount) ?? 0;
    amount = amount + 1;

    enteredWithDrawAmount = cleanAmount(amount);
    update();
    // if(topUpWalletAmount.text == '') {
    //   topUpWalletAmount.text = '0';
    // }
    // topUpWalletAmount.text = (double.parse(topUpWalletAmount.text) + 1).toString();
    // update();
  }

  decrementWithdrawTopUpAmount() {
    if (enteredWithDrawAmount == "") {
      return;
    }
    if (double.parse(enteredWithDrawAmount) < 1) {
      enteredWithDrawAmount = '';
      update();
      return;
    }
    double amount = double.tryParse(enteredWithDrawAmount)!;
    amount = amount - 1;
    if (amount == 0.0) {
      enteredWithDrawAmount = "";
    } else {
      enteredWithDrawAmount = cleanAmount(amount);
    }
    update();
    // if(topUpWalletAmount.text == '') {
    //   topUpWalletAmount.text = '0';
    // }
    // if(double.parse(topUpWalletAmount.text) > 0) {
    //   topUpWalletAmount.text = (double.parse(topUpWalletAmount.text) - 1).toString();
    //   update();
    // }
  }

  String cleanAmount(double amount) {
    // Check if the number has a whole number part only (e.g., 10.0 or 10.00)
    if (amount == amount.roundToDouble()) {
      return amount.toStringAsFixed(
        0,
      ); // Returns "10" instead of "10.0" or "10.00"
    } else {
      return amount
          .toStringAsFixed(0)
          .replaceAll(
            RegExp(r'0+$'),
            '',
          ); // Handles cases like "10.50" -> "10.5"
    }
  }

  String formatDateTime(DateTime dateTime) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    String dayLabel;
    if (dateTime.isAfter(today.subtract(Duration(days: 1))) &&
        dateTime.isBefore(today)) {
      dayLabel = Constants.yesterdayText.tr;
    } else if (dateTime.isAfter(today)) {
      dayLabel = Constants.todayText.tr;
    } else {
      dayLabel = DateFormat('EEEE').format(dateTime);
    }
    String timeLabel = DateFormat('h:mm a').format(dateTime);
    return '$dayLabel, $timeLabel';
  }

  Dio dio = Dio();
  getCustomerWallet(String customerId) async {
    setLoading(true);
    try {
      Map<String, dynamic> headers = {
        'Authorization': 'Bearer ${Constants.stripeModel.secretKey}',
        'Content-Type': 'application/x-www-form-urlencoded',
      };
      var searchResponse = await dio.get(
        ApiUrl.getCustomerWallet + customerId,
        options: Options(headers: headers),
      );
      if (searchResponse.statusCode == 200) {
        final int balanceInCents = searchResponse.data['balance'] ?? 0;
        userWalletAmount = (balanceInCents / 100).toString();
        update();
      } else {
        return true;
      }
      setLoading(false);
    } catch (e) {
      setLoading(false);
      return true;
    }
  }

  Map<String, dynamic>? paymentIntent;
  Map<String, dynamic>? ephemeralData;
  bool isPaymentIntentLoading = false;
  Future<void> makePayment(String amount) async {
    setLoading(true);
    myDriverUserModel!.stripeAccountId = null;
    if (myDriverUserModel!.stripeAccountId == null) {
      await createCustomer(
        email: myDriverUserModel!.email!,
        name: myDriverUserModel!.fullName!,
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
              style: AppColors.isDarkMode() ? ThemeMode.dark : ThemeMode.light,
              merchantDisplayName: Constants.motocabzLLC,
              customerEphemeralKeySecret: ephemeralData!['secret'],
              customerId: myDriverUserModel!.stripeAccountId!,
            ),
          )
          .then((value) {});

      //STEP 3: Display Payment sheet
      displayPaymentSheet(amount);
    } catch (err) {
      setLoading(false);
      debugPrint('$err');
    }
  }

  displayPaymentSheet(String amount) async {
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
        WalletTransactionModel walletTransactionModel = WalletTransactionModel(
          amount: amount,
          createdDate: Timestamp.fromDate(DateTime.now()),
          id: Constants.getUuid(),
          paymentType: 'Card',
          transactionId: transactionId,
          userId: FireStoreUtils.getCurrentUid(),
          userType: "driver",
          note: "Wallet Topup",
          orderType: StaticStrings.topUpText,
          cardNumber: cardLastFourDigit,
        );
        await FireStoreUtils.setWalletTransaction(walletTransactionModel).then((
          value,
        ) async {
          if (value == true) {
            double totalAmount =
                (double.parse(amount) +
                    double.parse(myDriverUserModel?.walletAmount ?? '0'));
            await FireStoreUtils.updateDriverWalletAmount(
              totalAmount.toString(),
            ).then((value) {
              enteredAmount = "";
              myDriverUserModel?.walletAmount = totalAmount.toString();
              setLoading(false);
              Get.back();
              getTraction();
            });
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

  createPaymentIntent(String amount, String currency) async {
    double roundedValue = double.parse(amount) * 100;
    String value = roundedValue.toStringAsFixed(0);
    try {
      Map<String, dynamic> body = {
        'amount': value,
        'currency': currency,
        'customer': myDriverUserModel!.stripeAccountId!,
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

  getPaymentMethods() async {
    try {
      Map<String, dynamic> headers = {
        'Authorization': 'Bearer ${Constants.stripeModel.secretKey}',
        'Content-Type': 'application/x-www-form-urlencoded',
        // Add more headers as needed
      };
      var response = await dio.get(
        'https://api.stripe.com/v1/payment_methods',
        queryParameters: {
          'customer': myDriverUserModel!.stripeAccountId!,
          'type': 'card',
        },
        options: Options(headers: headers),
      );
      debugPrint(response.data);
      final paymentMethods = response.data['data'];
      for (var paymentMethod in paymentMethods) {
        final id = paymentMethod['id'];
        final cardDetails = paymentMethod['card'];
        final brand = cardDetails['brand'];
        final last4 = cardDetails['last4'];
        final expMonth = cardDetails['exp_month'];
        final expYear = cardDetails['exp_year'];

        debugPrint(
          "ID: $id, Brand: $brand, Last 4: $last4, Expiry: $expMonth/$expYear",
        );
      }
      return response.data;
    } catch (err) {
      throw Exception(err.toString());
    }
  }

  createEphemeralKey() async {
    try {
      Map<String, dynamic> body = {
        'customer': myDriverUserModel!.stripeAccountId!,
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

  addPaymentMethod() async {
    try {
      final cardDetails = CardDetails(
        number: "4242 4242 4242 4242",
        expirationMonth: 11,
        expirationYear: 30,
        cvc: "1234",
      );
      await Stripe.instance.dangerouslyUpdateCardDetails(cardDetails);

      final billingDetails = BillingDetails(
        email: "john@doe.com",
        name: "John Doe",
        address: Address(
          city: "",
          country: "PK",
          line1: "",
          line2: '',
          state: "",
          postalCode: "",
        ),
      );

      /// create payment method
      final paymentMethod = await Stripe.instance.createPaymentMethod(
        params: PaymentMethodParams.card(
          paymentMethodData: PaymentMethodData(billingDetails: billingDetails),
        ),
      );
      debugPrint("$paymentMethod");
      attachPaymentMethodToCustomer(paymentMethod.id);
    } catch (e) {
      debugPrint("$e");
    }
  }

  attachPaymentMethodToCustomer(String paymentMethodId) async {
    try {
      Map<String, dynamic> body = {
        'customer': myDriverUserModel!.stripeAccountId!,
      };
      Map<String, dynamic> headers = {
        'Authorization': 'Bearer ${Constants.stripeModel.secretKey}',
        'Content-Type': 'application/x-www-form-urlencoded',
      };

      var response = await dio.post(
        'https://api.stripe.com/v1/payment_methods/$paymentMethodId/attach',
        data: body,
        options: Options(headers: headers),
      );
      debugPrint("${response.data}");
      debugPrint('Payment method attached successfully.');
    } catch (e) {
      debugPrint('Error attaching payment method: $e');
    }
  }

  Future<void> dioOption({required Map<String, dynamic> headers}) async {
    Dio dio = Dio();
    try {
      dio.options = BaseOptions(
        connectTimeout: const Duration(seconds: 60),
        sendTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
        receiveDataWhenStatusError: true,
        headers: headers,
      );
    } catch (e) {
      debugPrint("Error $e");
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

  //Transfer Amount Request
  transferAmountRequest() async {
    TransferAmountModel transferAmountModel = TransferAmountModel(
      id: Constants.getUuid(),
      amount: amountNumber.text,
      userId: myDriverUserModel!.id,
      createdDate: Timestamp.now(),
      driverEmail: driverEmail.text,
      driverName: driverName.text,
      driverPhoneNumber: countryCode + driverPhoneNumber.text,
      vehicleName: driverVehicleName.text,
      vehiclePlateNumber: driverVehiclePlateNumber.text,
      driverCountryCode: countryCode,
      driverNumber: driverPhoneNumber.text,
      status: StaticStrings.pendingText,
      adminNote: "",
    );
    try {
      setLoading(true);
      await FireStoreUtils.setTransferAmountRequest(transferAmountModel).then((
        value,
      ) async {
        if (value == true) {
          myDriverUserModel!.walletAmount =
              (double.parse(myDriverUserModel!.walletAmount!) -
                      double.parse(
                        amountNumber.text == '' ? '0' : amountNumber.text,
                      ))
                  .toString();
          update();
          await FireStoreUtils.updateDriverWalletAmount(
            myDriverUserModel!.walletAmount ?? '0',
          ).then((value) async {
            if (value == true) {}
          });
          await getTraction();
          setLoading(false);
          clearController();
          formKey.currentState!.reset();
          thankYouBottomSheet(
            Constants.thankYou,
            Constants.thankYouDescription,
          );
        }
      });
    } catch (e) {
      debugPrint("Error $e");
    }
  }

  //Withdraw History Request
  withDrawHistoryRequest() async {
    WithDrawHistoryModel withDrawHistoryModelData = WithDrawHistoryModel(
      id: Constants.getUuid(),
      amount: enteredWithDrawAmount,
      userId: myDriverUserModel!.id,
      createdDate: Timestamp.now(),
      paymentStatus: StaticStrings.pendingText,
    );
    try {
      setLoading(true);
      await FireStoreUtils.setWithDrawHistoryRequest(
        withDrawHistoryModelData,
      ).then((value) async {
        if (value == true) {
          myDriverUserModel!.walletAmount =
              (double.parse(myDriverUserModel!.walletAmount!) -
                      double.parse(
                        enteredWithDrawAmount == ''
                            ? '0'
                            : enteredWithDrawAmount,
                      ))
                  .toString();
          update();
          await FireStoreUtils.updateDriverWalletAmount(
            myDriverUserModel!.walletAmount ?? '0',
          ).then((value) async {
            if (value == true) {}
          });
          await FireStoreUtils.getWithdrawHistory().then((value) {
            if (value != null) {
              withDrawHistoryModel = value;
            }
          });
          setLoading(false);
          enteredWithDrawAmount = '';
          update();
          thankYouBottomSheet(
            Constants.requestSent,
            Constants.requestSentDescription,
          );
        }
      });
    } catch (e) {
      debugPrint("Error $e");
    }
  }

  clearController() {
    driverEmail.clear();
    driverName.clear();
    driverPhoneNumber.clear();
    driverVehicleName.clear();
    driverVehiclePlateNumber.clear();
    amountNumber.clear();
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
          myDriverUserModel!.stripeAccountId = response.data['id'].toString();
          await FireStoreUtils.updateDriverStripeAccountId(
            response.data['id'].toString(),
          );
          FireStoreUtils.getCurrentDriver().then((value) {
            myDriverUserModel = value;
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
          await FireStoreUtils.getCurrentDriver().then((value) {
            myDriverUserModel = value;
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

  /*==========================================================================>
    Validations
  <===========================================================================*/

  // Driver Name text field validation
  String? amountValidation(String? value) {
    if (value == null || value.trim().isEmpty) {
      return Constants.pleaseEnterAmount.tr;
    }
    final validNumberRegex = RegExp(r'^\d*\.?\d*$');
    if (!validNumberRegex.hasMatch(value)) {
      return Constants.pleaseEnterValidAmount.tr;
    }
    if (double.parse(value) > double.parse(myDriverUserModel!.walletAmount!)) {
      return Constants.pleaseEnterValidAmount.tr;
    }
    return null;
  }
}

import 'package:driver/models/custom_models/payment_method_model.dart';
import 'package:driver/utils/constants.dart';
import 'package:driver/utils/images.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyWalletController extends GetxController {
  String enteredAmount = "";

  addAmount() {
    if (enteredAmount == "") {
      enteredAmount = "0";
    }
    double amount = double.tryParse(enteredAmount)!;
    amount = amount + 1;

    enteredAmount = cleanAmount(amount);
    update();
  }

  String cleanAmount(double amount) {
    // Check if the number has a whole number part only (e.g., 10.0 or 10.00)
    if (amount == amount.roundToDouble()) {
      return amount
          .toStringAsFixed(0); // Returns "10" instead of "10.0" or "10.00"
    } else {
      return amount.toStringAsFixed(0).replaceAll(
          RegExp(r'0+$'), ''); // Handles cases like "10.50" -> "10.5"
    }
  }

  substractAmount() {
    if (enteredAmount == "") {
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
  }

  // Get Amount Buttons
  String getAmountButtons(int index) {
    if (index == 9) {
      return ".";
    } else if (index == 10) {
      return "0";
    } else {
      return "${index + 1}";
    }
  }

  // on Keypad Tap
  onKeypadTap(int index) {
    // Return early if the amount is already at the max length or has two decimals
    if (enteredAmount.length == 9 ||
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

  bool hasTwoDecimalPlaces() {
    // Regular expression to check if the string has exactly two digits after the decimal point
    RegExp regExp = RegExp(r'^\d+(\.\d{2})?$');
    return regExp.hasMatch(enteredAmount);
  }

  /*==========================================================================>
   Payment Method
   <===========================================================================*/
  List<PaymentMethodModel> paymentMethodList = [
    PaymentMethodModel(iconName: Images.iconCard, title: Constants.cardText),
    // PaymentMethodModel(iconName: Images.iconApple, title: Constants.applePay),
    // PaymentMethodModel(iconName: Images.iconGoogle, title: Constants.googlePay),
  ];

  String? bankName;
  TextEditingController accountNumberController = TextEditingController();
  TextEditingController accountHolderNameController = TextEditingController();
}

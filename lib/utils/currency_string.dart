import 'package:driver/utils/constants.dart';
import 'package:intl/intl.dart';

String currencyString(String rate) {
  return rate == "" || rate == "-" || rate == "null"
      ? ""
      : (Constants.currencyModel.symbolAtRight == true
          ? "${double.parse(rate).toInt()}${Constants.currencyModel.symbol}"
          : "${Constants.currencyModel.symbol}${double.parse(rate).toInt()}");
}

String currencyStringInAmount(String rate) {
  return rate == "" || rate == "-" || rate == "null"
      ? ""
      : (Constants.currencyModel.symbolAtRight == true
          ? "$rate${Constants.currencyModel.symbol}"
          : "${Constants.currencyModel.symbol}$rate");
}

String currencyStringInInteger(String rate) {
  return rate == "" || rate == "-" || rate == "null"
      ? ""
      : (Constants.currencyModel.symbolAtRight == true
          ? "${double.parse(rate).toInt()}${Constants.currencyModel.symbol}"
          : "${Constants.currencyModel.symbol}${double.parse(rate).toInt()}");
}

String formatAmountandAddSymbols(String rate) {
  try {
    if (rate == "" || rate == "-" || rate == "null") {
      return "";
    } else {
      int value = int.parse(rate); // Convert string to integer
      final formatter = NumberFormat("#,###"); // Define format
      String amount = formatter.format(value); // Format number
      if (Constants.currencyModel.symbolAtRight == true) {
        return "$amount${Constants.currencyModel.symbol}";
      } else {
        return "${Constants.currencyModel.symbol}$amount";
      }
    }
  } catch (e) {
    return rate; // Return original string if parsing fails
  }
}

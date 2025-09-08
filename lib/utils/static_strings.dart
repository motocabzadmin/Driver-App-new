import 'package:driver/services/localization_service.dart';

class StaticStrings {
  static const String inProgress = 'In-Progress';
  static const String pendingText = 'Pending';
  static const String completedText = 'Completed';
  static const String cancelledText = 'Cancelled';
  static const String rejected = 'Rejected';
  static const String approved = 'Approved';
  static const String activeText = 'Active';
  static const String driverText = 'Driver';
  static const String cashText = 'Cash';
  static const String cardText = 'Card';
  static const String transactionText = 'Transaction';
  static const String topUpText = 'Top-Up';
  static const String googleText = 'google';
  static const String applePay = 'Apple Pay';
  static const String googlePay = 'Google Pay';
  static const String phoneText = 'phone';
  static const String instantText = 'Instant';
  static const String flexText = 'Flex';
  static const String automaticText = 'Automatic';
  static const String tweelveHrsText = "12-hrs";
  static const String dayText = "Day";
  static const String weekText = "Week";
  static const String monthText = "Month";
  static const String yearText = "Year";

  static String translateFromEnglish(String key) {
  return LocalizationService().keys['en']?[key] ?? key;
}

}
import 'package:flutter/services.dart';

class DateInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    // If the new value is empty, return it
    if (newValue.text.isEmpty) {
      return newValue;
    }

    // Remove any existing slashes
    String newText = newValue.text.replaceAll('/', '');

    // Check if the input is valid
    if (newText.length > 4) {
      return oldValue; // Limit to 4 digits
    }

    // Get the current month and year
    DateTime now = DateTime.now();
    int currentYear =
        (now.year % 100) - 1; // Get last two digits of the current year
    int currentMonth = now.month; // Get current month

    // Format the input as MM/YY
    StringBuffer formattedText = StringBuffer();
    if (newText.length >= 2) {
      String month = newText.substring(0, 2);
      if (int.tryParse(month) != null &&
          (int.parse(month) < 1 || int.parse(month) > 12)) {
        return oldValue; // Invalid month
      }
      formattedText.write(month);
      formattedText.write('/');
      if (newText.length > 2) {
        String year = newText.substring(2, newText.length);
        if (year.length == 2) {
          int enteredYear = int.parse(year);
          if (enteredYear < currentYear ||
              (enteredYear == currentYear && int.parse(month) < currentMonth)) {
            return oldValue; // Invalid year or month
          }
        }
        formattedText.write(year);
      }
    } else {
      formattedText.write(newText);
    }

    // Handle backspace to remove the slash
    if (oldValue.text.length > newValue.text.length) {
      // If the old value is longer, it means we are deleting
      if (oldValue.text.endsWith('/')) {
        // If the old value ends with a slash, we need to remove it
        return TextEditingValue(
          text: formattedText.toString().replaceFirst('/', ''),
          selection: TextSelection.collapsed(offset: formattedText.length - 1),
        );
      }
    }

    // Create the new value
    String newFormattedText = formattedText.toString();
    return TextEditingValue(
      text: newFormattedText,
      selection: TextSelection.collapsed(offset: newFormattedText.length),
    );
  }
}

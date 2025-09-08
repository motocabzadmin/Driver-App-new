import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:driver/utils/constants.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class DateAndTimeFormate {
  static String formatTimestampToDDMMMTime(Timestamp? timestamp) {
    if (timestamp == null) {
      return "";
    }

    // Convert Timestamp to DateTime
    DateTime dateTime = timestamp.toDate();

    // Define the format
    final DateFormat formatter = DateFormat('dd MMM hh:mm a');

    // Format the provided DateTime and return the formatted string
    return formatter.format(dateTime);
  }

  static String formatTimeFromTimestampHHMMA(Timestamp? timestamp) {
    if (timestamp == null) {
      return "-";
    }
    // Convert Timestamp to DateTime
    DateTime dateTime = timestamp.toDate();

    // Define the format
    final DateFormat formatter = DateFormat('hh:mm a');

    // Format the DateTime to "hh:mm AM/PM" and return the formatted string
    return formatter.format(dateTime);
  }

  static String formatDateToDayMonthYear(Timestamp? timestamp) {
    if (timestamp == null) {
      return "-";
    }
    // Convert Timestamp to DateTime
    DateTime dateTime = timestamp.toDate();

    // Define the format
    final DateFormat formatter = DateFormat('EEEE, MMMM dd, yyyy');

    // Format the DateTime and return the formatted string
    return formatter.format(dateTime);
  }

  static String? formatTimestampToTodayTime(Timestamp? timestamp) {
    if (timestamp == null) return null;

    DateTime dateTime = timestamp.toDate();
    DateTime now = DateTime.now();

    // Check if the timestamp is from today
    if (now.year == dateTime.year &&
        now.month == dateTime.month &&
        now.day == dateTime.day) {
      // Format as "Today, 11:38 AM"
      return "${Constants.todayText.tr}, ${DateFormat.jm().format(dateTime)}";
    } else {
      // For other dates, return in a different format if needed
      return DateFormat('MMM d, yyyy, h:mm a').format(dateTime);
    }
  }

  static String? formatTimestampMMMDDYYY(Timestamp? timestamp,
      {bool isTime = false}) {
    if (timestamp == null) return null;

    DateTime dateTime = timestamp.toDate();
    DateTime now = DateTime.now();
    String formattedDate;

    // Check if the timestamp is from today
    if (dateTime.year == now.year &&
        dateTime.month == now.month &&
        dateTime.day == now.day) {
      formattedDate = Constants.todayText.tr;
    }
    // Check if the timestamp is from tomorrow
    else if (dateTime.year == now.year &&
        dateTime.month == now.month &&
        dateTime.day == now.day + 1) {
      formattedDate = Constants.tomorrowText.tr;
    }
    // For other dates, return in the format "March 15, 2025"
    else {
      formattedDate = DateFormat('MMMM d, yyyy').format(dateTime);
    }

    // Always append time
    formattedDate += " ${DateFormat.jm().format(dateTime)}";

    return formattedDate;
  }

  static String? formatTimestampToDaysRemaining(Timestamp? timestamp) {
    if (timestamp == null) return null;

    DateTime dateTime = timestamp.toDate();
    DateTime now = DateTime.now();

    Duration difference = dateTime.difference(now);

    // If timestamp is in the future and less than 24 hours
    if (difference.inSeconds > 0 && difference.inHours < 24) {
      int hours = difference.inHours;
      int minutes = difference.inMinutes.remainder(60);

      // Format HH:MM
      String formattedTime =
          "${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}";
      return "$formattedTime ${hours > 1 ? Constants.hrsText.tr : Constants.hrText.tr} ${Constants.remainingText.tr}";
    }

    // Ensure date comparison only considers date (ignoring time differences)
    DateTime dateOnly = DateTime(dateTime.year, dateTime.month, dateTime.day);
    DateTime nowOnly = DateTime(now.year, now.month, now.day);

    // Calculate the difference in days
    int differenceInDays = dateOnly.difference(nowOnly).inDays;

    // // Calculate the difference in days
    // int differenceInDays = dateTime.difference(now).inDays;

    // Determine the days remaining/passed message
    String daysMessage;
    if (differenceInDays == 0) {
      int dayDiff = dateTime.day - now.day;
      daysMessage =
          "$dayDiff ${Constants.dayText.tr} ${Constants.remainingText.tr}"; // Today
    } else if (differenceInDays > 0) {
      differenceInDays = differenceInDays;
      daysMessage =
          "$differenceInDays ${differenceInDays == 1 ? Constants.dayText.tr : Constants.daysText.tr} ${Constants.remainingText.tr}";
    } else {
      daysMessage =
          "${differenceInDays.abs()} ${differenceInDays.abs() == 1 ? Constants.dayText.tr : Constants.daysText.tr} ${Constants.agoText.tr}";
    }

    // Return the formatted date with the days message
    return daysMessage;
  }

  static String? formatTimestampToFullDate(Timestamp? timestamp) {
    if (timestamp == null) return null;
    DateTime dateTime = timestamp.toDate();
    return DateFormat('EEEE, MMMM d, yyyy').format(dateTime);
  }

  static String? formatTimestampToTime(Timestamp? timestamp) {
    if (timestamp == null) return null;
    DateTime dateTime = timestamp.toDate();
    return DateFormat('hh:mm a').format(dateTime);
  }

  static String timeAgo(Timestamp? timestamp) {
    if (timestamp == null) {
      return "-";
    }
    // Get current time
    final currentTime = DateTime.now();

    // Convert the timestamp to a DateTime object
    final time = timestamp.toDate();

    // Calculate the difference in time
    final difference = currentTime.difference(time);

    if (difference.inDays > 365) {
      return '${(difference.inDays / 365).floor()} ${(difference.inDays / 365).floor() > 1 ? Constants.yearsText.tr : Constants.yearText.tr} ${Constants.agoText.tr}';
    } else if (difference.inDays > 30) {
      return '${(difference.inDays / 30).floor()} ${(difference.inDays / 30).floor() > 1 ? Constants.monthsText.tr : Constants.monthText.tr} ${Constants.agoText.tr}';
    } else if (difference.inDays > 0) {
      return '${difference.inDays} ${difference.inDays > 1 ? Constants.daysText.tr : Constants.dayText.tr} ${Constants.agoText.tr}';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} ${difference.inHours > 1 ? Constants.hoursText.tr : Constants.hourText.tr} ${Constants.agoText.tr}';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} ${difference.inMinutes > 1 ? Constants.minutesText.tr : Constants.minuteText.tr} ${Constants.agoText.tr}';
    } else {
      return '${difference.inSeconds} ${difference.inSeconds > 1 ? Constants.secondsText.tr : Constants.secondText.tr} ${Constants.agoText.tr}';
    }
  }

  // Get time diffeerence in between 0-1
  static double getTimeDifference(Timestamp startDate, Timestamp endDate) {
    // Convert Timestamp to DateTime
    DateTime start = startDate.toDate();
    DateTime end = endDate.toDate();

    // Get the current time
    DateTime now = DateTime.now();

    // Calculate the total duration between start and end dates
    Duration totalDuration = end.difference(start);

    // Calculate the elapsed duration from the start date to the current time
    Duration elapsedDuration = now.difference(start);

    // Calculate the ratio of elapsed duration to total duration
    double ratio = elapsedDuration.inSeconds / totalDuration.inSeconds;

    // Ensure the ratio is between 0 and 1
    return 1 - ratio.clamp(0.0, 1.0);
  }

  static bool hasSubscriptionTimePassed(Timestamp? timestamp) {
    if (timestamp == null) return false;

    DateTime dateTime =
        timestamp.toDate(); // Convert Firebase Timestamp to DateTime
    DateTime now = DateTime.now(); // Get current date and time

    return dateTime.isBefore(now); // Check if timestamp is in the past
  }
}

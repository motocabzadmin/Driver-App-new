import 'package:driver/utils/constants.dart';
import 'package:get/get.dart';

class Validation {
  // Name text field validation
  static firstNameValidation(String? value) {
    if (value!.trim().isEmpty) {
      return Constants.pleaseEnterFirstName.tr;
    }
  }

  static lastNameValidation(String? value) {
    if (value!.trim().isEmpty) {
      return Constants.pleaseEnterLastName.tr;
    }
  }

  static registrationPlateValidation(String? value) {
    if (value!.trim().isEmpty) {
      return Constants.enterRegistrationNumber.tr;
    }
  }

  static tinNumberValidation(String? value) {
    if (value!.trim().isEmpty) {
      return Constants.enterTinNumber.tr;
    }
  }

  static bankNameValidation(String? value) {
    if (value!.trim().isEmpty) {
      return Constants.enterBankName.tr;
    }
  }

  static branchNameValidation(String? value) {
    if (value!.trim().isEmpty) {
      return Constants.enterBranchName.tr;
    }
  }

  static holderNameValidation(String? value) {
    if (value!.trim().isEmpty) {
      return Constants.enterAccountHolderName.tr;
    }
  }

  static accountNumberValidation(String? value) {
    if (value!.trim().isEmpty) {
      return Constants.enterAccountNumber.tr;
    }
  }

  static descriptionValidation(String? value) {
    if (value!.trim().isEmpty) {
      return Constants.pleaseEnterDdescription.tr;
    }
  }

  static cancelReasonDropDownValidation(String? value) {
    if (value!.trim().isEmpty ||
        value == '' ||
        value == Constants.selectReason) {
      return Constants.pleaseSelectReason.tr;
    }
  }

  static validateAndRestrictInputAmount(String value, int systemGenratedFare) {
    // Remove any non-numeric characters
    String sanitizedValue = value.replaceAll(RegExp(r'[^0-9]'), '');

    // Ensure the value is not empty and convert to integer
    int enteredAmount = int.tryParse(sanitizedValue) ?? 0;
    if (value.isEmpty) {
      return Constants.pleaseEnterAmount.tr;
    } else if (value == "010" || value == "000") {
      return Constants.pleaseEnterValidAmount.tr;
    } else if (enteredAmount < systemGenratedFare) {
      return "${Constants.amountCannotLessThen.tr} $systemGenratedFare";
    }
  }

  // static addressValidation(String? value) {
  //   if (value!.trim().isEmpty) {
  //     return LocaleKeys.enterAddress.tr();
  //   }
  // }

  // Email text field validation
  static emailValidation(String? value) {
    if (value!.trim().isEmpty) {
      return Constants.pleaseEnterEmail.tr;
    } else if (!RegExp(r"^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,64}")
        // r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
        .hasMatch(value.trim())) {
      return Constants.pleaseEnterValidEmail.tr;
    }
    return null;
  }

  // Phone text field validation
  static String? phoneValidation(String? value, String countryCode) {
    int phoneCount =
        // If Pakistan(PK) and Kenya(KE) then phone number countain 10 digit
        countryCode == "+92" || countryCode == "+254" || countryCode == "+1"
            ? 10
            // If Ethiopia(ET), Ghana(GH), South Africa(ZA), and Uganda(UG) then phone number countain 9 digit
            : countryCode == "+251" ||
                    countryCode == "+233" ||
                    countryCode == "+27" ||
                    countryCode == "+256"
                ? 9
                // If Nigeria(NG) phone number countain 11 digit
                : countryCode == "+234"
                    ? 11
                    // Else is 0, it may change whilee moree countries added
                    : 0;
    if (value!.trim().isEmpty) {
      return Constants.phonneNumberIsRequired.tr;
    } else if (value.trim().length < phoneCount) {
      return Constants.enterValidMobileNumber.tr;
    } else {
      return null;
    }
  }

  // Password text field validation
  // static passwordValidation(String? value) {
  //   String pattern = r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[!@#$%&+]).{8,}$';
  //   RegExp regExp = RegExp(pattern);
  //   if (value!.trim().isEmpty) {
  //     return LocaleKeys.enterYourPassword.tr();
  //   } else if (!regExp.hasMatch(value.trim())) {
  //     return LocaleKeys.passwordValidationText.tr();
  //   }
  //   // else if (value.length < 8) {
  //   //   return "Password At least 8 Characters";
  //   // }
  // }

  // static reEnterPasswordValidation(String? value, String confirmationValue) {
  //   if (value!.trim().isEmpty) {
  //     return LocaleKeys.enterYourPassword.tr();
  //   } else if (value.trim() != confirmationValue.trim()) {
  //     return LocaleKeys.passwordIsNotMatched.tr();
  //   }
  // }

  // Verification Code text field validation
  static verificationCodeValidation(String? value) {
    if (value!.trim().length < 6) {
      return Constants.enterValidOTP.tr;
    } else if (value.trim().length > 6) {
      return Constants.enterValidOTP.tr;
    }
  }

  // Driver Name text field validation
  static driverNameValidation(String? value) {
    if (value!.trim().isEmpty) {
      return Constants.pleaseEnterDriverName.tr;
    }
  }

  // Driver Name text field validation
  static subjectValidation(String? value) {
    if (value!.trim().isEmpty) {
      return Constants.pleaseEnterSubject.tr;
    }
  }

  // Driver Name text field validation
  static referralValidation(String? value) {
    if (value!.isNotEmpty && value.length < 6) {
      return Constants.enterValidReferralCode.tr;
    }
  }

  // Driver Email text field validation
  static driverEmailValidation(String? value) {
    if (value!.trim().isEmpty) {
      return Constants.pleaseEnterEmail.tr;
    } else if (!RegExp(r"^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,64}")
        // r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
        .hasMatch(value.trim())) {
      return Constants.pleaseEnterValidEmail.tr;
    }
    return null;
  }

  // Driver Phone Number text field validation
  static String? driverPhoneNumberValidation(
      String? value, String countryCode) {
    int phoneCount =
        // If Pakistan(PK) and Kenya(KE) then phone number countain 10 digit
        countryCode == "+92" || countryCode == "+254"
            ? 10
            // If Ethiopia(ET), Ghana(GH), South Africa(ZA), and Uganda(UG) then phone number countain 9 digit
            : countryCode == "+251" ||
                    countryCode == "+233" ||
                    countryCode == "+27" ||
                    countryCode == "+256"
                ? 9
                // If Nigeria(NG) phone number countain 11 digit
                : countryCode == "+234"
                    ? 11
                    // Else is 0, it may change whilee moree countries added
                    : 0;
    if (value!.trim().isEmpty) {
      return Constants.phonneNumberIsRequired.tr;
    } else if (value.trim().length < phoneCount) {
      return Constants.enterValidMobileNumber.tr;
    } else {
      return null;
    }
  }

  // Vehicle Name text field validation
  static vehicleNameValidation(String? value) {
    if (value!.trim().isEmpty) {
      return Constants.pleaseEnterVehicleName.tr;
    }
  }

  // Vehicle Plate Number text field validation
  static vehiclePlateNumberValidation(String? value) {
    if (value!.trim().isEmpty) {
      return Constants.pleaseEnterVehiclePlateNumber.tr;
    }
  }

  // Add Card Validation
  static cardNumberValidation(String? value) {
    if (value!.trim().isEmpty) {
      return Constants.pleaseEnter16DigitCardNumer.tr;
    } else if (value.trim().length < 16) {
      return Constants.pleaseEnter16DigitCardNumer.tr;
    }
  }

  static expiryDateValidation(String? value) {
    if (value!.trim().isEmpty) {
      return Constants.pleaseEnterExpiryDate.tr;
    }
  }

  static cvvValidation(String? value) {
    if (value!.trim().isEmpty) {
      return Constants.pleaseEnterCVV.tr;
    } else if (value.trim().length < 3) {
      return Constants.cVVMustBe3Digit.tr;
    }
  }

  static cardNameValidation(String? value) {
    if (value!.trim().isEmpty) {
      return Constants.pleaseEnterNameOnCard.tr;
    }
  }
}

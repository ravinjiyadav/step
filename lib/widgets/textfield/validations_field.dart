// ignore_for_file: avoid_print
import 'package:get/get_utils/get_utils.dart';

// String? validaterequired(value) {
//   if (value.isEmpty) {
//     return 'Required.'.tr;
//   }
//   return restrictSpecialChar(value);
// }

//  ------------------- signup ------------------------

String? validateName(value) {
  if (value.isEmpty) {
    return 'Name is required.'.tr;
  }
  if (value.length < 2) {
    return 'Name required at least 2 characters.';
  }
  return restrictSpecialChar(value);
}

String? validateEmail(value) {
  if (value.isEmpty) {
    return 'Email is required.'.tr;
  }
  Pattern pattern =
      r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';

  RegExp regex = RegExp(pattern as String);

  if (!regex.hasMatch(value)) {
    return 'Invalid email'.tr;
  }

  String domainName = value.toString().substring(value.lastIndexOf(".") + 1);

  if (domainName.length < 2) {
    return 'Invalid email'.tr;
  }
  String middleName1 = value.toString().substring(
    value.lastIndexOf("@") + 1,
  ); // gmail.com

  String middleName = middleName1.split('.').first;

  if (middleName.length < 2) {
    return 'Invalid email'.tr;
  }
  return restrictSpecialChar(value);
}

// String? validateSubjectrequired(value) {
//   if (value.isEmpty) {
//     return 'Subject is required.'.tr;
//   }
//   return restrictSpecialChar(value);
// }

// String? validateDeviceNameRequired(value) {
//   if (value.isEmpty) {
//     return 'Device name is required.'.tr;
//   }
//   return restrictSpecialChar(value);
// }

// String? validateMessagerequired(value) {
//   if (value.isEmpty) {
//     return 'Message is required.'.tr;
//   }
//   return restrictSpecialChar(value);
// }

String? validateTitlerequired(value) {
  if (value.isEmpty) {
    return 'Title is required.'.tr;
  }
  return restrictSpecialChar(value);
}

String? validateNamerequired(value) {
  if (value.isEmpty) {
    return 'Name is required.'.tr;
  }
  return restrictSpecialChar(value);
}

String? validateQueryrequired(value) {
  if (value.isEmpty) {
    return 'Description is required.'.tr;
  }
  return null;
  //  return restrictSpecialChar(value);
}

String? validaterequiredPass(value) {
  if (value.isEmpty) {
    return 'Password is required.'.tr;
  }

  return restrictSpecialChar(value);
}

String? validatePassword(value) {
  if (value.isEmpty) {
    return "Password is required.".tr;
  }
  if (value.length < 8) {
    return "Should be 8 characters long.".tr;
  }
  if (!value.contains(RegExp(r"[a-z]"))) {
    return "At least 1 small alphabet is required.".tr;
  }
  if (!value.contains(RegExp(r"[A-Z]"))) {
    return "At least 1 capital alphabet is required.".tr;
  }
  if (!value.contains(RegExp(r"[0-9]"))) {
    return "At least 1 numeric character is required.".tr;
  }
  if (!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
    return "At least 1 special character is required.".tr;
  }
  return restrictSpecialChar(value);
}

String? validateCnfPassword(String value1, String value2) {
  if (value2.isEmpty) {
    return "Confirm password is required.".tr;
  }
  if (value1 != value2) {
    return 'Password does not matched'.tr;
  }

  return null;
}

// String? validateAddressWallet(value) {
//   if (value.isEmpty) {
//     return 'Address is required.';
//   } else if (value.length != 42) {
//     return 'Invalid characters';
//   }

//   return restrictSpecialChar(value);
// }

String? validateWithdrawAmountrequired(value) {
  if (value.isEmpty) {
    return 'Amount is required.';
  }
  // if (double.parse(value) < 10) {
  //   return 'Minimum withdrawal limit is 10 MNT.';
  // }
  return restrictSpecialChar(value);
}

String? validateVestingAmountrequired(value) {
  if (value.isEmpty) {
    return 'Amount is required.';
  }
  return restrictSpecialChar(value);
}

// common restricted

// String? restrictSpecialChar(value) {
//   if (value.contains(RegExp(r"'"))) {
//     return "This special Characters Not allow ' ";
//   }
//   if (value.contains(RegExp(r'"'))) {
//     return 'This special Characters Not allow " ';
//   }
//   if (value.contains(RegExp(r'`'))) {
//     return 'This special Characters Not allow ` ';
//   }
//   if (value.contains(RegExp(r':'))) {
//     return 'This special Characters Not allow : ';
//   }
//   return null;
// }

String? restrictSpecialChar(value) {
  String restricKeywords = '`":';
  String restricKeywords1 = "`':";
  if (value.contains(RegExp(r"'"))) {
    return "Text used cannot contain $restricKeywords1";
  }
  if (value.contains(RegExp(r'"'))) {
    return "Text used cannot contain $restricKeywords";
  }
  if (value.contains(RegExp(r'`'))) {
    return "Text used cannot contain $restricKeywords";
  }
  if (value.contains(RegExp(r':'))) {
    return "Text used cannot contain $restricKeywords";
  }
  return null;
}

String? validateMobile(value) {
  if (value.isEmpty) {
    return 'Mobile number is required';
  }
  // else if (value.length < 9) {
  //   return 'Mobile Number at least 9 char';
  // } else if (value.length > 10) {
  //   return 'Mobile Number Invalid';
  // }
  else if (value.length < 7 || value.length > 15) {
    return 'Invalid mobile number.';
  }
  return null;
}

String? validateAddressName(value) {
  if (value.isEmpty) {
    return 'Address is required.';
  }
  return null;
}

String? validateFirstName(value) {
  if (value.isEmpty) {
    return 'First name is required.';
  }
  return null;
}

String? validateLastName(value) {
  if (value.isEmpty) {
    return 'Last name is required.';
  }
  return null;
}


String? validateWalletAddress(value) {
  if (value.isEmpty) {
    return 'Wallet address is required.';
  }
  return null;
}

String? validateReminder(value) {
  if (value.isEmpty) {
    return 'Please select a reminder type.';
  }
  return null;
}

String? validateMessageType(value) {
  if (value.isEmpty) {
    return 'Please enter a reminder message.';
  }
  return null;
}

String? validateDayType(value) {
  if (value.isEmpty) {
    return 'Please select at least one day.';
  }
  return null;
}

String? validateTime(value) {
  if (value.isEmpty) {
    return 'Please select a valid time for the reminder.';
  }
  return null;
}

String? validateRepeatReminder(value) {
  if (value.isEmpty) {
    return 'Please select Frequency of Reminders.';
  }
  return null;
}

String? validateCustomTitle(value) {
  if (value.isEmpty) {
    return 'Please select custom title.';
  } else if (value.length > 100) {
    return 'Title should be less than 100 characters.';
  }

  return null;
}

String? validateCustomMessage(value) {
  if (value.isEmpty) {
    return 'Please select custom message';
  } else if (value.length > 100) {
    return 'Message should be less than 100 characters.';
  }
  return null;
}

String? validateGender(value) {
  if (value.isEmpty) {
    return 'Gender is required.';
  }
  return null;
}

String? validateDob(value) {
  if (value.isEmpty) {
    return 'Date of birth is required.';
  }
  return null;
}

String? validateHeight(String? value) {
  if (value == null || value.isEmpty || value == '0 ft 0 inches') {
    return 'Height is required.';
  }
  return null;
}

String? validateWeight(value) {
  if (value.isEmpty) {
    return 'Weight is required.';
  }
  return null;
}

String? validateWeightUnit(value) {
  if (value.isEmpty) {
    return 'Unit is required.';
  }
  return null;
}

String? validateProfession(value) {
  if (value.isEmpty) {
    return 'Profession is required.';
  }
  return null;
}

String? validateFitnessLevel(value) {
  if (value.isEmpty) {
    return 'Fitness level is required.';
  }
  return null;
}

String? validateFitnessGoal(value) {
  if (value.isEmpty) {
    return 'Fitness goal is required.';
  }
  return null;
}

String? validateCountry(value) {
  if (value.isEmpty) {
    return 'Country is required.';
  }
  return null;
}

String? validateState(value) {
  if (value.isEmpty) {
    return 'State is required.';
  }
  return null;
}

String? validateCity(value) {
  if (value.isEmpty) {
    return 'City is required.';
  }
  return null;
}

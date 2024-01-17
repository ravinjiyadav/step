// ignore_for_file: avoid_print
import 'package:get/get_utils/get_utils.dart';
import 'package:intl/intl.dart';
import 'package:step_app/utilities/const_funtions.dart';
// import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

String? validaterequired(value) {
  if (value.isEmpty) {
    return 'Required'.tr;
  }
  return null;
}

//  ------------------- signup ------------------------

String? validateName(value) {
  if (value.isEmpty) {
    return 'Name is required'.tr;
  }
  if (value.length < 2) {
    return 'Name required at least 2 characters';
  }
  return null;
}

String? validateUserName(value) {
  if (value.isEmpty) {
    return 'User name is required'.tr;
  }
  if (value.length < 3) {
    return 'minimum 3 char required'.tr;
  }
  return null;
}

String? validateDob18year(value) {
  if (value.isEmpty) {
    return 'Required'.tr;
  }

  if (value.length != 10) {
    return 'Incorrect DOB'.tr;
  }

  DateTime formatedDateTime = DateTime.parse(DateFormat('yyyy-MM-dd')
      .format(DateFormat('dd/MM/yyyy').parse(value))); // 2019-08-18

  var age = calculateAge(formatedDateTime);

  if (age < 18) {
    return 'You must be at least 18 year old'.tr;
  }
  return null;
}

calculateAge(DateTime birthDate) {
  DateTime currentDate = DateTime.now();
  int age = currentDate.year - birthDate.year;
  int month1 = currentDate.month;
  int month2 = birthDate.month;
  if (month2 > month1) {
    age--;
  } else if (month1 == month2) {
    int day1 = currentDate.day;
    int day2 = birthDate.day;
    if (day2 > day1) {
      age--;
    }
  }
  return age;
}

String? validateEmail(value) {
  if (value.isEmpty) {
    return 'Email is required'.tr;
  }
  Pattern pattern =
      r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';

  RegExp regex = RegExp(pattern as String);

  if (!regex.hasMatch(value)) {
    return 'Invalid Email'.tr;
  }

  String domainName = value.toString().substring(value.lastIndexOf(".") + 1);

  if (domainName.length < 2) {
    return 'Invalid Email'.tr;
  }
  String middleName1 =
      value.toString().substring(value.lastIndexOf("@") + 1); // gmail.com

  String middleName = middleName1.split('.').first;

  if (middleName.length < 2) {
    return 'Invalid Email'.tr;
  }
  return null;
}

String? validateMobile(value) {
  if (value.isEmpty) {
    return 'Phone number is required';
  } else if (value.length < 9) {
    return 'Mobile Number at least 9 char';
  } else if (value.length > 10) {
    return 'Mobile Number Invalid';
  }
  return null;
}

String? validateSubjectrequired(value) {
  if (value.isEmpty) {
    return 'Subject is required'.tr;
  }
  return null;
}

String? validateDeviceNameRequired(value) {
  if (value.isEmpty) {
    return 'Device name is required'.tr;
  }
  return null;
}

String? validateMessagerequired(value) {
  if (value.isEmpty) {
    return 'Message is required'.tr;
  }
  return null;
}

String? validateTitlerequired(value) {
  if (value.isEmpty) {
    return 'Title is required'.tr;
  }
  return null;
}

String? validateQueryrequired(value) {
  if (value.isEmpty) {
    return 'Description is required'.tr;
  }
  return null;
}

String? validatePassword(value) {
  if (value.isEmpty) {
    return "Required Password".tr;
  }
  if (value.length < 8) {
    return "Should be 8 characters long".tr;
  }
  if (!value.contains(RegExp(r"[a-z]"))) {
    return "At least 1 small alphabet is required".tr;
  }
  if (!value.contains(RegExp(r"[A-Z]"))) {
    return "At least 1 capital alphabet is required".tr;
  }
  if (!value.contains(RegExp(r"[0-9]"))) {
    return "At least 1 numeric character is required".tr;
  }
  if (!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
    return "At least 1 special character is required".tr;
  }
  return null;
}

String? validateCnfPassword(String value1, String value2) {
  if (value1 != value2) {
    return 'Password Does Not Matched'.tr;
  }

  return null;
}
// use kre ese
//  validators: (val) {
//       return validateCnfPassword(controller.passwordController.text,
//           controller.cnfPasswordController.text);
//     },

//  ------------------- address ------------------------

String? validateAppartmentNo(value) {
  if (value.isEmpty) {
    return 'Appartment no. is Required.';
  }
  return null;
}

String? validateBuilding(value) {
  if (value.isEmpty) {
    return 'Building is Required.';
  }
  return null;
}

String? validateStreet(value) {
  if (value.isEmpty) {
    return 'Street is Required.';
  }
  return null;
}

String? validateBlock(value) {
  if (value.isEmpty) {
    return 'Block is Required.';
  }
  return null;
}

String? validateHome(value) {
  if (value.isEmpty) {
    return 'Home Name is Required.';
  }
  return null;
}

String? validateAvenue(value) {
  if (value.isEmpty) {
    return 'Avenue is Required.';
  }
  return null;
}

String? validateOffice(value) {
  if (value.isEmpty) {
    return 'Office is Required.';
  }
  return null;
}

String? validateFloor(value) {
  if (value.isEmpty) {
    return 'Floor is Required.';
  }
  return null;
}

String? validateAddressName(value) {
  if (value.isEmpty) {
    return 'Address Name is Required.';
  } else if (value.length < 3) {
    return 'Address Name required at least 3 numbers';
  }
  return null;
}

String? validateAddressWallet(value) {
  if (value.isEmpty) {
    return 'Required';
  } else if (value.length != 42) {
    return 'Required 42 Char.';
  }

  return null;
}

String? validateWithdrawAmountrequired(value) {
  if (value.isEmpty) {
    return 'Amount is required'.tr;
  }
  if (double.parse(value) < 20) {
    return 'Minimum withdrawal limit is 20 MNT'.tr;
  }
  return null;
}

//  ------------------- credit card ------------------------

// var maskFormatter = MaskTextInputFormatter(
//   mask: '**** **** **** ****',
//   filter: {"*": RegExp(r'[0-9]')},
// );

String? validatecardHolderName(value) {
  if (value.isEmpty) {
    return 'Cardholdernameisrequired'.tr;
  }
  return null;
}

String? validateCreditCardNumber(cardNumber) {
  String creditCardNumber = cardNumber.replaceAll(' ', '');
  if (creditCardNumber.isEmpty) {
    return 'Required'.tr;
  }
  if (creditCardNumber.length < 16) {
    return 'Please enter 16 digits number'.tr;
  } else if (RegExp(r"^4[0-9]{12}(?:[0-9]{3})?$").hasMatch(creditCardNumber)) {
    // return "This card is Visa";
    return null;
  } else if (RegExp(r"^5[1-5][0-9]{14}$").hasMatch(creditCardNumber)) {
    // return "This card is MasterCard";
    return null;
  } else if (RegExp(r"^3[47][0-9]{13}$").hasMatch(creditCardNumber)) {
    // return "This is AExpress Card";
    return null;
  } else if (RegExp(r"^3(?:0[0-5]|[68][0-9])[0-9]{11}$")
      .hasMatch(creditCardNumber)) {
    // return "This is Diner Card";
    return null;
  } else if (RegExp(r"^6(?:011|5[0-9]{2})[0-9]{12}$")
      .hasMatch(creditCardNumber)) {
    // return "This is Discover Card";
    return null;
  } else if (RegExp(r"^(?:2131|1800|35\\d{3})\\d{11}$")
      .hasMatch(creditCardNumber)) {
    // printDebugCustom("This is JCB Card ");

    return null;
  } else {
    return "Incorrect Card Number".tr;
  }
}

String? validatecvv(value) {
  if (value.isEmpty) {
    return 'Required'.tr;
  }
  if (value.length != 3) {
    return 'Must 3 Char'.tr;
  }
  return null;
}

String? validateExpireDate(value) {
  if (value.isEmpty) {
    return 'RequiredField'.tr;
  }

  if (value.length < 5) {
    return 'Must4Char'.tr;
  }

  int currentMM = DateTime.now().month;
  String currentYY11 = DateTime.now().year.toString();
  int currentYY = int.parse(currentYY11.substring(currentYY11.length - 2));
  printDebugCustom('datetime current --$currentMM , $currentYY');

  int enterMM = getMM(value, 'MM');
  int enterYY = getMM(value, '');
  if (enterMM > 12) {
    return 'mm 00 to 12';
  }

  if (enterYY > currentYY + 15) {
    return 'yy incorrect';
  }
  if (enterYY < currentYY) {
    return 'yy Expired';
  }

  if (enterYY == currentYY) {
    if (enterMM < currentMM) {
      return 'Expired';
    }
  }

  return null;
}

getMM(String value, String type) {
  var splitMM = value.split('/');
  return type == 'MM' ? int.parse(splitMM[0]) : int.parse(splitMM[1]);
}

// import 'package:credit_card_validator/credit_card_validator.dart';
//     ElevatedButton(
//                     onPressed: () {
//                       CreditCardValidator ccValidator = CreditCardValidator();
//                       var ccNumResults =
//                           ccValidator.validateCCNum('4242424242424241');
//                       // printDebugCustom('isValid ---> ${ccNumResults.isValid}'); // true
//                       // printDebugCustom('type ---> ${ccNumResults.ccType.type}'); // visa

//                       // printDebugCustom('message ---> ${ccNumResults.message}'); // ''
// // --------------
//                       // var ccCvvResults =
//                       //     ccValidator.validateCVV('450', ccNumResults.ccType);
//                       // printDebugCustom('isValid ---> ${ccCvvResults.isValid}'); // true
//                       // printDebugCustom('message ---> ${ccCvvResults.message}');

//                       // --------------
//                       // var ccCardExpireDateResults =
//                       //     ccValidator.validateExpDate('01/43'); --- not working properly
//                       // printDebugCustom(
//                       //     'isValid ---> ${ccCardExpireDateResults.isValid}'); // true

//                       // printDebugCustom(
//                       //     'message ---> ${ccCardExpireDateResults.message}'); // ''
//                     },
//                     child: Text('test'))
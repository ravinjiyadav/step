import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NftBoxController extends GetxController {
  TextEditingController amountController = TextEditingController();

 var amount = 100.obs; // Observable variable

  void incrementAmount() {
    amount.value += 100;
      update();

  }

  void decrementAmount() {
    if (amount.value > 100) {
      amount.value -= 100;
      update();
    }
  }
// void validateAmount(String value) {
//     int? enteredValue = int.tryParse(value);
//     if (enteredValue == null || enteredValue < 100) {
//       amount.value = 100; // Default to 100 if invalid
//     } else if (enteredValue % 100 != 0) {
//       amount.value = (enteredValue ~/ 100) * 100; // Round to nearest 100 multiple
//     } else {
//       amount.value = enteredValue; // Valid input
//     }
//   }

}

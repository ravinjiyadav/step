import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';

class NftBoxController extends GetxController {
  TextEditingController amountController = TextEditingController();

  RxBool textFieldEnable = false.obs;

  FocusNode amountFocusNode = FocusNode();

  void incrementAmount() {
    textFieldEnable.value = false;
    int amount = int.tryParse(amountController.text) ?? 0;
    amount += 100;
    amountController.text = amount.toString();
  }

  void decrementAmount() {
    textFieldEnable.value = false;
    int amount = int.tryParse(amountController.text) ?? 0;

    if (amount > 100) {
      amount -= 100;
    } else {
      amount = 100;
    }

    amountController.text = amount.toString(); // Update text field
  }

  void setData() {
    amountController.text = "100";
  }
}

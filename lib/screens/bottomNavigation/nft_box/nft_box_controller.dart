import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/repository/nft_box_repository.dart';
import 'package:step_app/routes/route_name.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/common_method.dart';
import 'nft_box_value_model.dart';

class NftBoxController extends GetxController {
  TextEditingController amountController = TextEditingController();

  RxBool textFieldEnable = false.obs;

  FocusNode amountFocusNode = FocusNode();

//// Old Code without $
  // void incrementAmount() {
  //   textFieldEnable.value = false;
  //   int amount = int.tryParse(amountController.text) ?? 0;
  //   amount += 100;
  //   amountController.text = amount.toString();
  // }

  // void decrementAmount() {
  //   textFieldEnable.value = false;
  //   int amount = int.tryParse(amountController.text) ?? 0;

  //   if (amount > 100) {
  //     amount -= 100;
  //   } else {
  //     amount = 100;
  //   }

  //   amountController.text = amount.toString(); // Update text field
  // }

  // void setData() {
  //   amountController.text = "\$100";
  //   getBoxValue();
  // }

  void incrementAmount() {
    textFieldEnable.value = false;
    String amountGet = getAmountWithoutDoller();
    // amountController.text.replaceAll('\$', '');
    int amount = int.tryParse(amountGet) ?? 0;
    amount += 100;
    // amountController.text = '${amount.toString()} ${AppStrings.usdt}';
    amountController.text = '${amount.toString()}';
  }

  void decrementAmount() {
    textFieldEnable.value = false;
    String amountGet = getAmountWithoutDoller();
    // amountController.text.replaceAll('\$', '');
    int amount = int.tryParse(amountGet) ?? 0;

    if (amount > 100) {
      amount -= 100;
    } else {
      amount = 100;
    }

   amountController.text = '${amount.toString()}';
  }

  void setData() {
    amountController.text = "100";
    getBoxValue();
  }

  String getAmountWithoutDoller() {
    return amountController.text.replaceAll('\$', '');
    // return amountController.text.replaceAll(AppStrings.usdt, '').trim();
  }

  RxBool isLoading = false.obs;

  Rx<BoxData> boxValue = BoxData().obs;

  Future<void> getBoxValue() async {
    isLoading.value = true;

    try {
      await NftBoxRepository.getBoxValue().then((value) async {
        if (value.success == true && value.data != null) {
          boxValue.value = value.data!;
        } else {
          AppLogger.logD(value.msg ?? "");
        }
        isLoading.value = false;
      }).onError((error, stackTrace) async {
        AppLogger.logD(error.toString());
        isLoading.value = false;
      });
    } catch (e) {
      AppLogger.logD("Error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void validateAmount() {
    CommonMethod.hideKeyBoard(Get.context!);
    // int? amount = int.tryParse(amountController.text);
    int? amount = int.tryParse(getAmountWithoutDoller());
    if (amount == null || amount % 100 != 0) {
      AppNotifier.showErrorSnackBar(
        message: "Invalid Amount.Please enter an amount in multiples x 100.",
      );
    } else {
      // Proceed with valid amount
      AppLogger.logD("Valid Amount: $amount");

      Get.toNamed(RouteName.nftboxDetailScreen, arguments: {"amount": amount})
          ?.then((v) {
        if (v != null) {
          amountController.text = v.toString();
        }
      });
    }
  }
}

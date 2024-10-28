import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/networking/common_show_dialogs.dart';
import 'package:step_app/networking/network_calls.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';

class ForgotPasswordController extends GetxController {
  RxBool isLoading = false.obs;
  GlobalKey<FormState> formKey = GlobalKey();
  TextEditingController emailController = TextEditingController();

  Future<void> btnClick() async {
    await removeFocusTwo();

    final Map<String, dynamic> rawData = {
      "contact": emailController.text.trim(),
    };
    isLoading.value = true;
    final Map res = await NetworkCalls.forgotPasswordApi(rawData);

    if (res["success"]) {
      CommonMethod.showSuccessToast(msg: res["msg"]);
      Get.back();
    } else {
      showdialogApiError(res["msg"]);
    }

    isLoading.value = false;
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/networking/network_calls.dart';
import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';

class HelpSupportController extends GetxController {
  RxBool isLoading = false.obs;

  GlobalKey<FormState> contactUpformKey = GlobalKey();
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController subjectController = TextEditingController();
  TextEditingController messageController = TextEditingController();

  Future<void> sendBtnClick() async {
    if (!contactUpformKey.currentState!.validate()) return;
    isLoading.value = true;
    await removeFocusTwo();
    final Map<String, dynamic> rawData = {
      "name": nameController.text.trim(),
      "email": emailController.text.trim(),
      "phone": phoneController.text.trim(),
      "subject": subjectController.text.trim(),
      "text": messageController.text.trim(),
    };

    final Map res = await NetworkCalls.contactus(rawData);

    if (res["success"]) {
      CommonMethod.showSuccessToast(msg: res["msg"] ?? "");

      resetVariable();
    } else {
      showdialogApiError(res["msg"]);
    }
    isLoading.value = false;
  }

  resetVariable() {
    isLoading.value = false;
    nameController.clear();
    emailController.clear();
    subjectController.clear();
    messageController.clear();
    phoneController.clear();
  }

  @override
  void dispose() {
    super.dispose();
    isLoading.close();
    nameController.dispose();
    emailController.dispose();
    subjectController.dispose();
    messageController.dispose();
    phoneController.dispose();
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/utilities/common_method.dart';
import '../../../../helper/database_helper.dart';
import '../../../../networking/common_show_dialogs.dart';
import '../../../../networking/network_calls.dart';
import '../../../../routes/app_routes.dart';
import '../../../../user_controller/user_controller.dart';
import '../../../../utilities/const_funtions.dart';

class LoginIosController extends GetxController {
  RxBool isLoading = false.obs;
  GlobalKey<FormState> formKey = GlobalKey();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  RxBool obscureTextPass = true.obs;

  Future<void> loginBtnClick() async {
    if (!formKey.currentState!.validate()) return;

    await removeFocusTwo();

    isLoading.value = true;

    final Map<String, dynamic> rawData = {
      "email": emailController.text.trim(),
      "password": passwordController.text.trim(),
    };

    final Map res = await NetworkCalls.apploginwithemail(rawData);

    if (res["success"]) {
      CommonMethod.showSuccessToast(msg: res["msg"] ?? "");

      final UserController userController = Get.find();
      await userController.setUserData(res['data'] ?? {});
      var records = res["data"]["logs"];
      DatabaseHelper databaseHelper = DatabaseHelper();

      await databaseHelper.insertAllRecordsOnLogin(records);

      if (userController.userData.value.countryId == -1 ||
          userController.userData.value.countryId == 0) {
        Routes.selectCountryScreen();
        isLoading.value = false;
        return;
      }

      Routes.bottomBarScreen();
      resetVariable();
    } else {
      showdialogApiError(res["msg"]);
    }
    isLoading.value = false;
  }

  resetVariable() {
    isLoading.value = false;
    obscureTextPass.value = true;
    emailController.clear();
    passwordController.clear();
  }

  @override
  void dispose() {
    super.dispose();
    isLoading.close();
    obscureTextPass.close();

    emailController.dispose();
    passwordController.dispose();
  }
}

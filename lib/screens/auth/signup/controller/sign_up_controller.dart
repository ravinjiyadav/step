import 'package:flutter/material.dart';
import 'package:get/get.dart';
//import 'package:qr_code_scanner/qr_code_scanner.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/models/country_state_city_model.dart';
import 'package:step_app/networking/common_show_dialogs.dart';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/routes/route_name.dart';
import 'package:step_app/screens/auth/signup/controller/signup_email_controller.dart';
import 'package:step_app/screens/auth/signup/controller/signup_mobile_controller.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/country_state_city/country_state_city_controller.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/const_funtions.dart';

class SignUpController extends GetxController {
  bool obscureTextPass = true;
  bool obscureTextConfirmPass = true;
  bool isLoading = false;
  RxBool termCondCheckBox = false.obs;

  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController referralController = TextEditingController();

  final SignupMobileController mobileController = Get.find();
  final SignupEmailController emailController = Get.find();

  final GlobalKey countryGlobalKey = GlobalKey();
  final GlobalKey stateGlobalKey = GlobalKey();
  final GlobalKey cityGlobalKey = GlobalKey();

  final TextEditingController countryController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController cityController = TextEditingController();

  RxList<CountryModelDataList> countryList = <CountryModelDataList>[].obs;
  RxList<CountryModelDataList> stateList = <CountryModelDataList>[].obs;
  RxList<CountryModelDataList> cityList = <CountryModelDataList>[].obs;
  RxString countryEmoji = ''.obs;
  RxInt selectCityId = 0.obs;
  RxInt selectCountryId = 0.obs;
  RxInt selectStateId = 0.obs;

  Future<void> getUserCountryList() async {
    final Map res = await ApiService.getUserCountryList();

    List<CountryModelDataList> countryList = <CountryModelDataList>[];

    if (res["success"]) {
      final List data = res["data"] ?? [];

      for (Map d in data) {
        countryList.add(CountryModelDataList.fromJson(d));
      }
    }

    this.countryList.assignAll(countryList);
  }

  Future<void> getStateListApi(id) async {
    final Map res = await ApiService.getuserStateList(id);

    List<CountryModelDataList> stateList = <CountryModelDataList>[];

    if (res["success"]) {
      final List data = res["data"] ?? [];

      for (Map d in data) {
        stateList.add(CountryModelDataList.fromJson(d));
      }
    }

    this.stateList.assignAll(stateList);
  }

  Future<void> getCityListApi(id) async {
    final Map res = await ApiService.getCityList(id);

    List<CountryModelDataList> cityList = <CountryModelDataList>[];

    if (res["success"]) {
      final List data = res["data"] ?? [];

      for (Map d in data) {
        cityList.add(CountryModelDataList.fromJson(d));
      }
    }

    this.cityList.assignAll(cityList);
  }

  //////////////////Signup Api
  Future<void> signupBtnClick() async {
    bool isMobileSkip = Get.arguments?["isMobileSkip"] ?? false;

    AppLogger.logD("isMobileSkip $isMobileSkip");

    isLoading = true;
    update();
    await removeFocusTwo();

    final Map<String, dynamic> rawData = {
      "token": isMobileSkip == false
          ? mobileController.mobileOTPDataModel.value.data![0].token
          : emailController.emailOTPDataModel.value.data![0].token,
      "isMobileSkip": isMobileSkip,
      "firstName": firstNameController.text.trim(),
      "lastName": lastNameController.text.trim(),
      "referralAddress": referralController.text.trim(),
      "password": passwordController.text.trim(),
      "confirmPassword": confirmPasswordController.text.trim(),
      "city_id": selectCityId.value,
    };

    AppLogger.logD('signup raw data==>$rawData');
    final Map res = await ApiService.signupApi(rawData);

    if (res["success"] == true) {
      // emailDataModel.value = SignupEmailModel.fromJson(res);
      update();
      //  CommonMethod.showSuccessToast(msg: res["msg"] ?? "");

      //   if (res["is_popup_show"] ?? false == true) {
      if (res["is_popup_show"] ?? false == true) {
        showDialogForFreeSignup(res["title"] ?? "", res["description"] ?? "");
      } else {
        // CommonMethod.showSuccessToast(msg: res["msg"] ?? "");
        AppNotifier.showSuccessSnackBar(message: res["msg"] ?? "");
        Get.offAllNamed(RouteName.loginScreen);
      }

      // Routes.loginScreen();
    } else {
      showdialogApiError(res["msg"]);
      update();
    }
    isLoading = false;
  }
}

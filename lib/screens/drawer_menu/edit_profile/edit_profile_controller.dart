// ignore_for_file: avoid_print, depend_on_referenced_packages
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:path/path.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/models/country_state_city_model.dart';
import 'package:step_app/models/user_profile_model.dart';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/shared_preference.dart';
import 'package:step_app/widgets/imagepicker/image_picker_controller.dart';
import 'package:dio/dio.dart' as dio;
import 'package:mime/mime.dart';
import 'package:http_parser/http_parser.dart';
import '../../../networking/common_show_dialogs.dart';
import 'phone_otp_enter/phone_no_otp_model.dart';

class EditProfileController extends GetxController {
  RxBool isLoading = false.obs;
  RxInt isSelected = 0.obs;
  @override
  void onInit() {
    super.onInit();
    getUserProfileDataApi();
  }

  // final CountryStateCityController countryStateCityController = Get.find();
  final GlobalKey<FormState> formKey = GlobalKey();
  final GlobalKey<FormState> profileSetUpformKey = GlobalKey();

  Rx<UserProfileModel> userProfileData = UserProfileModel().obs;

  RxBool isLoadingPage = false.obs;

  Future<void> getUserProfileDataApi() async {
    isLoadingPage.value = true;

    final UserController userController = Get.find();
    final Map res = await ApiService.getUserProfileforstepmint(
      userController.userData.value.userId,
    );

    UserProfileModel userProfileData = UserProfileModel();

    if (res["success"]) {
      userProfileData = UserProfileModel.fromMap(res["data"] ?? {});
    }

    this.userProfileData.value = userProfileData;
    initializeUserData();
    isLoadingPage.value = false;
  }

  RxString oldEmail = ''.obs;
  RxString countryCode = ''.obs;

  // RxString countryName = ''.obs;

  initializeUserData() {
    firstNameController.text = userProfileData.value.firstName;
    lastNameController.text = userProfileData.value.lastName;
    emailController.text = userProfileData.value.email;
    oldEmail.value = userProfileData.value.email;
    bioController.text = userProfileData.value.bio;
    countryName.text = userProfileData.value.countryName;
    mobileNumber.text = userProfileData.value.mobileNumber;
    countryCode.value = userProfileData.value.countryCode;
    countryController.text = userProfileData.value.country;
    stateController.text = userProfileData.value.stateName;
    cityController.text = userProfileData.value.cityName;
    countryEmoji.value = userProfileData.value.emoji;

    selectCountryId.value = userProfileData.value.countryId;
    selectStateId.value = userProfileData.value.stateId;
    selectCityId.value = userProfileData.value.cityId;

    print("Initialized country code: ${countryCode.value}");

    if (countryCode.value == "") {
      countryCode.value = "+91";
    }

    referredBy.text = userProfileData.value.referredBy;
  }

  GlobalKey<FormState> profileformKey = GlobalKey();
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController countryName = TextEditingController();
  TextEditingController mobileNumber = TextEditingController();
  TextEditingController referredBy = TextEditingController();
  TextEditingController walletAddressField = TextEditingController();

  TextEditingController bioController = TextEditingController();

  RxString selectImagePath = "".obs;

  // image picker
  Future<void> profilePictureOnClick() async {
    final ImagePickerController imagepickerController = Get.find();

    String selectImagePathString = await imagepickerController
        .getImageFromImagePicker(true, isLoading);

    if (selectImagePathString != '') {
      selectImagePath.value = selectImagePathString;
    }

    isLoading.value = false;
  }

  RxBool isProfileLoading = false.obs;

  // update btn click
  Future<void> updateBtnClick() async {
    if (!profileformKey.currentState!.validate()) return;

    dio.MultipartFile? multipartFileProfilePic;
    if (selectImagePath.value != '') {
      final mimeType =
          lookupMimeType(selectImagePath.value) ?? 'image/jpeg'; // 'image/jpeg'
      List mediaType = mimeType.split('/');
      multipartFileProfilePic = await dio.MultipartFile.fromFile(
        selectImagePath.value,
        filename: basename(selectImagePath.value),
        contentType: MediaType(mediaType[0], mediaType[1]),
      );
    }

    isProfileLoading.value = true;

    final UserController userController = Get.find();
    final Map<String, dynamic> rawData = {
      "user_id": userController.userData.value.userId,
      "first_name": firstNameController.text.trim(),
      "last_name": lastNameController.text.trim(),
      "profile_pic": multipartFileProfilePic ?? "",
      "old_profile_pic": userProfileData.value.profilePicName,
      "city_id": selectCityId.value,
      "whichquerytorun": emailController.text == userProfileData.value.email
          ? "updateuser_without_email"
          : "updateuser_with_email",
    };

    AppLogger.logD('raw data--->$rawData');
    // printDebugCustom(
    // 'raw data multipartFileProfilePic?.filename--->${multipartFileProfilePic?}');
    AppLogger.logD(
      'raw data multipartFileProfilePic?.filename--->${multipartFileProfilePic?.filename}',
    );

    final Map res = await ApiService.updateUserProfileforstepmint(rawData);

    if (res["success"]) {
      // await CommonMethod.showSuccessToast(msg: res["msg"]);
      AppNotifier.showSuccessSnackBar(message: res["msg"]);

      Preference.setFName(firstNameController.text);

      // await refreshPage();

      // if (oldEmail.value != emailController.text.trim()) {
      //   // means email changed
      //   // final UserController userController = Get.find();
      //   // userController.userLogout("Please Login Again!");
      //
      //   await CommonMethod.logoutApp(Get.context!, isLogoutDialogShow: false);
      // } else {
      //   Routes.bottomBarScreen();
      // }

      Routes.bottomBarScreen();
    } else {
      showdialogApiError(res["msg"]);
    }
    isProfileLoading.value = false;
  }

  GlobalKey<FormState> emailFormKey = GlobalKey();
  GlobalKey<FormState> mobileFormKey = GlobalKey();

  RxBool getOtpLoading = false.obs;

  Rx<PhoneOtpModel> phoneOTPDataModel = PhoneOtpModel().obs;

  Future<void> getOtpBtnClick() async {
    await removeFocusTwo();

    if (!emailFormKey.currentState!.validate()) return;
    getOtpLoading.value = true;

    final Map<String, dynamic> rawData = {"email": emailController.text.trim()};

    final Map res = await ApiService.sendEmailOtp(rawData);

    if (res["success"]) {
      // CommonMethod.showSuccessToast(msg: res["msg"]);
      AppNotifier.showSuccessSnackBar(message: res["msg"]);
      Routes.otpEnterForVerifyScreen(emailController.text.trim()).then((value) {
        if (value == true) {
          getUserProfileDataApi();
        }
      });
      // CommonMethod.showSuccessToast(msg: "Check your inbox for the OTP");
    } else {
      showdialogApiError(res["msg"]);
    }

    getOtpLoading.value = false;
  }

  RxString countryEmoji = ''.obs;

  final GlobalKey countryGlobalKey = GlobalKey();
  final GlobalKey stateGlobalKey = GlobalKey();
  final GlobalKey cityGlobalKey = GlobalKey();

  final TextEditingController countryController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController cityController = TextEditingController();

  RxList<CountryModelDataList> countryList = <CountryModelDataList>[].obs;
  RxList<CountryModelDataList> stateList = <CountryModelDataList>[].obs;
  RxList<CountryModelDataList> cityList = <CountryModelDataList>[].obs;

  RxInt selectCityId = 0.obs;
  RxInt selectCountryId = 0.obs;
  RxInt selectStateId = 0.obs;

  RxList<CountryModelDataList> filteredCountryList =
      <CountryModelDataList>[].obs;
  RxList<CountryModelDataList> filteredStateList = <CountryModelDataList>[].obs;
  RxList<CountryModelDataList> filteredCityList = <CountryModelDataList>[].obs;

  void filterCountries(String countryName) {
    final country = countryName.trim().toLowerCase();
    filteredCountryList.assignAll(
      countryList
          .where((c) => c.name?.toLowerCase().contains(country) ?? false)
          .toList(),
    );
    AppLogger.logD(
      "Filtered country names: ${filteredCountryList.map((e) => e.name).toList()}",
    );
  }

  void filterState(String stateName) {
    final state = stateName.trim().toLowerCase();
    filteredStateList.assignAll(
      stateList
          .where((c) => c.name?.toLowerCase().contains(state) ?? false)
          .toList(),
    );
    AppLogger.logD(
      "Filtered country names: ${filteredStateList.map((e) => e.name).toList()}",
    );
  }

  void filterCity(String cityName) {
    final city = cityName.trim().toLowerCase();
    filteredCityList.assignAll(
      cityList
          .where((c) => c.name?.toLowerCase().contains(city) ?? false)
          .toList(),
    );
    AppLogger.logD(
      "Filtered country names: ${filteredCityList.map((e) => e.name).toList()}",
    );
  }

  Future<void> getUserCountryList() async {
    // isLoading.value = true;
    final Map res = await ApiService.getUserCountryList();

    List<CountryModelDataList> countryList = <CountryModelDataList>[];

    if (res["success"]) {
      final List data = res["data"] ?? [];

      for (Map d in data) {
        countryList.add(CountryModelDataList.fromJson(d));
      }
    }

    this.countryList.assignAll(countryList);
    // countryList.assignAll(countryList);
    filteredCountryList.assignAll(countryList); // initialize filtered list
    // isLoading.value = false;
  }

  Future<void> getStateListApi(id) async {
    try {
      // isLoading.value = true;
      final Map res = await ApiService.getuserStateList(id);

      List<CountryModelDataList> stateList = <CountryModelDataList>[];

      if (res["success"]) {
        final List data = res["data"] ?? [];

        for (Map d in data) {
          stateList.add(CountryModelDataList.fromJson(d));
        }
      }

      this.stateList.assignAll(stateList);
      filteredStateList.assignAll(stateList); // initialize filtered list
    } catch (e) {
      AppLogger.logD("e $e");
    } finally {
      // isLoading.value = false;
    }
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
    filteredCityList.assignAll(cityList); // initialize filtered list
  }

  Future<void> getOtpPhoneNoBtnClick() async {
    await removeFocusTwo();

    if (!mobileFormKey.currentState!.validate()) {
      AppLogger.logD("Not fill");
    } else {
      getOtpLoading.value = true;

      final Map<String, dynamic> rawData = {
        "phone": mobileNumber.text,
        "countryCode": countryCode.value,
      };
      print("Raww  dataa $rawData");

      final Map res = await ApiService.sendPhoneOtp(rawData);

      if (res["success"]) {
        phoneOTPDataModel.value = PhoneOtpModel.fromJson(res);
        update();
        // CommonMethod.showSuccessToast(msg: res["msg"]);
        AppNotifier.showSuccessSnackBar(message: res["msg"]);
        Routes.phoneNoOtpVerifySreen().then((dynamic value) {
          if (value == true) {
            getUserProfileDataApi();
          }
        });
      } else {
        showdialogApiError(res["msg"]);
      }
    }
    getOtpLoading.value = false;
  }
}

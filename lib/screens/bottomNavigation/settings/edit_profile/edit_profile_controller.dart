// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart';
import 'package:step_app/models/user_profile_model.dart';
import 'package:step_app/networking/network_calls.dart';
import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/widgets/imagepicker/image_picker_controller.dart';
import 'package:dio/dio.dart' as dio;
import 'package:mime/mime.dart';
import 'package:http_parser/http_parser.dart';

class EditProfileController extends GetxController {
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();

    getUserProfileDataApi();
  }

  refreshPage() {
    getUserProfileDataApi();
  }

  Rx<UserProfileModel> userProfileData = UserProfileModel().obs;

  Future<void> getUserProfileDataApi() async {
    isLoading.value = true;
    final UserController userController = Get.find();

    final Map res = await NetworkCalls.getUserProfileforstepmint(
        userController.userData.value.userId);

    UserProfileModel userProfileData = UserProfileModel();

    if (res["success"]) {
      userProfileData = UserProfileModel.fromMap(res["data"] ?? {});
    }

    this.userProfileData.value = userProfileData;
    initializeUserData();
    isLoading.value = false;
  }

  initializeUserData() {
    firstNameController.text = userProfileData.value.firstName;
    lastNameController.text = userProfileData.value.lastName;
    emailController.text = userProfileData.value.email;
    bioController.text = userProfileData.value.bio;
  }

  GlobalKey<FormState> profileformKey = GlobalKey();
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();

  TextEditingController bioController = TextEditingController();

  RxString selectImagePath = "".obs;

  // image picker
  Future<void> profilePictureOnClick() async {
    final ImagePickerController imagepickerController = Get.find();

    selectImagePath.value =
        await imagepickerController.getImageFromImagePicker(true, isLoading);

    isLoading.value = false;
  }

  // update btn click
  Future<void> updateBtnClick() async {
    if (!profileformKey.currentState!.validate()) return;

    // if (emailController.text == userProfileData.value.oldEmail) {
    //   CommonMethod.showSuccessToast(msg: "you can update email only one time" , isSuccess: false);
    // }

    //    dio.MultipartFile? multipartFileProfilePic;
    // if (selectImagePath.value != '') {
    //   multipartFileProfilePic = await dio.MultipartFile.fromFile(
    //     selectImagePath.value,
    //     filename: basename(selectImagePath.value),
    //   );
    // }

    dio.MultipartFile? multipartFileProfilePic;
    if (selectImagePath.value != '') {
      // XFile profileFile = XFile(selectImagePath.value);

// pppppplatinx
      final mimeType =
          lookupMimeType(selectImagePath.value) ?? 'image/jpeg'; // 'image/jpeg'
      List mediaType = mimeType.split('/');
      multipartFileProfilePic = await dio.MultipartFile.fromFile(
          selectImagePath.value,
          filename: basename(selectImagePath.value),
          contentType: MediaType(mediaType[0], mediaType[1]));

      // abimanu
      //       String fileName = profileFile.path.split('/').last;
      // String fileExtension = fileName.split('.').last; // Extract file extension
      // multipartFileProfilePic = await dio.MultipartFile.fromFile(
      //   selectImagePath.value,
      //   filename: basename(selectImagePath.value),
      //   contentType: MediaType('image', fileExtension), // Pass the content type
      // );

      // working without extension
      // multipartFileProfilePic = await dio.MultipartFile.fromFile(
      //   selectImagePath.value,
      //   filename: basename(selectImagePath.value),
      // );
    }

    isLoading.value = false;

    final UserController userController = Get.find();
    final Map<String, dynamic> rawData = {
      "user_id": userController.userData.value.userId,
      "first_name": firstNameController.text,
      "last_name": lastNameController.text,
      "email": emailController.text,
      "bio": bioController.text,
      "profile_pic": multipartFileProfilePic ?? "",
      "old_profile_pic": userProfileData.value.profilePicName,
      "whichquerytorun": emailController.text == userProfileData.value.email
          ? "updateuser_without_email"
          : "updateuser_with_email"
    };

    printDebugCustom('raw data--->$rawData');
    // printDebugCustom(
    // 'raw data multipartFileProfilePic?.filename--->${multipartFileProfilePic?}');
    printDebugCustom(
        'raw data multipartFileProfilePic?.filename--->${multipartFileProfilePic?.filename}');

    final Map res = await NetworkCalls.updateUserProfileforstepmint(rawData);

    if (res["success"]) {
      await CommonMethod.showSuccessToast(msg: res["msg"]);
      refreshPage();
      Routes.bottomBarScreen();
    } else {
      showdialogApiError(res["msg"]);
    }
    isLoading.value = false;
  }
}



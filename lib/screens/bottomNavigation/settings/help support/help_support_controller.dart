// ignore_for_file: avoid_print

import 'dart:io';
import 'package:dio/dio.dart' as dio;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/networking/network_calls.dart';
import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/widgets/imagepicker/image_picker_controller.dart';

class HelpSupportController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool isLoadingImage = false.obs;
  RxBool isLoadingVideo = false.obs;

  GlobalKey<FormState> contactUpformKey = GlobalKey();
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController subjectController = TextEditingController();
  TextEditingController deviceNameController = TextEditingController();
  TextEditingController messageController = TextEditingController();

//  ---  image pic ------
  RxString imagePath = ''.obs;

  Future<void> imagePickOnClick() async {
    final ImagePickerController imagepickerController = Get.find();

    imagePath.value = await imagepickerController.getFullImageFromImagePicker(
        true, isLoadingImage);

    isLoadingImage.value = false;
  }

//  --- video pic --------
  RxString videoPath = ''.obs;

  Future<void> videoOnClick() async {
    final ImagePickerController imagepickerController = Get.find();

    // videoPath.value = await imagepickerController.getVedioFromImagePicker(
    //     true, isLoadingVideo);
    videoPath.value =
        await imagepickerController.videofilepickersubmit(isLoadingVideo);

    isLoadingVideo.value = false;
  }

  Future<void> sendBtnClick() async {
    if (!contactUpformKey.currentState!.validate()) return;
    var imagePart = await getMultiPartFile(imagePath.value) ?? "";
    var videoPart = await getMultiPartFile(videoPath.value) ?? "";
    dio.MultipartFile? imagemmmmm = await getMultiPartFile(imagePath.value);
    print('imagemmmmm?.filename--->${imagemmmmm?.filename}');
    isLoading.value = true;
    await removeFocusTwo();
    final Map<String, dynamic> rawData = {
      "name": nameController.text.trim(),
      "email": emailController.text.trim(),
      "phone": phoneController.text.trim(),
      "subject": subjectController.text.trim(),
      "text": messageController.text.trim(),
      "image": imagePart,
      "video": videoPart,
      "mobile_type": Platform.isAndroid ? 'android' : "ios",
      "mobile_detail": deviceNameController.text.trim(),
    };
    printDebugCustom('rawData-->$rawData');

    final Map res = await NetworkCalls.contactus(rawData);

    if (res["success"]) {
      CommonMethod.showSuccessToast(msg: res["msg"] ?? "");

      resetVariable();
      Routes.bottomBarScreen();
    } else {
      showdialogApiError(res["msg"]);
    }
    isLoading.value = false;
  }

  resetVariable() {
    isLoading.value = false;
    isLoadingImage.value = false;
    isLoadingVideo.value = false;
    imagePath.value = '';
    videoPath.value = '';
    nameController.clear();
    emailController.clear();
    subjectController.clear();
    deviceNameController.clear();
    messageController.clear();
    phoneController.clear();
  }

  @override
  void dispose() {
    super.dispose();
    isLoading.close();
    isLoadingImage.close();
    isLoadingVideo.close();
    imagePath.close();
    videoPath.close();
    nameController.dispose();
    emailController.dispose();
    subjectController.dispose();
    deviceNameController.dispose();
    messageController.dispose();
    phoneController.dispose();
  }
}

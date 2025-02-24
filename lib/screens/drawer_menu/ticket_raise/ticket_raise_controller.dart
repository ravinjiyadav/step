import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/models/ticket_raised_history_model.dart';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/widgets/imagepicker/image_picker_controller.dart';

import '../../../networking/common_show_dialogs.dart';

class TicketRaiseController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool isLoadingImage = false.obs;
  RxBool isLoadingVideo = false.obs;

  // ------------- Tab ---------
  RxInt tabCurrentIndex = 0.obs;

  RxBool termCondCheckBox = false.obs;

  // -------------- get ticket api -------------
  @override
  void onInit() {
    super.onInit();
    refreshPage();
  }

  refreshPage() {
    getTicketRaisedHistoryApi();
  }

  RxList<TicketRaisedHistoryModel> ticketRaisedHistoryList =
      <TicketRaisedHistoryModel>[].obs;

  Future<void> getTicketRaisedHistoryApi() async {
    isLoading.value = true;

    final Map res = await ApiService.getlistofusertickets();

    List<TicketRaisedHistoryModel> ticketRaisedHistoryList = [];

    if (res["success"]) {
      final List data = res["data"] ?? [];
      for (Map d in data) {
        ticketRaisedHistoryList.add(TicketRaisedHistoryModel.fromMap(d));
      }
    }

    this.ticketRaisedHistoryList.assignAll(ticketRaisedHistoryList);

    isLoading.value = false;
  }

  Future<void> closeTicketApi(num ticketId) async {
    isLoading.value = true;
    Map request = {"ticket_id": ticketId};

    final Map res = await ApiService.closeTickets(request);

    if (res["success"]) {
      // CommonMethod.showSuccessToast(msg: res["msg"] ?? "", isSuccess: true);
      AppNotifier.showSuccessSnackBar(message: res["msg"] ?? "");
    } else {
      // CommonMethod.showErrorMsg(msg: res["msg"] ?? "");
      AppNotifier.showErrorSnackBar(message: res["msg"] ?? "");
    }

    isLoading.value = false;
  }

  // ---------------- ============== -------------------

  GlobalKey<FormState> formKey = GlobalKey();
  TextEditingController titleController = TextEditingController();
  TextEditingController queryController = TextEditingController();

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
    videoPath.value = await imagepickerController
        .videofilepickersubmit(isLoadingVideo, filesizeCheckInMB: 5);

    isLoadingVideo.value = false;
  }

  Future<bool> checkTerCondition() async {
    if (termCondCheckBox.value == false) {
      // CommonMethod.showSuccessToast(
      //    // msg: "Please check the Terms & Condition", isSuccess: false);
      //     msg: "Please check terms & conditions before moving further", isSuccess: false);
      AppNotifier.showErrorSnackBar(
          message:
              AppStrings.toastPleaseCheckTermsConditionsBeforeMovingFurther);
      return true;
    }
    return false;
  }

  Future<void> submitBtnClick() async {
    if (!formKey.currentState!.validate()) return;

    bool isDisable = await checkTerCondition();
    if (isDisable) {
      return;
    }

    var imagePart = await getMultiPartFile(imagePath.value) ?? "";
    var videoPart = await getMultiPartFile(videoPath.value) ?? "";

    isLoading.value = true;
    await removeFocusTwo();
    final Map<String, dynamic> rawData = {
      "title": titleController.text.trim(),
      "description": queryController.text.trim(),
      "image": imagePart,
      "video": videoPart,
    };
    AppLogger.logD('rawData-->$rawData');

    final Map res = await ApiService.generatenewticket(rawData);

    if (res["success"]) {
      // CommonMethod.showSuccessToast(msg: res["msg"] ?? "");
      AppNotifier.showSuccessSnackBar(message: res["msg"] ?? "");

      await resetVariable();
      tabCurrentIndex.value = 1;
      await refreshPage();
    } else {
      showdialogApiError(res["msg"]);
    }
    isLoading.value = false;
  }

  resetVariable() {
    isLoading.value = false;
    tabCurrentIndex.value = 0;
    isLoadingImage.value = false;
    isLoadingVideo.value = false;
    titleController.clear();
    queryController.clear();
    imagePath.value = '';
    videoPath.value = '';
  }

  @override
  void dispose() {
    super.dispose();
    isLoading.close();
    isLoadingImage.close();
    isLoadingVideo.close();
    titleController.dispose();
    queryController.dispose();
    imagePath.close();
    videoPath.close();
    tabCurrentIndex.close();
    ticketRaisedHistoryList.close();
  }
}

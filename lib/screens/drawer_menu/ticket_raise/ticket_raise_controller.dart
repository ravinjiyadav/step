import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/models/dropdown_model.dart';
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

  RxList<DropdownModel> ticketTypeList = <DropdownModel>[].obs;

  Rx<DropdownModel> selectTicketType = DropdownModel().obs;

  TextEditingController mobileNumber = TextEditingController();
  RxString countryCode = ''.obs;

  GlobalKey<FormState> mobileFormKey = GlobalKey();

  // -------------- get ticket api -------------
  @override
  void onInit() {
    super.onInit();
    refreshPage();

    ticketTypeList.clear();

    getIssueTypeApi();
    // ticketTypeList.add(
    //     DropdownModel.fromMap("Balance/Wallet Issue", "Balance/Wallet Issue"));
    // ticketTypeList
    //     .add(DropdownModel.fromMap("Country change", "Country change"));
    // ticketTypeList
    //     .add(DropdownModel.fromMap("General Inquiry", "General Inquiry"));
    // ticketTypeList
    //     .add(DropdownModel.fromMap("Level Income Issue", "Level Income Issue"));
    // ticketTypeList.add(
    //     DropdownModel.fromMap("Login/ Signup Issue", "Login/ Signup Issue"));
    // ticketTypeList.add(
    //     DropdownModel.fromMap("Matching Bonus Issue", "Matching Bonus Issue"));
    // ticketTypeList.add(DropdownModel.fromMap("Other Issue", "Other Issue"));
    // ticketTypeList
    //     .add(DropdownModel.fromMap("Step Count issue", "Step Count issue"));
    // ticketTypeList
    //     .add(DropdownModel.fromMap("Step reward issue", "Step reward issue"));
    // ticketTypeList
    //     .add(DropdownModel.fromMap("Withdrawal Issue", "Withdrawal Issue"));

    //  selectTicketType.value = ticketTypeList[1];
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

  Future<void> getIssueTypeApi() async {
    final Map res = await ApiService.ticketIssueTypes();

    List<TicketRaisedHistoryModel> ticketRaisedHistoryList = [];

    // RxList<DropdownModel> ticketTypeList = <DropdownModel>[].obs;

    List<DropdownModel> ticketTypeList = <DropdownModel>[];

    if (res["success"]) {
      final List data = res["data"] ?? [];
      for (Map d in data) {
        ticketTypeList.add(
            DropdownModel.fromMap(d["issue_title"] ?? '', "${d["id"] ?? 0}"));
      }
    }

    this.ticketTypeList.assignAll(ticketTypeList);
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
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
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

  Future<bool> isTitleFill() async {
    if (selectTicketType.value.name == "") {
      AppNotifier.showErrorSnackBar(
        message: "Please select issue type",
      );
      return false;
    }
    return true;
  }

  Future<void> submitBtnClick() async {
    if (!formKey.currentState!.validate()) return;

    if (!mobileFormKey.currentState!.validate()) {
      AppLogger.logD("Mobile Required");
      return;
    }

    bool isDisable = await checkTerCondition();
    if (isDisable) {
      return;
    }

    bool titleFill = await isTitleFill();
    if (!titleFill) {
      return;
    }

    var imagePart = await getMultiPartFile(imagePath.value) ?? "";
    var videoPart = await getMultiPartFile(videoPath.value) ?? "";

    isLoading.value = true;
    await removeFocusTwo();
    final Map<String, dynamic> rawData = {
      //  "title": titleController.text.trim(),

      "title": titleController.text.trim(),
      "description": queryController.text.trim(),
      "image": imagePart,
      "video": videoPart,

      "name": nameController.text.trim(),
      "issue_id": selectTicketType.value.value,
      "email": emailController.text.trim(),
      "whatsappNumber": mobileNumber.text.trim(),
      "country_code": countryCode,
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

    nameController.clear();
    selectTicketType = DropdownModel().obs;
    emailController.clear();
    mobileNumber.clear();
    countryCode = ''.obs;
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

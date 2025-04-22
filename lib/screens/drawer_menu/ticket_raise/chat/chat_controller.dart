// ignore_for_file: depend_on_referenced_packages, prefer_const_constructors, unnecessary_cast, avoid_print
import 'dart:async';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:step_app/models/chat_message_model.dart';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/const_funtions.dart';

class ChatController extends GetxController {
  RxBool isLoading1 = false.obs;

  RxnNum ticketNumberCome = RxnNum(0);
  RxBool isChatSupportClosed = false.obs;
  RxString description = ''.obs;
  RxString image = ''.obs;
  RxString video = ''.obs;
  RxString imageUrl = ''.obs;
  RxString videoUrl = ''.obs;
  //   "ticketNumber": ticketNumber,
  // "isChatSupportClosed": isChatSupportClosed

  @override
  void onInit() {
    super.onInit();

    ticketNumberCome.value = Get.arguments['ticketNumber'] ?? 0;
    isChatSupportClosed.value = Get.arguments['isChatSupportClosed'] ?? false;
    description.value = Get.arguments['description'] ?? '';
    image.value = Get.arguments['image'] ?? '';
    video.value = Get.arguments['video'] ?? '';
    imageUrl.value = Get.arguments['imageUrl'] ?? '';
    videoUrl.value = Get.arguments['videoUrl'] ?? '';

    refreshPage();
  }

  //  get message from api

  RxList<ChatMessageModel> messageList = <ChatMessageModel>[].obs;

  Future<void> refreshPage() async {
    await getChatMessageList();
  }

  Future<void> getChatMessageList() async {
    isLoading1.value = true;

    final Map<String, dynamic> rawData = {
      "ticket_number": ticketNumberCome.value
    };

    final Map res = await ApiService.getchatofusertickets(rawData);

    List<ChatMessageModel> messageList = <ChatMessageModel>[];

    if (res["success"]) {
      final List data = res["data"] ?? [];
      final UserController userController = Get.find();

      for (Map d in data) {
        messageList.add(
            ChatMessageModel.fromMap(d, userController.userData.value.userId));
      }
    }
    this.messageList.assignAll(messageList);
    isLoading1.value = false;

    scrollBottom();
  }

  // ----- send message api -----
  TextEditingController messageController = TextEditingController();
  Future<void> sendChatMessageApi() async {
    if (messageController.text.isEmpty) {
      return;
    }
    isLoading1.value = true;

    removeFocusTwo();

    final Map<String, dynamic> rawData = {
      "ticket_id": ticketNumberCome.value,
      "message": messageController.text.trim()
    };

    final Map res = await ApiService.userreplyonticket(rawData);

    if (res["success"]) {
      resetVariable();

      await getChatMessageList();
      await scrollBottom();
    }
    isLoading1.value = false;
  }

  resetVariable() {
    messageController.clear();
  }

  @override
  void dispose() {
    super.dispose();
    isLoading1.close();
    messageList.close();
    ticketNumberCome.close();
    messageController.dispose();
    messageListScrollController.dispose();
  }

  // ----- scrooll bottom -------

  ScrollController messageListScrollController = ScrollController();

  Future<void> scrollBottom() async {
    await scrollBottomFun();
    await Future.delayed(Duration(milliseconds: 800));
    await scrollBottomFun();
  }

  Future<void> scrollBottomFun() async {
    if (messageListScrollController.hasClients) {
      final position = messageListScrollController.position.maxScrollExtent;
      messageListScrollController.animateTo(
        position,
        duration: Duration(seconds: 1),
        curve: Curves.easeOut,
      );
    }
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/utilities/image_utility.dart';

class ChallengerGroundController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late TabController tabController;

  var selectedTabIndex = 0; // Reactive variable to store the selected tab index

  final List<String> participantsAvatars = [
    ImageUtility.profileImage,
    ImageUtility.profileImage,
    ImageUtility.profileImage,
    ImageUtility.profileImage,
    ImageUtility.profileImage,
  ];
  final int totalParticipants = 20;
  @override
  void onInit() {
    tabController = TabController(length: 2, vsync: this);
    tabController.addListener(() {
      selectedTabIndex =
          tabController.index; // Update reactive variable on tab change
    });
    super.onInit();
  }

  @override
  void onClose() {
    tabController.dispose();
    super.onClose();
  }
}

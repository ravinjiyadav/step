import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/repository/staking_repository.dart';
import 'package:step_app/screens/drawer_menu/staking/model/staking_model.dart';

class StakingController extends GetxController {
  RxBool isLoading = false.obs;
  RxInt selectIndex = 1.obs;
  GlobalKey<FormState> formKey = GlobalKey();
  TextEditingController amountController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    getStakingApi();
  }

  Rx<StakingModel> stakingModel = StakingModel().obs;

  Future<void> getStakingApi() async {
    isLoading.value = true;
    final Map res = await StakingRepository.getStaking();
    StakingModel stakingModel = StakingModel();
    if (res["success"]) {
      stakingModel = StakingModel.fromJson(res["data"] ?? {});
      AppLogger.logD("stakingModel $stakingModel");
    }
    // this.stakingModel.value = stakingModel;
    isLoading.value = false;
  }
}

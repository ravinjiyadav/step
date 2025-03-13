import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/repository/staking_repository.dart';
import 'package:step_app/screens/drawer_menu/staking/model/staking_history_model.dart';
import 'package:step_app/screens/drawer_menu/staking/model/staking_model.dart';
import 'package:step_app/utilities/app_notifier.dart';

class StakingController extends GetxController {
  Rx<StakingModel> stakingModel = StakingModel().obs;
  RxList<History> historyList = <History>[].obs;

  RxBool termCondCheckBox = false.obs;

  RxBool isLoading = false.obs;
  RxBool isBtnLoading = false.obs;
  RxBool isHistoryLoading = false.obs;
  RxInt selectIndex = 1.obs;

  RxBool hasMore = true.obs;
  RxInt page = 1.obs;
  final int limit = 10;
  RxInt receivedAmount = 0.obs;
  // RxString balanceAvaliable = ''.obs;


void 
// --------- MAX BUTTON CLICK ---------------
  maxBtnClick(int value) {
    final vestingBalanceString = stakingModel.value.data?.vestingBalance ?? "0";

    // Parse string to double first, then convert to int
    final int finalVestingBalance =
        (double.tryParse(vestingBalanceString) ?? 0.0).toInt();

    receivedAmount.value = finalVestingBalance;

    AppLogger.logD("Received Amount Int: $finalVestingBalance");
  }

  GlobalKey<FormState> formKey = GlobalKey();
  TextEditingController amountController = TextEditingController();

  Future<void> getStakingListApi() async {
    isLoading.value = true;
    try {
      final Map res = await StakingRepository.getStakingPlanList();
      if (res["success"]) {
        stakingModel.value = StakingModel.fromJson(res);
        // balanceAvaliable.value = stakingModel.value.data?.vestingBalance ?? "0";
        update();
      } else {
        AppLogger.logD("API call failed: ${res['error']}");
        update();
      }
    } catch (e) {
      AppLogger.logD("Error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  ////
  Future<void> submitStakingApi(stakingPlanId) async {
    AppLogger.logD("Fetch Next 2");
    isBtnLoading.value = true;

    final Map<String, dynamic> rawData = {
      'amount': int.parse(amountController.text),
      'staking_plan_id': stakingPlanId
    };
    AppLogger.logD("rawData $rawData");
    try {
      final Map res = await StakingRepository.submitStaking(rawData);
      if (res["success"]) {
        getStakingListApi();
      } else {
        AppNotifier.showErrorSnackBar(message: res['msg']);
        AppLogger.logD("API call failed: ${res['error']}");
        // update();
      }
      isBtnLoading.value = false;
    } catch (e) {
      AppLogger.logD("Error: $e");
    } finally {
      isBtnLoading.value = false;
    }
  }

  ////////History Api

  Future<void> fetchStakingHistory() async {
    AppLogger.logD("has more ${hasMore.value}");

    if (isHistoryLoading.value || !hasMore.value) return;
    // AppLogger.logD("Fetch Next 2");
    isHistoryLoading.value = true;

    final Map<String, dynamic> rawData = {
      "page": page.value,
      "limit": limit,
    };

    try {
      await StakingRepository.stakingHistory(rawData).then((value) async {
        if (value.success == true) {
          List<History> history = value.data?.history ?? [];
          if (history.isEmpty) {
            hasMore.value = false; // No more posts to load
          } else {
            if (history.length < limit) {
              hasMore.value = false; // No more posts to load
            }
            historyList.addAll(history); // Add fetched posts to the list
            page.value++; // Increment the page for next fetch
          }
        } else {
          AppLogger.logD(value.msg ?? "");
        }
        isHistoryLoading.value = false;
      }).onError((error, stackTrace) async {
        AppLogger.logD(error.toString());
        isHistoryLoading.value = false;
      });
    } catch (e) {
      AppLogger.logD("Error: $e");
    } finally {
      isHistoryLoading.value = false;
    }
  }



  void resetData() {
    AppLogger.logD("Reset Data");
    isLoading.value = false; // Observable boolean
    hasMore.value = true; // Observable boolean
    page = 1.obs; // Observable page counter
    historyList.value = [];
    isHistoryLoading.value = false;
    amountController.text = "0";
  }
}

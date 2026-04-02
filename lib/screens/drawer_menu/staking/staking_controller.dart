import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/repository/staking_repository.dart';
import 'package:step_app/screens/drawer_menu/staking/model/staking_history_model.dart';
import 'package:step_app/screens/drawer_menu/staking/model/staking_model.dart';
import 'package:step_app/utilities/app_notifier.dart';
import '../../../networking/common_show_dialogs.dart';
import '../../../networking/repository/withdraw_wallet_repository.dart';
import '../wallet/controller/wallet_controller.dart';

class StakingController extends GetxController {
  Rx<StakingModel> stakingModel = StakingModel().obs;

  RxBool termCondCheckBox = false.obs;

  final ScrollController scrollController = ScrollController();

  RxBool isLoading = false.obs;
  RxBool isBtnLoading = false.obs;
  RxInt selectIndex = 1.obs;

  RxInt receivedAmount = 0.obs;

  GlobalKey<FormState> formKey = GlobalKey();
  TextEditingController amountController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    scrollController.addListener(() {
      if (scrollController.position.pixels ==
              scrollController.position.maxScrollExtent &&
          !isLoading.value) {
        fetchStakingHistory(); // Step History
      }
    });
  }

  Future<void> getStakingListApi() async {
    isLoading.value = true;
    try {
      final Map res = await StakingRepository.getStakingPlanList();
      if (res["success"]) {
        stakingModel.value = StakingModel.fromJson(res);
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
    isBtnLoading.value = true;

    final Map<String, dynamic> rawData = {
      //'amount': int.parse(amountController.text),
      'amount': amountController.text,
      'staking_plan_id': stakingPlanId
    };
    AppLogger.logD("rawData $rawData");
    try {
      final Map res = await StakingRepository.submitStaking(rawData);
      if (res["success"]) {
        AppNotifier.showSuccessSnackBar(message: res['msg']);

        resetScreen();
      } else {
        AppNotifier.showErrorSnackBar(message: res['msg']);
        AppLogger.logD("API call failed: ${res['error']}");
      }
      isBtnLoading.value = false;
    } catch (e) {
      AppLogger.logD("Error: $e");
    } finally {
      isBtnLoading.value = false;
    }
  }

  RxList<History> historyList = <History>[].obs;

  RxBool isLoadingHistory = false.obs;
  RxBool hasMore = true.obs;
  RxInt page = 1.obs;
  final int limit = 10;

  Future<void> fetchStakingHistory() async {
    if (isLoadingHistory.value || !hasMore.value) return;

    isLoadingHistory.value = true;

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
            if (history.length < 10) {
              hasMore.value = false; // No more posts to load
            }
            historyList.addAll(history); // Add fetched posts to the list
            page.value++; // Increment the page for next fetch
          }
        } else {
          AppLogger.logD(value.msg ?? "");
        }
        isLoadingHistory.value = false;
      }).onError((error, stackTrace) async {
        AppLogger.logD(error.toString());
        isLoadingHistory.value = false;
      });
    } catch (e) {
      AppLogger.logD("Error: $e");
    } finally {
      isLoadingHistory.value = false;
    }
  }


  Future<void> claimStackApi(History data) async {
    data.isClaimLoading.value = true;

    AppLogger.logD("Clicked");
    final Map<String, dynamic> rawData = {"stak_id": data.id};

    final Map res = await WithdrawWalletRepository.claimStackApi(
      rawData,
    );

    if (res["success"]) {
      AppNotifier.showSuccessSnackBar(message: res["msg"] ?? "");

      resetScreen();

      fetchStakingHistory();
    } else {
      showdialogApiError(res["msg"]);
    }

    data.isClaimLoading.value = false;
  }




  resetScreen() {
    isLoadingHistory = false.obs;
    hasMore = true.obs;
    page = 1.obs;
    historyList.clear();

    amountController.clear();

    stakingModel = StakingModel().obs;
    final WalletController walletController = Get.put(WalletController());

    getStakingListApi();
    fetchStakingHistory();
    walletController.refreshPage();
  }
}

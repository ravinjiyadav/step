import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/common_show_dialogs.dart';
import 'package:step_app/networking/repository/withdraw_wallet_repository.dart';
import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/wallet_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/transfer/model/business_wallet_detail_model.dart';
import 'package:step_app/screens/enums/wallet_withdrawal_type.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/const_funtions.dart';

import 'model/business_wallet_transfer_history_model.dart';

class TransferController extends GetxController {
  GlobalKey<FormState> formKey = GlobalKey();
  TextEditingController amountController = TextEditingController();
  RxBool termCondCheckBox = false.obs;

  RxBool isLoading = false.obs;

  Rx<BusinessDetails> businessWalletDetail = BusinessDetails().obs;

  TransferType? transferType;

  String coinName = "";

  @override
  void onInit() {
    super.onInit();

    transferType =
        (Get.arguments as TransferType?) ?? TransferType.businessCoinWallet;

    coinName =  transferType == TransferType.businessWallet ? "MNT" : AppStrings.coinName;

    getBusinessDetails();
    fetchTransferHistory();
  }

  String? balance;

  Future<void> getBusinessDetails() async {
    isLoading.value = true;

    try {

      Map<String, dynamic> req = {"wallet_id": transferType == TransferType.businessWallet ? 4 : 6};
      await WithdrawWalletRepository.businessWalletDetails(req)
          .then((value) async {
            if (value.success == true && value.data != null) {
              businessWalletDetail.value = value.data!;

              balance = transferType == TransferType.businessWallet
                  ? businessWalletDetail.value.businessWalletBalance
                  : businessWalletDetail.value.businessCoinBalance;
            } else {
              AppLogger.logD(value.msg ?? "");
            }
            isLoading.value = false;
          })
          .onError((error, stackTrace) async {
            AppLogger.logD(error.toString());
            isLoading.value = false;
          });
    } catch (e) {
      AppLogger.logD("Error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  RxBool isTransferBtnLoading = false.obs;

  Future<void> transferAmount() async {
    if (apiPeramDouble(amountController.text) >
        // apiPeramDouble(businessWalletDetail.value.businessWalletBalance)) {
        apiPeramDouble(balance)) {
      AppNotifier.showErrorSnackBar(
        message: AppStrings.toastInsufficientFundsInYourWallet,
      );
      return;
    }

    removeFocusTwo();
    isTransferBtnLoading.value = true;

    Map req = {
      "amount": amountController.text,
      "wallet_id": transferType == TransferType.businessWallet ? 4 : 6,
    };
    await WithdrawWalletRepository.transferAmount(req)
        .then((res) async {
          if (res["success"] == true) {
            AppNotifier.showSuccessSnackBar(message: res["msg"] ?? "");

            resetScreen();
          } else {
            showdialogApiError(res["msg"]);

            AppLogger.logD(res["msg"] ?? "");
          }
          isTransferBtnLoading.value = false;
        })
        .onError((error, stackTrace) async {
          AppNotifier.showErrorSnackBar(message: error.toString());

          AppLogger.logD(error.toString());
          isTransferBtnLoading.value = false;
        });
  }

  RxList<History> walletHistoryList = <History>[].obs;

  RxBool isLoadingHistory = false.obs;
  RxBool hasMore = true.obs;
  RxInt page = 1.obs;
  final int limit = 10;

  Future<void> fetchTransferHistory() async {
    AppLogger.logD("har more ${hasMore.value}");
    if (isLoadingHistory.value || !hasMore.value) return;

    AppLogger.logD("Fetch Next 2");
    isLoadingHistory.value = true;

    final Map<String, dynamic> rawData = {
      "page": page.value,
      "limit": limit,
      "wallet_id": transferType == TransferType.businessWallet ? 4 : 6,
    };

    try {
      await WithdrawWalletRepository.businessWalletTransferHistory(rawData)
          .then((value) async {
            if (value.success == true) {
              List<History> history = value.data?.history ?? [];
              if (history.isEmpty) {
                hasMore.value = false; // No more posts to load
              } else {
                if (history.length < 10) {
                  hasMore.value = false; // No more posts to load
                }
                walletHistoryList.addAll(
                  history,
                ); // Add fetched posts to the list
                page.value++; // Increment the page for next fetch
              }
            } else {
              AppLogger.logD(value.msg ?? "");
            }
            isLoadingHistory.value = false;
          })
          .onError((error, stackTrace) async {
            AppLogger.logD(error.toString());
            isLoadingHistory.value = false;
          });
    } catch (e) {
      AppLogger.logD("Error: $e");
    } finally {
      isLoadingHistory.value = false;
    }
  }

  onMaxClick() {
    amountController.text = apiPeramInt(balance ?? "").toString();
  }

  resetScreen() {
    isLoadingHistory = false.obs;
    hasMore = true.obs;
    page = 1.obs;
    walletHistoryList.clear();

    amountController.clear();

    businessWalletDetail = BusinessDetails().obs;
    final WalletController walletController = Get.find();
    getBusinessDetails();
    fetchTransferHistory();
    walletController.refreshPage();
  }
}

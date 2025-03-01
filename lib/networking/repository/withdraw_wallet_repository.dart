import 'dart:convert';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/screens/drawer_menu/wallet/model/step_wallet_history_model.dart';
import 'package:step_app/screens/drawer_menu/wallet/model/vesting_wallet_history_model.dart';
import 'package:step_app/screens/drawer_menu/wallet/vesting_transfer_amount/vesting_wallet_release_history_model.dart';
import 'package:step_app/screens/drawer_menu/withdraw/withdrawal_info_model.dart';

class WithdrawWalletRepository {
  ApiService networkCalls = ApiService();

  static Future<Map> walletStatistics() async {
    const String path = "/walletStatistics";
    return await ApiService.getRequest(path);
  }

  static Future<StepWalletHistoryModel> withdrawalWalletHistory(Map req) async {
    String path = "/withdrawalWallethistory";
    return await ApiService.postRequest(path, perms: req)
        .then((value) => StepWalletHistoryModel.fromJson(value));
  }

  static Future<VestingWalletHistoryModel> vestingWalletHistory(Map req) async {
    String path = "/vestingWalletHistory";
    return await ApiService.postRequest(path, perms: req)
        .then((value) => VestingWalletHistoryModel.fromJson(value));
  }

  static Future<WithdrawalWalletInfoModel> withdrawWalletInfo(int type) async {
    String path = "/withdrawWalletInfo/$type";
    return await ApiService.getRequest(path)
        .then((value) => WithdrawalWalletInfoModel.fromJson(value));
  }

  static Future<Map> stepWithdrawRequest(Map<String, dynamic> data) async {
    const String path = "/stepWithdrawRequest";
    return await ApiService.postRequest(path, perms: jsonEncode(data));
  }

  static Future<Map> referralWithdrawRequest(Map<String, dynamic> data) async {
    const String path = "/referralWithdrawRequest";
    return await ApiService.postRequest(path, perms: jsonEncode(data));
  }

  static Future<VestingWalletReleaseHistoryModel> vestingWalletReleaseHistory(
      Map req) async {
    String path = "/vestingWalletReleaseHistory";
    return await ApiService.postRequest(path, perms: req)
        .then((value) => VestingWalletReleaseHistoryModel.fromJson(value));
  }

}

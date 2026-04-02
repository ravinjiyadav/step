import 'dart:convert';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/screens/drawer_menu/wallet/credit/credit_history_model.dart';
import 'package:step_app/screens/drawer_menu/wallet/migrate/migration_info_model.dart';
import 'package:step_app/screens/drawer_menu/wallet/migrate_history/migration_history_model.dart';
import 'package:step_app/screens/drawer_menu/wallet/model/step_wallet_history_model.dart';
import 'package:step_app/screens/drawer_menu/wallet/model/vesting_wallet_history_model.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/send_coin/send_coin_info_model.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/transfer/model/business_wallet_detail_model.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/transfer/model/business_wallet_transfer_history_model.dart';
import 'package:step_app/screens/drawer_menu/wallet/vesting_transfer_amount/vesting_wallet_release_history_model.dart';
import 'package:step_app/screens/drawer_menu/withdraw/withdrawal_info_model.dart';
import '../api_end_point.dart';

class WithdrawWalletRepository {
  ApiService networkCalls = ApiService();

  static Future<Map> walletStatistics() async {
    const String path = ApiEndPoint.walletStatistics;
    return await ApiService.getRequest(path);
  }

  static Future<StepWalletHistoryModel> withdrawalWalletHistory(Map req) async {
    String path = ApiEndPoint.withdrawalWallethistory;
    return await ApiService.postRequest(
      path,
      perms: req,
    ).then((value) => StepWalletHistoryModel.fromJson(value));
  }

  static Future<VestingWalletHistoryModel> vestingWalletHistory(Map req) async {
    String path = ApiEndPoint.vestingWalletHistory;
    return await ApiService.postRequest(
      path,
      perms: req,
    ).then((value) => VestingWalletHistoryModel.fromJson(value));
  }

  static Future<WithdrawalWalletInfoModel> withdrawWalletInfo(int type) async {
    String path = "${ApiEndPoint.withdrawWalletInfo}$type";
    return await ApiService.getRequest(
      path,
    ).then((value) => WithdrawalWalletInfoModel.fromJson(value));
  }

  static Future<Map> stepCoinWithdrawRequest(Map<String, dynamic> data) async {
    String path = ApiEndPoint.stepcoinWithdrawRequest;
    return await ApiService.postRequest(path, perms: jsonEncode(data));
  }

  static Future<Map> businessCoinWithdrawRequest(
    Map<String, dynamic> data,
  ) async {
    String path = ApiEndPoint.businesscoinWithdrawRequest;
    return await ApiService.postRequest(path, perms: jsonEncode(data));
  }

  static Future<Map> nftCoinWithdrawRequest(Map<String, dynamic> data) async {
    String path = ApiEndPoint.nftCoinWithdrawRequest;
    return await ApiService.postRequest(path, perms: jsonEncode(data));
  }

  static Future<VestingWalletReleaseHistoryModel> vestingWalletReleaseHistory(
    Map req,
  ) async {
    String path = ApiEndPoint.vestingWalletReleaseHistory;
    return await ApiService.postRequest(
      path,
      perms: req,
    ).then((value) => VestingWalletReleaseHistoryModel.fromJson(value));
  }

  static Future<BusinessWalletDetailModel> businessWalletDetails(
    Map<String, dynamic> perms,
  ) async {
    String path = "/transfer";
    return await ApiService.getRequest(
      path,
      queryParameter: perms,
    ).then((value) => BusinessWalletDetailModel.fromJson(value));
  }

  static Future<Map> transferAmount(Map req) async {
    String path = "/businessTransfer";
    return await ApiService.postRequest(path, perms: req);
  }

  static Future<BusinessWalletTransferHistoryModel>
  businessWalletTransferHistory(Map req) async {
    String path = "/businessTransferHistory";
    return await ApiService.postRequest(
      path,
      perms: req,
    ).then((value) => BusinessWalletTransferHistoryModel.fromJson(value));
  }

  static Future<MigrationHistoryModel> migrationListById(
    Map<String, dynamic> req,
  ) async {
    String path = ApiEndPoint.migrationListById;
    return await ApiService.getRequest(
      path,
      queryParameter: req,
    ).then((value) => MigrationHistoryModel.fromJson(value));
  }

  static Future<MigrationInfoModel> migrationInfo() async {
    String path = ApiEndPoint.getMigrationInfo;
    return await ApiService.getRequest(
      path,
    ).then((value) => MigrationInfoModel.fromJson(value));
  }

  static Future<Map> migrateWallet(Map<String, dynamic> data) async {
    String path = ApiEndPoint.migrateWallet;
    return await ApiService.postRequest(path, perms: jsonEncode(data));
  }

  static Future<Map> claimMigrationAmount(Map<String, dynamic> data) async {
    String path = ApiEndPoint.claimMigrationAmount;
    return await ApiService.postRequest(path, perms: jsonEncode(data));
  }

  static Future<SendCoinInfoModel> transferCreditInfo(int type) async {
    String path = "${ApiEndPoint.transferCreditInfo}$type";
    return await ApiService.getRequest(
      path,
    ).then((value) => SendCoinInfoModel.fromJson(value));
  }

  static Future<Map> transferRequest(Map<String, dynamic> data) async {
    String path = ApiEndPoint.transferRequest;
    return await ApiService.postRequest(path, perms: jsonEncode(data));
  }


  static Future<Map> sendCreditTransferEmailOtp(Map<String, dynamic> data) async {
    String path = ApiEndPoint.sendCreditTransferEmailOtp;
    return await ApiService.postRequest(path, perms: jsonEncode(data));
  }


  static Future<Map> verifyCreditTransfer(Map<String, dynamic> data) async {
    String path = ApiEndPoint.verifyCreditTransfer;
    return await ApiService.postRequest(path, perms: jsonEncode(data));
  }

  static Future<Map> claimStackApi(Map<String, dynamic> data) async {
    String path = ApiEndPoint.stakingRelease;
    return await ApiService.postRequest(path, perms: jsonEncode(data));
  }



  // static Future<Map> creditHistory(Map<String, dynamic> data) async {
  //   String path = ApiEndPoint.transferCreditHistory;
  //   return await ApiService.postRequest(path, perms: jsonEncode(data));
  // }
  static Future<CreditHistoryModel>
  creditHistory(Map req) async {
    String path = 
    ApiEndPoint.transferCreditHistory;
    return await ApiService.postRequest(
      path,
      perms: req,
    ).then((value) => CreditHistoryModel.fromJson(value));
  }

  static Future<Map> cancelWithdraw(Map req) async {
    String path = ApiEndPoint.cancelWithdrawalRequest;
    return await ApiService.postRequest(
      path,
      perms: req,
    );
  }
}

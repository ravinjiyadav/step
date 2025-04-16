import 'package:step_app/networking/api_end_point.dart';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/screens/bottomNavigation/nft_box/nft_box_value_model.dart';
import 'package:step_app/screens/bottomNavigation/nft_box_detail/nft_box_detail_model.dart';
import 'package:step_app/screens/bottomNavigation/nft_box_history/nft_box_history_model.dart';
import 'package:step_app/screens/drawer_menu/stepRewardHistory/nft_box_reward/nft_box_reward_history_model.dart';
import 'package:step_app/screens/drawer_menu/subsciption/box_detail_model.dart';

class NftBoxRepository {
  ApiService networkCalls = ApiService();

  static Future<NftBoxValueModel> getBoxValue() async {
    String path = ApiEndPoint.boxValue;
    return await ApiService.getRequest(path)
        .then((value) => NftBoxValueModel.fromJson(value));
  }

  static Future<NftBoxDetailModel> getNFtBoxPurchasingDetails(
      String amount) async {
    String path = ApiEndPoint.boxPurchaseDetails + amount;
    return await ApiService.getRequest(path)
        .then((value) => NftBoxDetailModel.fromJson(value));
  }

  static Future<BoxDetailModel> getBoxDetails() async {
    String path = ApiEndPoint.boxDetails;
    return await ApiService.getRequest(path)
        .then((value) => BoxDetailModel.fromJson(value));
  }

  static Future<NftBoxHistoryModel> boxInvestmentHistory(Map req) async {
    String path = ApiEndPoint.boxInvestmentHistory;
    return await ApiService.postRequest(path, perms: req)
        .then((value) => NftBoxHistoryModel.fromJson(value));
  }

  static Future<NftBoxRewardHistoryModel> nftBoxRewardHistory(Map req) async {
    String path = ApiEndPoint.boxStepRewardHistory;
    return await ApiService.postRequest(path, perms: req)
        .then((value) => NftBoxRewardHistoryModel.fromJson(value));
  }


}

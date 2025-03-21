import 'package:step_app/networking/api_end_point.dart';
import 'package:step_app/networking/api_service.dart';
import 'package:step_app/screens/drawer_menu/staking/model/staking_history_model.dart';

class StakingRepository {
  ApiService networkCalls = ApiService();

  static Future<Map> getStakingPlanList() async {
    String path = ApiEndPoint.staking;
    return await ApiService.getRequest(path);
  }

  static Future<Map> submitStaking(Map req) async {
    String path = ApiEndPoint.submitStaking;
    return await ApiService.postRequest(path, perms: req);
  }

  static Future<StakingHistoryModel> stakingHistory(Map req) async {
    String path = ApiEndPoint.stakingHistory;
    return await ApiService.postRequest(path, perms: req)
        .then((value) => StakingHistoryModel.fromJson(value));
  }
}

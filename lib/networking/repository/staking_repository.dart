import 'package:step_app/networking/api_end_point.dart';
import 'package:step_app/networking/api_service.dart';

class StakingRepository {
  ApiService networkCalls = ApiService();

  // static Future<StakingModel> getStaking() async {
  //   String path = ApiEndPoint.staking;
  //   return await ApiService.getRequest(path)
  //       .then((value) => StakingModel.fromJson(value));
  // }

  static Future<Map> getStaking() async {
    String path = ApiEndPoint.staking;
    return await ApiService.getRequest(path);
  }
}

import 'package:get/get.dart';
import 'package:step_app/models/user_forecast_model.dart';
import 'package:step_app/networking/network_calls.dart';

class ForecastController extends GetxController {
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    userforecast();
  }

  Rx<UserforeCastModel> userforecastModel = UserforeCastModel().obs;

  Future<void> userforecast() async {
    isLoading.value = true;
    UserforeCastModel userforecastModel = UserforeCastModel();

    final Map res = await NetworkCalls.userforecast();
    if (res["success"]) {
      userforecastModel = UserforeCastModel.fromMap(res["data"] ?? {});
      // userProfileData = UserProfileModel.fromMap(res["data"] ?? {});
    }
    this.userforecastModel.value = userforecastModel;
    isLoading.value = false;
  }
}

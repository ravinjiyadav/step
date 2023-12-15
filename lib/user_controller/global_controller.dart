import 'package:get/get.dart';
import 'package:step_app/networking/network_calls.dart';
import 'package:step_app/utilities/const_funtions.dart';

class GlobalController extends GetxController {
  Future<double> getUserBalance() async {
    final Map res = await NetworkCalls.userprofile();
    if (res["success"]) {
      return getDoubleFromString(res["data"]["main_balance"] ?? "0");
    }

    return 0.0;
  }

}

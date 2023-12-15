import 'package:get/get.dart';
import 'package:step_app/models/country_model.dart';
import 'package:step_app/networking/network_calls.dart';
import 'package:step_app/networking/uitil_function.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/user_controller/user_controller.dart';
import 'package:step_app/utilities/common_method.dart';

class SelectCountryController extends GetxController {
  RxBool isLoading = false.obs;

  RxInt selectedCountyId = 0.obs;

  @override
  void onInit() {
    super.onInit();
    getCountryListApi();
  }

  RxList<CountryModel> countryList = <CountryModel>[].obs;
  Future<void> getCountryListApi() async {
    isLoading.value = true;

    final Map res = await NetworkCalls.getcountrylist();

    List<CountryModel> countryList = <CountryModel>[];

    if (res["success"]) {
      final List data = res["data"] ?? [];

      for (Map d in data) {
        countryList.add(CountryModel.fromMap(d));
      }
    }

    this.countryList.assignAll(countryList);

    isLoading.value = false;
  }

  Future<void> continueBtnClick() async {
    if (selectedCountyId.value == 0) {
      CommonMethod.showSuccessToast(
          msg: "Please Select Country", isSuccess: false);
      return;
    }

    final Map res = await NetworkCalls.updatecountry(selectedCountyId.value);

    if (res["success"]) {
      CommonMethod.showSuccessToast(msg: res["msg"] ?? "");
      UserController userController = Get.find();
      userController.updateSelectedCountryData(selectedCountyId.value);

      // Routes.bottomBarScreen();
    } else {
      showdialogApiError(res["msg"]);
    }
    isLoading.value = false;
  }

  @override
  void dispose() {
    super.dispose();
    isLoading.close();
    selectedCountyId.close();
    countryList.close();
  }
}

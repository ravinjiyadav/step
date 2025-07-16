// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:step_app/models/country_state_city_model.dart';
// import 'package:step_app/networking/api_service.dart';

// class CountryStateCityController extends GetxController {
//   RxInt countryIdforcheck = 0.obs;
//   RxInt stateIdforcheck = 0.obs;
//    RxString countryEmoji = ''.obs;

//   final GlobalKey countryGlobalKey = GlobalKey();
//   final GlobalKey stateGlobalKey = GlobalKey();
//   final GlobalKey cityGlobalKey = GlobalKey();



//   final TextEditingController countryController = TextEditingController();
//   final TextEditingController stateController = TextEditingController();
//   final TextEditingController cityController = TextEditingController();

//   RxList<CountryModelDataList> countryList = <CountryModelDataList>[].obs;
//   RxList<CountryModelDataList> stateList = <CountryModelDataList>[].obs;
//   RxList<CountryModelDataList> cityList = <CountryModelDataList>[].obs;

//   RxInt selectCityId = 0.obs;
//   RxInt selectCountryId = 0.obs;
//   RxInt selectStateId = 0.obs;

//   Future<void> getUserCountryList() async {
//     final Map res = await ApiService.getUserCountryList();

//     List<CountryModelDataList> countryList = <CountryModelDataList>[];

//     if (res["success"]) {
//       final List data = res["data"] ?? [];

//       for (Map d in data) {
//         countryList.add(CountryModelDataList.fromJson(d));
//       }
//     }

//     this.countryList.assignAll(countryList);
//   }

//   Future<void> getStateListApi(id) async {
//     final Map res = await ApiService.getuserStateList(id);

//     List<CountryModelDataList> stateList = <CountryModelDataList>[];

//     if (res["success"]) {
//       final List data = res["data"] ?? [];

//       for (Map d in data) {
//         stateList.add(CountryModelDataList.fromJson(d));
//       }
//     }

//     this.stateList.assignAll(stateList);
//   }

//   Future<void> getCityListApi(id) async {
//     final Map res = await ApiService.getCityList(id);

//     List<CountryModelDataList> cityList = <CountryModelDataList>[];

//     if (res["success"]) {
//       final List data = res["data"] ?? [];

//       for (Map d in data) {
//         cityList.add(CountryModelDataList.fromJson(d));
//       }
//     }

//     this.cityList.assignAll(cityList);
//   }
// }

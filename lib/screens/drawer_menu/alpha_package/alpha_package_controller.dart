// import 'package:get/get.dart';
// import 'package:step_app/models/nftpackage_model.dart';
// import 'package:step_app/networking/api_service.dart';

// class AlphaPackageController extends GetxController {
//   RxBool isLoading = false.obs;

//   @override
//   void onInit() {
//     super.onInit();
//     int id = Get.arguments?["id"];
//     getAlphaPackageListApi(id);
//   }

//   RxList<NftPackageModel> alphaPackageList = <NftPackageModel>[].obs;

//   Future<void> getAlphaPackageListApi(int id) async {
//     isLoading.value = true;

//     Map req = {"renewedFor": id};
//     final Map res = await ApiService.getAlphaPackage(req);

//     List<NftPackageModel> alphaPackageList = <NftPackageModel>[];

//     if (res["success"]) {
//       final List data = res["data"] ?? [];

//       for (Map d in data) {
//         alphaPackageList.add(NftPackageModel.fromMap(d));
//       }
//     }

//     this.alphaPackageList.assignAll(alphaPackageList);

//     isLoading.value = false;
//   }

//   @override
//   void dispose() {
//     super.dispose();
//     isLoading.close();
//     alphaPackageList.close();
//   }
// }

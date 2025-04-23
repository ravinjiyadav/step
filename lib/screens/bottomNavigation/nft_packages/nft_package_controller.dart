// import 'package:get/get.dart';
// import 'package:step_app/models/nftpackage_model.dart';
// import 'package:step_app/networking/api_service.dart';

// class NftPackagesController extends GetxController {
//   RxBool isLoading = false.obs;
//   RxInt tabCurrentIndex = 0.obs;

//   refreshPage() async {
//     await getNftPackageListApi();
//   }

//   RxList<NftPackageModel> packageListBasic = <NftPackageModel>[].obs;

//   RxList<NftPackageModel> packageListAlpha = <NftPackageModel>[].obs;

//   Future<void> getNftPackageListApi() async {
//     isLoading.value = true;

//     final Map res = await ApiService.displayallsubscriptionplanforuser();

//     List<NftPackageModel> packageListBasic = <NftPackageModel>[];
//     List<NftPackageModel> alphaPlan = <NftPackageModel>[];

//     if (res["success"]) {
//       final List data = res["data"] ?? [];

//       for (Map d in data) {
//         packageListBasic.add(NftPackageModel.fromMap(d));
//       }

//       final List alphaData = res["alphaData"] ?? [];

//       for (Map d in alphaData) {
//         alphaPlan.add(NftPackageModel.fromMap(d));
//       }
//     }

//     this.packageListBasic.assignAll(packageListBasic);

//     packageListAlpha.assignAll(alphaPlan);

//     isLoading.value = false;
//   }

//   @override
//   void dispose() {
//     super.dispose();
//     isLoading.close();
//     tabCurrentIndex.close();
//     packageListBasic.close();
//     //  packageListLimitedEdition.close();
//   }
// }

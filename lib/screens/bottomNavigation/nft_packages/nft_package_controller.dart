import 'package:get/get.dart';
import 'package:step_app/models/nftpackage_model.dart';
import 'package:step_app/networking/network_calls.dart';

class NftPackagesController extends GetxController {
  RxBool isLoading = false.obs;
  RxInt tabCurrentIndex = 0.obs;

  // @override
  // void onInit() {
  //   super.onInit();
  //   getNftPackageListApi();
  // }

  refreshPage() async {
    await getNftPackageListApi();
  }

  RxList<NftPackageModel> packageListBasic = <NftPackageModel>[].obs;
//  RxList<NftPackageModel> packageListLimitedEdition = <NftPackageModel>[].obs;
  Future<void> getNftPackageListApi() async {
    isLoading.value = true;

    final Map res = await NetworkCalls.displayallsubscriptionplanforuser();

    List<NftPackageModel> packageListBasic = <NftPackageModel>[];
    List<NftPackageModel> packageListLimitedEdition = <NftPackageModel>[];

    if (res["success"]) {
      final List data = res["data"] ?? [];

      for (Map d in data) {

        packageListBasic.add(NftPackageModel.fromMap(d));

        // int editionTypeId = d['editionTypeId'] ?? 0;
        // if (editionTypeId == 1) {
        //   packageListBasic.add(NftPackageModel.fromMap(d));
        // } else if (editionTypeId == 2) {
        //   packageListLimitedEdition.add(NftPackageModel.fromMap(d));
        // }
      }
    }

    this.packageListBasic.assignAll(packageListBasic);
   // this.packageListLimitedEdition.assignAll(packageListLimitedEdition);

    isLoading.value = false;
  }

  @override
  void dispose() {
    super.dispose();
    isLoading.close();
    tabCurrentIndex.close();
    packageListBasic.close();
  //  packageListLimitedEdition.close();
  }
}

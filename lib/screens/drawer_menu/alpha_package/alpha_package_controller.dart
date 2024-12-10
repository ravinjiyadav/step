import 'package:get/get.dart';
import 'package:step_app/models/nftpackage_model.dart';
import 'package:step_app/networking/network_calls.dart';

class AlphaPackageController extends GetxController {
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    getAlphaPackageListApi();
  }

  refreshPage() async {
    await getAlphaPackageListApi();
  }

  RxList<NftPackageModel> alphaPackageList = <NftPackageModel>[].obs;
  // RxList<NftPackageModel> alphaPackageList = <NftPackageModel>[].obs;
  Future<void> getAlphaPackageListApi() async {
    isLoading.value = true;

    final Map res = await NetworkCalls.displayallsubscriptionplanforuser();

    List<NftPackageModel> alphaPackageList = <NftPackageModel>[];

    if (res["success"]) {
      final List data = res["data"] ?? [];

      for (Map d in data) {
        int editionTypeId = d['editionTypeId'] ?? 0;
        if (editionTypeId == 3) {
          alphaPackageList.add(NftPackageModel.fromMap(d));
        }
      }
    }

    this.alphaPackageList.assignAll(alphaPackageList);
    // this.packageListLimitedEdition.assignAll(packageListLimitedEdition);

    isLoading.value = false;
  }

  @override
  void dispose() {
    super.dispose();
    isLoading.close();
    alphaPackageList.close();
    // packageListLimitedEdition.close();
  }
}

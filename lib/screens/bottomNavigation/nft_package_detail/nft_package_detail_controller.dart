import 'package:get/get.dart';
import 'package:step_app/models/nft_package_detail_model.dart';
import 'package:step_app/networking/network_calls.dart';

class NFTDetailController extends GetxController {
  RxBool isLoading = false.obs;
  RxInt idCome = 0.obs;

  @override
  void onInit() {
    super.onInit();
    idCome.value = Get.arguments["id"] ?? 0;
    getNftPackageDetailApi();
  }

  Rx<NftPackageDetailModel> packageData = NftPackageDetailModel().obs;
  RxList<NftPackageHistoryModel> packageHistoryList =
      <NftPackageHistoryModel>[].obs;

  Future<void> getNftPackageDetailApi() async {
    isLoading.value = true;

    final Map res = await NetworkCalls.nftPackageDetail(idCome.value);

    List<NftPackageHistoryModel> packageHistoryList =
        <NftPackageHistoryModel>[];

    if (res["success"]) {
      packageData.value =
          NftPackageDetailModel.fromMap(res["data"]["nftdetail"] ?? {});

      final List data = res["data"]["history"] ?? [];
      for (Map d in data) {
        packageHistoryList.add(NftPackageHistoryModel.fromMap(d));
      }
    } else {
      packageData.value = NftPackageDetailModel();
    }

    this.packageHistoryList.assignAll(packageHistoryList);
    isLoading.value = false;
  }
}

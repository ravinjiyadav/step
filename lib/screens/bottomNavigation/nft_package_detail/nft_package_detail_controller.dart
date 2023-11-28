import 'package:get/get.dart';
import 'package:step_app/models/nft_package_detail_model.dart';
import 'package:step_app/models/nftpackage_model.dart';
import 'package:step_app/networking/network_calls.dart';
import 'package:step_app/screens/bottomNavigation/nft_packages/nft_package_controller.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart';

class NFTDetailController extends GetxController {
  RxBool isLoading = false.obs;
  Rx<NftPackageModel> nftPackageModelCome = NftPackageModel().obs;

  @override
  void onInit() {
    super.onInit();
    nftPackageModelCome.value =
        Get.arguments["nftPackageModel"] ?? NftPackageModel();
    getNftPackageDetailApi();
  }

  Rx<NftPackageDetailModel> packageData = NftPackageDetailModel().obs;
  RxList<NftPackageHistoryModel> packageHistoryList =
      <NftPackageHistoryModel>[].obs;

  Future<void> getNftPackageDetailApi() async {
    isLoading.value = true;

    final Map res =
        await NetworkCalls.nftPackageDetail(nftPackageModelCome.value.id);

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

  Future<void> buyBtnClick() async {
    if (nftPackageModelCome.value.purchased) {
      CommonMethod.showSuccessToast(msg: "Already Purchesh");
      return;
    }

    double mailBalance = await getUserBalance();

    if (mailBalance < getDoubleFromString(packageData.value.price)) {
      // low balance dialog deposit redirect
      //
      CommonMethod.showSuccessToast(msg: "you have insufficient balance");
      return;
    }
    isLoading.value = true;
    final Map res =
        await NetworkCalls.buyNftPackage(nftPackageModelCome.value.id);
    if (res["success"]) {
      CommonMethod.showSuccessToast(msg: res['msg']);
      final NftPackagesController nftPackagesController = Get.find();
      Get.back();
      await nftPackagesController.refreshPage();
    } else {
      CommonMethod.showSuccessToast(msg: res['msg']);
    }
  }

  Future<double> getUserBalance() async {
    final Map res = await NetworkCalls.userprofile();
    if (res["success"]) {
      return getDoubleFromString(res["data"]["main_balance"] ?? "0");
    }

    return 0.0;
  }
}

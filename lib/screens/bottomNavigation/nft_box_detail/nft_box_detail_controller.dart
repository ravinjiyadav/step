import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/repository/nft_box_repository.dart';

import 'nft_box_detail_model.dart';

class NftBoxDetailController extends GetxController {
  RxBool unSelectCard = false.obs;

  int amount = 0;

  @override
  void onInit() {
    super.onInit();

    if (Get.arguments != null && Get.arguments?["amount"] != null) {
      amount = Get.arguments?["amount"];
    }

    AppLogger.logD("Amount is $amount");

    getNftBoxDetails();
  }

  RxBool isLoading = false.obs;

  Rx<NftDetailsData> nftDetails = NftDetailsData().obs;

  Future<void> getNftBoxDetails() async {
    isLoading.value = true;

    try {
      await NftBoxRepository.getNFtBoxDetails(amount.toString())
          .then((value) async {
        if (value.success == true && value.data != null) {
          nftDetails.value = value.data!;
        } else {
          AppLogger.logD(value.msg ?? "");
        }
        isLoading.value = false;
      }).onError((error, stackTrace) async {
        AppLogger.logD(error.toString());
        isLoading.value = false;
      });
    } catch (e) {
      AppLogger.logD("Error: $e");
    } finally {
      isLoading.value = false;
    }
  }
}

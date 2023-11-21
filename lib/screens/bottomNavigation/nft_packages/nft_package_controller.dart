import 'package:get/get.dart';

class NftPackagesController extends GetxController {
  RxBool isLoading = false.obs;
  RxInt tabCurrentIndex = 0.obs;

  RxList packageList = [1, 2].obs;
}

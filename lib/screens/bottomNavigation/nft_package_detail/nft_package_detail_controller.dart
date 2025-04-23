// import 'package:get/get.dart';
// import 'package:step_app/logger/app_logger.dart';
// import 'package:step_app/models/nft_package_detail_model.dart';
// import 'package:step_app/models/nftpackage_model.dart';
// import 'package:step_app/networking/api_end_point.dart';
// import 'package:step_app/networking/api_service.dart';
// import 'package:step_app/user_controller/crypto_controller.dart';
// import 'package:step_app/user_controller/encrypt_hash.dart';
// import 'package:step_app/user_controller/user_controller.dart';
// import 'package:step_app/utilities/app_notifier.dart';
// import 'package:step_app/utilities/app_strings.dart';
// import 'package:step_app/utilities/const_funtions.dart';
// import 'package:step_app/utilities/enum.dart';
// import '../../../networking/common_show_dialogs.dart';

// class NFTDetailController extends GetxController {
//   RxBool isLoading = false.obs;
//   RxBool isLoading1 = false.obs;
//   Rx<NftPackageModel> nftPackageModelCome = NftPackageModel().obs;

//   RxBool termCondCheckBox = false.obs;

//   @override
//   void onInit() {
//     super.onInit();
//     nftPackageModelCome.value =
//         Get.arguments["nftPackageModel"] ?? NftPackageModel();
//     getNftPackageDetailApi();
//   }

//   Rx<NftPackageDetailModel> packageData = NftPackageDetailModel().obs;
//   RxList<NftPackageHistoryModel> packageHistoryList =
//       <NftPackageHistoryModel>[].obs;

//   Future<void> getNftPackageDetailApi() async {
//     isLoading.value = true;

//     final Map res =
//         await ApiService.nftPackageDetail(nftPackageModelCome.value.id);

//     List<NftPackageHistoryModel> packageHistoryList =
//         <NftPackageHistoryModel>[];

//     if (res["success"]) {
//       packageData.value =
//           NftPackageDetailModel.fromMap(res["data"]["nftdetail"] ?? {});

//       //  termCondCheckBox.value = nftPackageModelCome.value.purchased;
//       termCondCheckBox.value = packageData.value.tncchecked;

//       final List data = res["data"]["history"] ?? [];
//       for (Map d in data) {
//         packageHistoryList.add(NftPackageHistoryModel.fromMap(d));
//       }
//     } else {
//       packageData.value = NftPackageDetailModel();
//     }

//     this.packageHistoryList.assignAll(packageHistoryList);
//     isLoading.value = false;
//   }

//   Future<void> buyBtnClick() async {
//     int renewedId = Get.arguments?["id"] ?? 0;

//     AppLogger.logD("renewedId is $renewedId");
//     if (nftPackageModelCome.value.purchased) {
//       // CommonMethod.showSuccessToast(msg: "Already Purchased");
//       AppNotifier.showSuccessSnackBar(message: AppStrings.toastAlreadyPurchased);
//       return;
//     }

//     bool result2 = await showdialogDeleteAccount2("confirmation",
//         "Confirming the purchase of this plan?", DialogType.buyNowConfirm);
//     if (result2 == false) return;

// // ----- link ------
//     isLoading1.value = true;
//     final UserController userController = Get.find();

//     // bool isMetamaskLogin = await userController.isMetamaskLoginGet();
//     //String buyRowPerm = '{"id":${userController.userData.value.userId},"email":"${userController.userData.value.email}","bnb_address":"${userController.userData.value.bnbAddress}","authToken":"${userController.userData.value.jwtToken}"}&nftDetailId=${nftPackageModelCome.value.id}';
//     String buyRowPerm =
//         '{"id":${userController.userData.value.userId},"email":"${userController.userData.value.email}","bnb_address":"${userController.userData.value.bnbAddress}","authToken":"${userController.userData.value.jwtToken}"}&nftDetailId=${nftPackageModelCome.value.id}&renewedId=$renewedId';

//     // String depositUrl =
//     //     '${DioAPI.buyNowNftBaseUrlMetamask}';

//     String base64Encoded = base64StringEncode(buyRowPerm);
//     // String buyUrl =
//     //     '${isMetamaskLogin ? DioAPI.buyNowNftBaseUrlMetamask : DioAPI.buyNowNftBaseUrlTrustWallet}$base64Encoded';
//     String buyUrl = '${ApiEndPoint.buyNowNftBaseUrlMetamask}$base64Encoded';
//     AppLogger.logD("Url is   $buyUrl");
//     // printDebugCustom('buyUrl--->$buyUrl');
//     launchUrlMetamask(buyUrl);
//     isLoading1.value = false;
// // -----  ------
//     // String depositUrl =
//     //     '${DioAPI.buyNowNftBaseUrlMetamask}{"id":${userController.userData.value.userId},"email":"${userController.userData.value.email}","bnb_address":"${userController.userData.value.bnbAddress}","authToken":"${userController.userData.value.jwtToken}"}&nftDetailId=${nftPackageModelCome.value.id}';

//     // launchUrlMetamask(depositUrl);
//     // isLoading1.value = false;
//   }

//   RxBool isLoadingMeta = false.obs;

//   Future<void> connectWalletBtnClick() async {
//     //  ---- metamask ------

//     isLoadingMeta.value = true;
//     final CryptoController cryptoPaymentController = Get.find();
//     String? metamaskAddress =
//         await cryptoPaymentController.metamaskConnect(isLoadingMeta);

//     if (metamaskAddress == null) {
//       // CommonMethod.showSuccessToast(msg: "Please Re-connect", isSuccess: false);
//       AppNotifier.showErrorSnackBar(message:AppStrings.toastPleaseReconnect);
//       isLoadingMeta.value = false;
//       //  Get.back();
//       return;
//     }

//     String encryptedHash =
//         encryptAESCryptoJS(metamaskAddress, ApiEndPoint.encryptHashKey);

//     isLoadingMeta.value = true;
//     // final Map<String, dynamic> rawData = {"hash": encryptedHash};
//     final Map<String, dynamic> rawData = {"bnb_address": metamaskAddress};

//     AppLogger.logD("Wallet address is $metamaskAddress");
//     AppLogger.logD("Wallet address encryptedHash $encryptedHash");

//     final Map res = await ApiService.addressUpdate(rawData);

//     if (res["success"]) {
//       // CommonMethod.showSuccessToast(msg: res["msg"] ?? "");
//       AppNotifier.showSuccessSnackBar(message: res["msg"] ?? "");
//       final UserController userController = Get.find();
//       await userController.setOnConnectWallet(metamaskAddress);
//     } else {
//       // user not register

//       showdialogApiError(res["msg"] ?? "");
//     }

//     AppLogger.logD("Step last");
//     isLoadingMeta.value = false;
//   }

//   Future<bool> checkTerCondition() async {
//     if (termCondCheckBox.value == false) {
//       // CommonMethod.showSuccessToast(
//       //     msg: "Please check terms & conditions before moving further", isSuccess: false);
//       AppNotifier.showErrorSnackBar(
//           message: AppStrings.toastPleaseCheckTermsConditionsBeforeMovingFurther);
//       return true;
//     }
//     return false;
//   }
// }

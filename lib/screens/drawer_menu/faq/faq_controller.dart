// import 'package:get/get.dart';
// import 'package:step_app/models/faq_model.dart';
// import 'package:step_app/networking/api_service.dart';

// class FaqController extends GetxController {
//   RxBool isLoading = false.obs;

//   @override
//   void onInit() {
//     super.onInit();
//     getFaqListApi();
//   }

//   RxList<FaqModel> faqList = <FaqModel>[].obs;

//   Future<void> getFaqListApi() async {
//     isLoading.value = true;

//     final Map res = await ApiService.getFAQslist();

//     List<FaqModel> faqList = <FaqModel>[];

//     if (res["success"]) {
//       final List data = res["data"] ?? [];
//       for (Map d in data) {
//         faqList.add(FaqModel.fromMap(d));
//       }
//     }

//     this.faqList.assignAll(faqList);
//     isLoading.value = false;
//   }
// }

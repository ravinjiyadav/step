// ignore_for_file: unnecessary_brace_in_string_interps

import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/common_show_dialogs.dart';
import 'package:step_app/networking/api_service.dart';

import 'loyalty_program_detail_model.dart';

class LoyaltyProgramDetailController extends GetxController {
  RxBool isLoading = false.obs;
  RxBool isLoadingMore = false.obs;

  @override
  void onInit() {
    super.onInit();
    getLoyaltyBonusDetailsApi();
  }

  RxList<Rows> loyaltyProgramDetailModel = <Rows>[].obs;
  RxInt currentPage = 1.obs;
  RxInt totalPages = 1.obs; // Track total pages
  RxBool hasMoreData = true.obs; // To check if more data is available

  Future<void> getLoyaltyBonusDetailsApi({bool isLoadMore = false}) async {
    AppLogger.logD("hasMoreData.value is ${hasMoreData.value}");
    if (isLoadingMore.value ||
        (!hasMoreData.value || currentPage.value > totalPages.value)) {
      return;
    }

    if (isLoadMore) {
      AppLogger.logD("Loading more value set tr");
      isLoadingMore.value = true;
    } else {
      isLoading.value = true;
    }

    try {
      // Simulate loading time
      //  await Future.delayed(Duration(seconds: 2));

      String date = Get.arguments["date"] ?? "";
      AppLogger.logD("date is ${date}");
      var response = await ApiService.getLoyaltyBonusDetails(perms: {
       // "date": "2024-09-10T18:30:00.000Z",
        "date": date,
        "limit": 10,
        "page": currentPage.value
      });

      if (response.success == true) {
        List<Rows> newList = response.data?.rows?.toList() ?? [];
        totalPages.value = response.data?.totalPages ?? 1;

        if (newList.isEmpty) {
          hasMoreData.value = false; // No more data
        } else {
          loyaltyProgramDetailModel.addAll(newList); // Append new data
          currentPage.value++; // Increment for the next page
        }
      } else {
        showdialogApiError(response.msg ?? "Failed to load data");
      }
    } catch (error) {
      showdialogApiError(error.toString());
    }

    if (isLoadMore) {
      AppLogger.logD("Loading more end");
      isLoadingMore.value = false;
    } else {
      isLoading.value = false;
    }
  }

// Future<void> getLoyaltyBonusDetailsApi({bool isLoadMore = false}) async {
//   if (isLoadMore &&
//       (!hasMoreData.value || currentPage.value > totalPages.value)) {
//     return; // Stop if no more pages or we have reached the last page
//   }
//
//   if (isLoadMore == true) {
//     hasMoreData.value = true; // Indicate loading more data
//     AppLogger.logD("Loading more");
//   } else {
//     isLoading.value = true; // Indicate initial data loading
//   }
//
//   await Future.delayed(Duration(seconds: 2));
//
//   await NetworkCalls.getLoyaltyBonusDetails(perms: {
//     "date": "2024-09-10T18:30:00.000Z",
//     "limit": 5,
//     "page": currentPage.value
//   }).then((value) {
//     if (value.success == true) {
//       List<Rows> list = value.data?.rows?.toList() ?? [];
//
//       totalPages.value = value.data?.totalPages ?? 1;
//
//       if (list.isEmpty) {
//         hasMoreData.value = false; // No more data available
//       } else {
//         loyaltyProgramDetailModel.addAll(list); // Append new data to list
//         currentPage.value++; // Increment page number for next load
//       }
//     } else {
//       showdialogApiError(value.msg ?? "");
//     }
//   }).onError((error, stackTrace) {
//     showdialogApiError(error.toString());
//   });
//
//   isLoading.value = false; // Finished initial loading
// }
}

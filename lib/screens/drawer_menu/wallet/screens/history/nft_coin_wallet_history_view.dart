import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/nft_coin_wallet_history_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/model/step_wallet_history_model.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/history/step_referral_widget.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/widgets/no_data_found.dart';

import '../../../../../logger/app_logger.dart';

class NFTCoinWalletHistoryView extends StatefulWidget {
  const NFTCoinWalletHistoryView({super.key});

  @override
  State<NFTCoinWalletHistoryView> createState() =>
      _NFTCoinWalletHistoryViewState();
}

class _NFTCoinWalletHistoryViewState extends State<NFTCoinWalletHistoryView> {
  NFTCoinWalletHistoryController controller = Get.find();

  @override
  void initState() {
    super.initState();
    controller.fetchNFTCoinHistory();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value && controller.walletHistoryList.isEmpty) {
        return SizedBox(height: 200, child: circleProgressIndCustom());
      }

      if (!controller.isLoading.value && controller.walletHistoryList.isEmpty) {
        return noDataFound(topPadding: 20.h);
      }

      return ListView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        padding: EdgeInsets.only(bottom: 25.h),

        itemCount:
        controller.walletHistoryList.length +
            (controller.hasMore.value ? 1 : 0),
        itemBuilder: (context, index) {
          if (index == controller.walletHistoryList.length &&
              controller.walletHistoryList.isNotEmpty) {
            return SizedBox(height: 200, child: circleProgressIndCustom());
          }

          History data = controller.walletHistoryList[index];

          return StepReferralWidget(data: data,coinName: AppStrings.coinName,


            onCancel: (){

              AppLogger.logD("Cancel call from NFT coin");
            },
          );
        },
      );
    });
  }

  @override
  void dispose() {
    super.dispose();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.resetData();
    });
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/wallet/controller/step_wallet_history_controller.dart';
import 'package:step_app/screens/drawer_menu/wallet/model/step_wallet_history_model.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/history/referral_wallet_history_screen.dart';
import 'package:step_app/screens/drawer_menu/wallet/screens/history/step_referral_widget.dart';
import 'package:step_app/widgets/no_data_found.dart';

class StepWalletHistoryScreen extends StatefulWidget {
  const StepWalletHistoryScreen({super.key});

  @override
  State<StepWalletHistoryScreen> createState() =>
      _StepWalletHistoryScreenState();
}

class _StepWalletHistoryScreenState extends State<StepWalletHistoryScreen> {
  StepWalletHistoryController controller = Get.find();

  @override
  void initState() {
    super.initState();
    controller.fetchWithdrawHistory();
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

          return StepReferralWidget(data: data,i: index,);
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

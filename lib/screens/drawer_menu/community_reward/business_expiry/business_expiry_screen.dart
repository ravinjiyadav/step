import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/models/matching_bonus_model.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'business_expiry_controller.dart';
import 'business_list.dart';

class BusinessExpiryScreen extends StatefulWidget {
  const BusinessExpiryScreen({super.key});

  @override
  State<BusinessExpiryScreen> createState() => _BusinessExpiryScreenState();
}

class _BusinessExpiryScreenState extends State<BusinessExpiryScreen> {
  MatchingBonusNodeModel matchingBonusNodeModel = MatchingBonusNodeModel();

  BusinessExpiryController controller = Get.find();

  @override
  void initState() {
    super.initState();
    if (Get.arguments != null &&
        Get.arguments?["matchingBonusNodeModel"] != null) {
      matchingBonusNodeModel = Get.arguments?["matchingBonusNodeModel"];
    }
    controller.fetchBusinessList(
        nodeId: matchingBonusNodeModel.id,
        balance: matchingBonusNodeModel.remainingBalance);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appbarOnlyTitleCenter("Business Details", isBackBtnShow: true),
      body: RefreshIndicator(
        onRefresh: () async {
          AppLogger.logD("Pull to refresh call");
          await controller.fetchBusinessList(
              nodeId: matchingBonusNodeModel.id,
              balance: matchingBonusNodeModel.remainingBalance);
        },
        child: SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(),
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Total Business : ",
                        style: StyleUtility.soraRegularFFFFFTextStyle
                            .copyWith(fontSize: 14.sp),
                      ),
                      Text(
                        "${matchingBonusNodeModel.totalBusiness} ${AppStrings.usdt}",
                        style: StyleUtility.soraRegularFFFFFTextStyle
                            .copyWith(fontSize: 14.sp),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Remaining Business : ",
                        style: StyleUtility.soraRegularFFFFFTextStyle
                            .copyWith(fontSize: 14.sp),
                      ),
                      Text(
                        "${matchingBonusNodeModel.remainingBalance} ${AppStrings.usdt}",
                        style: StyleUtility.soraRegularFFFFFTextStyle
                            .copyWith(fontSize: 14.sp),
                      ),
                    ],
                  ),
                  BusinessList(
                    controller: controller,
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

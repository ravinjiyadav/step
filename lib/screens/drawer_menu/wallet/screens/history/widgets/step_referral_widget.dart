import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/drawer_menu/wallet/model/step_wallet_history_model.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_alert_dialog.dart';
import 'package:step_app/utilities/common_method.dart';
import 'package:step_app/utilities/const_funtions.dart'
    show getAddreeLast4digitWidget;
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';

class StepReferralWidget extends StatelessWidget {
  const StepReferralWidget({
    super.key,
    required this.data,
    required this.coinName,
    this.onCancel,
  });

  final History data;
  final String coinName;
  final VoidCallback? onCancel;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 20.0),
      decoration: BoxDecoration(
        color: ColorUtility.color050505,
        border: Border.all(
          color: ColorUtility.color999999.withValues(alpha: 0.5),
        ),
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Column(
        children: [
          Container(
            height: 24.h,
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: ColorUtility.color5383D2.withValues(alpha: 0.20),
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(8.w),
                topLeft: Radius.circular(8.w),
              ),
            ),
            child: Row(
              children: [
                Text(
                  "Type ",
                  style: StyleUtility.soraRegular999999TextStyle.copyWith(
                    fontSize: TextSizeUtility.textSize10.sp,
                  ),
                ),
                SizedBox(width: 7.w),
                Text(
                  data.type ?? "",
                  style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                    color: ColorUtility.colorFBF8FF,
                    fontSize: TextSizeUtility.textSize10.sp,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 8.h),

          data.type == "Adjustment"
              ? BalanceAdjustmentView(data: data)
              : data.type == "Withdraw"
              ? withdrawalView(coinName, onCancel)
              : data.type == "Credit Transfer"
              ? transferView(coinName)
              : data.type == "Migration"
              ? migrateView()
              :data.type == "Vesting Transfer"
              ? vestingTransferView(coinName)
              : airDropView(),
          //  withdrawalView(),
          // withdrawalView(),
        ],
      ),
    );
  }

  Widget withdrawalView(String coinName, VoidCallback? onCancel) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w),

      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Requested Date",
                    style: StyleUtility.soraRegular999999TextStyle.copyWith(
                      fontSize: TextSizeUtility.textSize10.sp,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    data.requestedDate ?? "",
                    style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                      color: ColorUtility.colorFBF8FF,
                      fontSize: TextSizeUtility.textSize12.sp,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.status?.toLowerCase() == 'rejected' ||
                            data.status?.toLowerCase() == 'cancelled'
                        ? "Rejected Date"
                        : "Approved Date",
                    style: StyleUtility.soraRegular999999TextStyle.copyWith(
                      fontSize: TextSizeUtility.textSize10.sp,
                    ),
                  ),
                  SizedBox(height: 7.h),
                  Text(
                    // data.status?.toLowerCase() == 'rejected' ||
                    data.status?.toLowerCase() == 'pending'
                        ? "NA"
                        : data.approvedDate ?? "",
                    style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                      color: ColorUtility.colorFBF8FF,
                      fontSize: TextSizeUtility.textSize12.sp,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    "Status",
                    style: StyleUtility.soraRegular999999TextStyle.copyWith(
                      fontSize: TextSizeUtility.textSize12.sp,
                    ),
                  ),
                  SizedBox(height: 7.h),
                  Text(
                    data.status ?? "",
                    style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                      color: data.status?.toLowerCase() == "approved"
                          ? ColorUtility.color20CA3B
                          : data.status?.toLowerCase() == "pending"
                          ? ColorUtility.colorFFEE58
                          : ColorUtility.colorFC2E2E,
                      fontSize: TextSizeUtility.textSize12.sp,
                    ),
                  ),
                ],
              ),
            ],
          ),

          SizedBox(height: 8.h),
          Padding(
            padding: EdgeInsets.only(bottom: 8.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Requested Time",
                      style: StyleUtility.soraRegular999999TextStyle.copyWith(
                        fontSize: TextSizeUtility.textSize10.sp,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      data.requestedTime ?? "",
                      style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                        color: ColorUtility.colorFBF8FF,
                        fontSize: TextSizeUtility.textSize12.sp,
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data.status?.toLowerCase() == 'rejected' ||
                              data.status?.toLowerCase() == 'cancelled'
                          ? "Rejected Time"
                          : "Approved Time",
                      style: StyleUtility.soraRegular999999TextStyle.copyWith(
                        fontSize: TextSizeUtility.textSize10.sp,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      data.approvedTime ?? "",
                      style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                        color: ColorUtility.colorFBF8FF,
                        fontSize: TextSizeUtility.textSize12.sp,
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      //  CommonMethod.deviceTypeIsIos() ? "MNT" : "Amount",
                      CommonMethod.deviceTypeIsIos() ? coinName : "Amount",
                      style: StyleUtility.soraRegular999999TextStyle.copyWith(
                        fontSize: TextSizeUtility.textSize10.sp,
                      ),
                    ),
                    SizedBox(height: 7.h),
                    Text(
                      CommonMethod.deviceTypeIsIos()
                          ? "${data.usdAmount} "
                          // : "${data.usdAmount} MNT",
                          : "${data.usdAmount} $coinName",
                      style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                        color: data.status?.toLowerCase() == "approved"
                            ? ColorUtility.color20CA3B
                            : data.status?.toLowerCase() == "pending"
                            ? ColorUtility.colorFFEE58
                            : ColorUtility.colorFC2E2E,
                        //ColorUtility.colorFBF8FF,
                        fontSize: TextSizeUtility.textSize12.sp,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          data.status?.toLowerCase() == 'pending'
              ? Container(
                  alignment: Alignment.center,
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 12.h, top: 5.h),
                    child: Obx(
                      () => CustomButton(
                        isLoading: data.isLoading.value,
                        fontsize: TextSizeUtility.textSize12.sp,
                        buttonText: "Cancel Request",
                        width: 160.w,
                        height: 25.h,
                        // onTap: onCancel ?? () {},
                       onTap: () {
                        //  confirmCancel(onYes: onCancel ?? () {});
                          confirmCancel(
                              onYes: (){
                                Navigator.pop(Get.context!);
                                onCancel?.call();
                          });

                        },
                      ),
                    ),
                  ),
                )
              : SizedBox(),
        ],
      ),
    );
  }

//  Future<void> confirmCancel({required ValueChanged<String> onYes}) async {
  Future<void> confirmCancel({required VoidCallback onYes}) async {
    await CommonAlertDialog.showDialogCommonWithBoolValue(
      "Are you sure you want to cancel this withdrawal request?",
      AppStrings.buttonYes,
      AppStrings.buttonNo,
        onYes
    );
  }

  Widget migrateView() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w),

      child: Column(
        children: [
          Row(
            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Migration date",
                      style: StyleUtility.soraRegular999999TextStyle.copyWith(
                        fontSize: TextSizeUtility.textSize10.sp,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      data.requestedDate ?? "",
                      style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                        color: ColorUtility.colorFBF8FF,
                        fontSize: TextSizeUtility.textSize12.sp,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "Released Coin",
                      style: StyleUtility.soraRegular999999TextStyle.copyWith(
                        fontSize: TextSizeUtility.textSize10.sp,
                      ),
                    ),
                    SizedBox(height: 7.h),
                    Text(
                      data.status ?? "",
                      style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                        color: ColorUtility.colorFBF8FF,
                        fontSize: TextSizeUtility.textSize12.sp,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "Migrated Amount",
                      style: StyleUtility.soraRegular999999TextStyle.copyWith(
                        fontSize: TextSizeUtility.textSize10.sp,
                      ),
                    ),
                    SizedBox(height: 7.h),
                    Text(
                      data.usdAmount ?? "",
                      style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                        color: ColorUtility.color20CA3B,
                        fontSize: TextSizeUtility.textSize12.sp,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: 12.h),
          Padding(
            padding: EdgeInsets.only(bottom: 12.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Transaction History",
                  style: StyleUtility.soraRegular999999TextStyle.copyWith(
                    fontSize: TextSizeUtility.textSize12.sp,
                  ),
                ),

                CustomButton(
                  fontsize: TextSizeUtility.textSize12.sp,
                  buttonText: "View",

                  width: 65.w,
                  height: 25.h,
                  onTap: () {
                    Routes.migrationHistoryScreen(data.id);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget transferView(String coinName) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w),

      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Transfer Date",
                    style: StyleUtility.soraRegular999999TextStyle.copyWith(
                      fontSize: TextSizeUtility.textSize10.sp,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    data.requestedDate ?? "",
                    style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                      color: ColorUtility.colorFBF8FF,
                      fontSize: TextSizeUtility.textSize12.sp,
                    ),
                  ),
                ],
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    "Transfer Time",
                    style: StyleUtility.soraRegular999999TextStyle.copyWith(
                      fontSize: TextSizeUtility.textSize10.sp,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    data.requestedTime ?? "",
                    style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                      color: ColorUtility.colorFBF8FF,
                      fontSize: TextSizeUtility.textSize12.sp,
                    ),
                  ),
                ],
              ),
            ],
          ),

          SizedBox(height: 8.h),
          Padding(
            padding: EdgeInsets.only(bottom: 8.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Wallet Address",
                      style: StyleUtility.soraRegular999999TextStyle.copyWith(
                        fontSize: TextSizeUtility.textSize10.sp,
                      ),
                    ),
                    SizedBox(height: 7.h),
                    getAddreeLast4digitWidget(
                      data.trxHash ?? "",
                      gradienText: false,
                    ),
                  ],
                ),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      CommonMethod.deviceTypeIsIos() ? coinName : "Amount",
                      style: StyleUtility.soraRegular999999TextStyle.copyWith(
                        fontSize: TextSizeUtility.textSize10.sp,
                      ),
                    ),
                    SizedBox(height: 7.h),
                    Text(
                      CommonMethod.deviceTypeIsIos()
                          ? "${data.usdAmount} "
                          : "${data.usdAmount} $coinName",
                      style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                        color: ColorUtility.color20CA3B,
                        //ColorUtility.colorFBF8FF,
                        fontSize: TextSizeUtility.textSize12.sp,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget vestingTransferView(String coinName) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w),

      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Transfer Date",
                    style: StyleUtility.soraRegular999999TextStyle.copyWith(
                      fontSize: TextSizeUtility.textSize10.sp,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    data.requestedDate ?? "",
                    style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                      color: ColorUtility.colorFBF8FF,
                      fontSize: TextSizeUtility.textSize12.sp,
                    ),
                  ),
                ],
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    "Transfer Time",
                    style: StyleUtility.soraRegular999999TextStyle.copyWith(
                      fontSize: TextSizeUtility.textSize10.sp,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    data.requestedTime ?? "",
                    style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                      color: ColorUtility.colorFBF8FF,
                      fontSize: TextSizeUtility.textSize12.sp,
                    ),
                  ),
                ],
              ),
            ],
          ),

          SizedBox(height: 8.h),
          Padding(
            padding: EdgeInsets.only(bottom: 8.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
               SizedBox(),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      CommonMethod.deviceTypeIsIos() ? coinName : "Amount",
                      style: StyleUtility.soraRegular999999TextStyle.copyWith(
                        fontSize: TextSizeUtility.textSize10.sp,
                      ),
                    ),
                    SizedBox(height: 7.h),
                    Text(
                      CommonMethod.deviceTypeIsIos()
                          ? "${data.usdAmount} "
                          : "${data.usdAmount} $coinName",
                      style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                        color: ColorUtility.color20CA3B,
                        //ColorUtility.colorFBF8FF,
                        fontSize: TextSizeUtility.textSize12.sp,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }



  Widget airDropView() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w),

      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Approved Date",
                    style: StyleUtility.soraRegular999999TextStyle.copyWith(
                      fontSize: TextSizeUtility.textSize10.sp,
                    ),
                  ),
                  SizedBox(height: 7.h),
                  Text(
                    data.approvedDate ?? "",
                    style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                      color: ColorUtility.colorFBF8FF,
                      fontSize: TextSizeUtility.textSize12.sp,
                    ),
                  ),
                ],
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "Approved Time",
                    style: StyleUtility.soraRegular999999TextStyle.copyWith(
                      fontSize: TextSizeUtility.textSize10.sp,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    data.approvedTime ?? "",
                    style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                      color: ColorUtility.colorFBF8FF,
                      fontSize: TextSizeUtility.textSize12.sp,
                    ),
                  ),
                ],
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    CommonMethod.deviceTypeIsIos() ? coinName : "Amount",
                    style: StyleUtility.soraRegular999999TextStyle.copyWith(
                      fontSize: TextSizeUtility.textSize10.sp,
                    ),
                  ),
                  SizedBox(height: 7.h),
                  Text(
                    CommonMethod.deviceTypeIsIos()
                        ? "${data.usdAmount} "
                        : "${data.usdAmount} $coinName",
                    style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                      color: ColorUtility.color20CA3B,

                      fontSize: TextSizeUtility.textSize12.sp,
                    ),
                  ),
                ],
              ),
            ],
          ),

          SizedBox(height: 8.h),
          Padding(
            padding: EdgeInsets.only(bottom: 8.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Transaction Hash",
                  style: StyleUtility.soraRegular999999TextStyle.copyWith(
                    fontSize: TextSizeUtility.textSize10.sp,
                  ),
                ),
                SizedBox(width: 7.h),

                getAddreeLast4digitWidget(data.trxHash ?? ""),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class BalanceAdjustmentView extends StatelessWidget {
  const BalanceAdjustmentView({super.key, required this.data});

  final History data;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.all(8.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Adjustment Date",
                    style: StyleUtility.soraRegular999999TextStyle.copyWith(
                      fontSize: TextSizeUtility.textSize10.sp,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    data.requestedDate ?? "",
                    style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                      color: ColorUtility.colorFBF8FF,
                      fontSize: TextSizeUtility.textSize12.sp,
                    ),
                  ),
                ],
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    "Status",
                    style: StyleUtility.soraRegular999999TextStyle.copyWith(
                      fontSize: TextSizeUtility.textSize12.sp,
                    ),
                  ),
                  SizedBox(height: 7.h),
                  Text(
                    data.status ?? "",
                    style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                      color:
                          data.status?.toLowerCase() == "approved" ||
                              data.status?.toLowerCase() == "adjusted"
                          ? ColorUtility.color20CA3B
                          : data.status?.toLowerCase() == "pending"
                          ? ColorUtility.colorFFEE58
                          : ColorUtility.colorFC2E2E,
                      fontSize: TextSizeUtility.textSize12.sp,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.only(right: 8.w, bottom: 8.w, left: 8.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Adjustment Time",
                    style: StyleUtility.soraRegular999999TextStyle.copyWith(
                      fontSize: TextSizeUtility.textSize10.sp,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    data.requestedTime ?? "",
                    style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                      color: ColorUtility.colorFBF8FF,
                      fontSize: TextSizeUtility.textSize12.sp,
                    ),
                  ),
                ],
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    CommonMethod.deviceTypeIsIos() ? "MNT" : "Amount",
                    style: StyleUtility.soraRegular999999TextStyle.copyWith(
                      fontSize: TextSizeUtility.textSize10.sp,
                    ),
                  ),
                  SizedBox(height: 7.h),
                  Text(
                    CommonMethod.deviceTypeIsIos()
                        ? "${data.usdAmount}"
                        : "${data.usdAmount} MNT",
                    style: StyleUtility.soraRegular2F3034TextStyle.copyWith(
                      color: data.status?.toLowerCase() == "approved"
                          ? ColorUtility.color20CA3B
                          : data.status?.toLowerCase() == "pending"
                          ? ColorUtility.colorFFEE58
                          : ColorUtility.colorFC2E2E,
                      //ColorUtility.colorFBF8FF,
                      fontSize: TextSizeUtility.textSize12.sp,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

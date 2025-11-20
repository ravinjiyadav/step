import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/screens/bottomNavigation/common_header/common_menu_header.dart';
import 'package:step_app/screens/bottomNavigation/nft_box/nft_box_controller.dart';
import 'package:step_app/screens/bottomNavigation/nft_box/select_purchase_nft.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/footer_gif_widget.dart';
import 'package:step_app/widgets/no_data_found.dart';

class NftBoxScreen extends StatefulWidget {
  const NftBoxScreen({super.key});

  @override
  State<NftBoxScreen> createState() => _NftBoxScreenState();
}

class _NftBoxScreenState extends State<NftBoxScreen> {
  final NftBoxController controller = Get.find();

  @override
  void initState() {
    super.initState();
    controller.setData();
    controller.amountController.addListener(() {
      // current text
      String text = controller.amountController.text;

      // empty allowed? if not, then return
      if (text.isEmpty) return;

      // Remove USDT to get pure number
      String number = text.replaceAll(AppStrings.usdt, "").trim();

      // Only digits allowed
      number = number.replaceAll(RegExp(r'[^0-9]'), "");

      // If user removed all digits → keep empty number
      if (number.isEmpty) {
        controller.amountController.value = TextEditingValue(
          text: " ${AppStrings.usdt}",
          selection: TextSelection.collapsed(offset: 0),
        );
        return;
      }

      // Remove leading zero (011 → 11)
      if (number.length > 1 && number.startsWith("0")) {
        number = int.parse(number).toString();
      }

      String finalText = "$number ${AppStrings.usdt}";

      // Avoid infinite loop
      if (controller.amountController.text != finalText) {
        controller.amountController.value = TextEditingValue(
          text: finalText,
          // cursor number ke end par fix
          selection: TextSelection.collapsed(offset: number.length),
        );
      }
    });

    // controller.amountController.addListener(() {
    //   String text = controller.amountController.text;

    //   if (text.isEmpty) return;

    //   if (!text.startsWith(AppStrings.usdt)) {
    //     controller.amountController.text =
    //         '${text.replaceAll(AppStrings.usdt, '')} ${AppStrings.usdt}';
    //     controller.amountController.selection = TextSelection.fromPosition(
    //       TextPosition(offset: controller.amountController.text.length),
    //     );
    //   }
    // });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorUtility.color0E0E0F,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 5.h),
              child: CommonMenuHeader(),
            ),
            Obx(
              () => Expanded(
                child: controller.isLoading.value
                    ? circleProgressIndCustom()
                    : Stack(
                        children: [
                          FooterGifWidget(),
                          SingleChildScrollView(
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16.w),
                              child: Center(
                                child: Column(
                                  children: [
                                    SizedBox(height: 55.h),
                                    Text(
                                      "Enter your Preferred Amount",
                                      style: StyleUtility
                                          .soraRegularFFFFFTextStyle
                                          .copyWith(fontSize: 14.sp),
                                    ),
                                    SizedBox(height: 30.h),
                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 20.w,
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          IconButton(
                                            iconSize: 32.sp,
                                            icon: Icon(Icons.remove),
                                            color: ColorUtility.colorFFFFF,
                                            onPressed: () {
                                              controller.decrementAmount();
                                            },
                                          ),
                                          SizedBox(width: 10.w),
                                          Expanded(
                                            child: Stack(
                                              children: [
                                                Obx(
                                                  () => TextFormField(
                                                    enabled: controller
                                                        .textFieldEnable
                                                        .value,
                                                    controller: controller
                                                        .amountController,
                                                    focusNode: controller
                                                        .amountFocusNode,

                                                    // Attach focusNode
                                                    keyboardType:
                                                        TextInputType.number,
                                                    textAlign: TextAlign.center,
                                                    inputFormatters: [
                                                      FilteringTextInputFormatter
                                                          .digitsOnly,
                                                      // Allows only numbers
                                                    ],
                                                    style: StyleUtility
                                                        .soraBoldFBF8FFTextStyle
                                                        .copyWith(
                                                          fontSize: 26.sp,
                                                        ),
                                                    decoration: InputDecoration(
                                                      // contentPadding:
                                                      //     EdgeInsets.only(
                                                      //         left: 24),
                                                      // Push text slightly right
                                                      border: InputBorder.none,
                                                      hintText:
                                                          "100 ${AppStrings.usdt}",
                                                      hintStyle: TextStyle(
                                                        color: Colors.white54,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          SizedBox(width: 10.w),
                                          IconButton(
                                            iconSize: 32.sp,
                                            icon: Icon(Icons.add),
                                            color: ColorUtility.colorFFFFF,
                                            onPressed: () {
                                              controller.incrementAmount();
                                            },
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(height: 8.h),
                                    Text(
                                      "Add Amount in multiples x 100 ",
                                      style: StyleUtility
                                          .soraSemiBoldFBF8FFTextStyle
                                          .copyWith(
                                            fontSize: 12.sp,
                                            color: ColorUtility.colorFBF8FF
                                                .withValues(alpha: 0.60),
                                          ),
                                    ),
                                    SizedBox(height: 30.h),
                                    Text(
                                      "Select your preferred purchase NFT Amount",
                                      style: StyleUtility
                                          .soraSemiBoldFBF8FFTextStyle
                                          .copyWith(
                                            fontSize: 12.sp,
                                            color: ColorUtility.colorFBF8FF
                                                .withValues(alpha: 0.60),
                                          ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.all(8.w),
                                      child: SingleChildScrollView(
                                        scrollDirection: Axis.horizontal,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          children: [
                                            SelectPurchaseNft(
                                              text: "500  ${AppStrings.usdt}",
                                              onTap: () {
                                                controller
                                                        .textFieldEnable
                                                        .value =
                                                    false;
                                                controller
                                                        .amountController
                                                        .text =
                                                    "500";
                                              },
                                            ),
                                            SizedBox(width: 12.w),
                                            SelectPurchaseNft(
                                              text: "1000  ${AppStrings.usdt}",
                                              onTap: () {
                                                controller
                                                        .textFieldEnable
                                                        .value =
                                                    false;
                                                controller
                                                        .amountController
                                                        .text =
                                                    "1000";
                                              },
                                            ),
                                            SizedBox(width: 12.w),
                                            SelectPurchaseNft(
                                              text: "10000 ${AppStrings.usdt}",
                                              onTap: () {
                                                controller
                                                        .textFieldEnable
                                                        .value =
                                                    false;
                                                controller
                                                        .amountController
                                                        .text =
                                                    "10000";
                                              },
                                            ),
                                            SizedBox(width: 12.w),
                                            SelectPurchaseNft(
                                              text: "Custom",
                                              onTap: () {
                                                controller
                                                        .textFieldEnable
                                                        .value =
                                                    true;
                                                controller
                                                        .amountController
                                                        .text =
                                                    "";
                                                AppLogger.logD(
                                                  "controller.amountController ${controller.amountController.text}",
                                                );

                                                Future.delayed(
                                                  Duration(milliseconds: 100),
                                                  () {
                                                    controller.amountFocusNode
                                                        .requestFocus(); // Open keyboard & show cursor
                                                  },
                                                );

                                                //  FocusScope.of(context).requestFocus(controller.amountFocusNode);
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 20.h),
                                    Container(
                                      padding: EdgeInsets.all(10.w),
                                      height: 200.h,
                                      child: Image.asset(
                                        ImageUtility.nftBoxImg,
                                      ),
                                    ),
                                    SizedBox(height: 12.h),
                                    Text(
                                      "Current Holdings",
                                      style: StyleUtility
                                          .soraRegularFFFFFTextStyle
                                          .copyWith(fontSize: 12.sp),
                                    ),
                                    SizedBox(height: 6.h),
                                    Text(
                                      "${controller.boxValue.value.nftBoxValue ?? ""} ${AppStrings.usdt}",
                                      style: StyleUtility.soraBoldFFFFFTextStyle
                                          .copyWith(fontSize: 18.sp),
                                    ),
                                    SizedBox(height: 20.h),
                                    CustomButton(
                                      onTap: () {
                                        controller.validateAmount();
                                      },
                                      buttonText: "Proceed",
                                      height: 48.h,
                                    ),
                                    SizedBox(height: 20.h),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

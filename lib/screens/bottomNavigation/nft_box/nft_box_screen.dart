import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/screens/bottomNavigation/common_header/common_menu_header.dart';
import 'package:step_app/screens/bottomNavigation/nft_box/nft_box_controller.dart';
import 'package:step_app/screens/bottomNavigation/nft_box/select_purchase_nft.dart';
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
      String text = controller.amountController.text;

      if (text.isEmpty) return;

      if (!text.startsWith('\$')) {
        controller.amountController.text = '\$' + text.replaceAll('\$', '');
        controller.amountController.selection = TextSelection.fromPosition(
          TextPosition(offset: controller.amountController.text.length),
        );
      }
    });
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
            Obx(() => Expanded(
                  child: controller.isLoading.value
                      ? circleProgressIndCustom()
                      : Stack(
                          children: [
                            // SizedBox(
                            //   height: 198.h,
                            //   child: Image.asset(ImageUtility.commonHeaderImg),
                            // ),
                            // Positioned(
                            //   bottom: 0.0,
                            //   child: SizedBox(
                            //     height: 198.h,
                            //     child:
                            //         Image.asset(ImageUtility.commonFooterBgImg),
                            //     // Image.asset(
                            //     //     ImageUtility.dashboardFooterGif),
                            //   ),

                            // ),
                            FooterGifWidget(),
                            SingleChildScrollView(
                              child: Padding(
                                padding: EdgeInsets.symmetric(horizontal: 16.w),
                                child: Center(
                                  child: Column(
                                    children: [
                                      SizedBox(
                                        height: 55.h,
                                      ),
                                      // Container(
                                      //   color: Colors.white,
                                      //   child: TextFormField(
                                      //     controller: controller.controller,
                                      //     decoration: InputDecoration(
                                      //       border: InputBorder.none,
                                      //     ),
                                      //   ),
                                      // ),
                                      Text(
                                        "Enter your Preferred Amount",
                                        style: StyleUtility
                                            .soraRegularFFFFFTextStyle
                                            .copyWith(fontSize: 14.sp),
                                      ),
                                      SizedBox(
                                        height: 30.h,
                                      ),
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 20.w),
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
                                                      textAlign:
                                                          TextAlign.center,
                                                      inputFormatters: [
                                                        FilteringTextInputFormatter
                                                            .digitsOnly,
                                                        // Allows only numbers
                                                      ],
                                                      style: StyleUtility
                                                          .soraBoldFBF8FFTextStyle
                                                          .copyWith(
                                                              fontSize: 26.sp),
                                                      decoration:
                                                          InputDecoration(
                                                        // contentPadding:
                                                        //     EdgeInsets.only(
                                                        //         left: 24),
                                                        // Push text slightly right
                                                        border:
                                                            InputBorder.none,
                                                        hintText: "\$100",
                                                        hintStyle: TextStyle(
                                                            color:
                                                                Colors.white54),
                                                      ),
                                                    ),
                                                  ),
                                                  // Positioned(
                                                  //   left: 0,
                                                  //   top: 0,
                                                  //   bottom: 0,
                                                  //   child: Align(
                                                  //     alignment:
                                                  //         Alignment.centerLeft,
                                                  //     child: Text(
                                                  //       '\$',
                                                  //       style: StyleUtility
                                                  //           .soraBoldFBF8FFTextStyle
                                                  //           .copyWith(
                                                  //         fontSize: 26.sp,
                                                  //         color: Colors.white,
                                                  //       ),
                                                  //     ),
                                                  //   ),
                                                  // ),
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
                                      SizedBox(
                                        height: 8.h,
                                      ),
                                      Text(
                                        "Add Amount in multiples x 100 ",
                                        style: StyleUtility
                                            .soraSemiBoldFBF8FFTextStyle
                                            .copyWith(
                                                fontSize: 12.sp,
                                                color: ColorUtility.colorFBF8FF
                                                    .withValues(alpha: 0.60)),
                                      ),
                                      SizedBox(
                                        height: 30.h,
                                      ),
                                      Text(
                                        "Select your preferred purchase NFT Amount",
                                        style: StyleUtility
                                            .soraSemiBoldFBF8FFTextStyle
                                            .copyWith(
                                                fontSize: 12.sp,
                                                color: ColorUtility.colorFBF8FF
                                                    .withValues(alpha: 0.60)),
                                      ),
                                      Padding(
                                        padding: EdgeInsets.all(8.w),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          children: [
                                            SelectPurchaseNft(
                                              text: "\$500",
                                              onTap: () {
                                                controller.textFieldEnable
                                                    .value = false;
                                                controller.amountController
                                                    .text = "500";
                                              },
                                            ),
                                            SelectPurchaseNft(
                                              text: "\$1000",
                                              onTap: () {
                                                controller.textFieldEnable
                                                    .value = false;
                                                controller.amountController
                                                    .text = "1000";
                                              },
                                            ),
                                            SelectPurchaseNft(
                                              text: "\$10000",
                                              onTap: () {
                                                controller.textFieldEnable
                                                    .value = false;
                                                controller.amountController
                                                    .text = "10000";
                                              },
                                            ),
                                            SelectPurchaseNft(
                                              text: "Custom",
                                              onTap: () {
                                                controller.textFieldEnable
                                                    .value = true;
                                                controller
                                                    .amountController.text = "";
                                                AppLogger.logD(
                                                    "controller.amountController ${controller.amountController.text}");

                                                Future.delayed(
                                                    Duration(milliseconds: 100),
                                                    () {
                                                  controller.amountFocusNode
                                                      .requestFocus(); // Open keyboard & show cursor
                                                });

                                                //  FocusScope.of(context).requestFocus(controller.amountFocusNode);
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        height: 20.h,
                                      ),
                                      Row(
                                        children: [
                                          SizedBox(
                                            width: 65.w,
                                            child: Image.asset(
                                                ImageUtility.sprinkleLeft),
                                          ),
                                          Column(
                                            children: [
                                              SizedBox(
                                                width: 205.w,
                                                child: Image.asset(
                                                  // ImageUtility.nftBoxGif,
                                                  ImageUtility.nftBoxImg,
                                                ),
                                              ),
                                              SizedBox(
                                                height: 12.h,
                                              ),
                                              Text(
                                                "Current Holdings",
                                                style: StyleUtility
                                                    .soraRegularFFFFFTextStyle
                                                    .copyWith(fontSize: 12.sp),
                                              ),
                                              SizedBox(
                                                height: 6.h,
                                              ),
                                              Text(
                                                "\$${controller.boxValue.value.nftBoxValue ?? ""}",
                                                style: StyleUtility
                                                    .soraBoldFFFFFTextStyle
                                                    .copyWith(fontSize: 18.sp),
                                              )
                                            ],
                                          ),
                                          SizedBox(
                                            width: 65.w,
                                            child: Image.asset(
                                                ImageUtility.sprinkleLeft),
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        height: 20.h,
                                      ),
                                      // Row(
                                      //   mainAxisAlignment:
                                      //       MainAxisAlignment.center,
                                      //   crossAxisAlignment:
                                      //       CrossAxisAlignment.center,
                                      //   children: [
                                      //     Container(
                                      //       alignment: Alignment.center,
                                      //       height: 16.h,
                                      //       width: 16.w,
                                      //       decoration: BoxDecoration(
                                      //           borderRadius:
                                      //               BorderRadius.circular(3.sp),
                                      //           color:
                                      //               ColorUtility.color41D2FF),
                                      //       child: Text(
                                      //         "i",
                                      //         style: StyleUtility
                                      //             .soraRegularDBDBDBTextStyle
                                      //             .copyWith(
                                      //                 fontSize: 10.sp,
                                      //                 color:
                                      //                     ColorUtility.bgColor),
                                      //       ),
                                      //     ),
                                      //     SizedBox(
                                      //       width: 10.w,
                                      //     ),
                                      //     Flexible(
                                      //       child: Text(
                                      //         controller
                                      //                 .boxValue.value.message ??
                                      //             "",
                                      //         style: StyleUtility
                                      //             .soraRegularFFFFFTextStyle
                                      //             .copyWith(
                                      //           fontSize: 10.sp,
                                      //         ),
                                      //         textAlign: TextAlign.center,
                                      //       ),
                                      //     )
                                      //   ],
                                      // ),

                                      SizedBox(
                                        height: 15.h,
                                      ),
                                      CustomButton(
                                        onTap: () {
                                          controller.validateAmount();
                                        },
                                        buttonText: "Proceed",
                                        height: 48.h,
                                      ),
                                      SizedBox(
                                        height: 20.h,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                ))
          ],
        )));
  }
}

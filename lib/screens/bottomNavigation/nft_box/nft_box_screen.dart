import 'package:flutter/material.dart';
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

class NftBoxScreen extends StatefulWidget {
  const NftBoxScreen({super.key});

  @override
  State<NftBoxScreen> createState() => _NftBoxScreenState();
}

class _NftBoxScreenState extends State<NftBoxScreen> {
  final NftBoxController controller = Get.find();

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
            Stack(
              children: [
                Center(
                  child: SizedBox(
                    height: 198.h,
                    child: Image.asset(ImageUtility.commonHeaderImg),
                  ),
                ),
                SizedBox(
                  height: 70.h,
                ),
                Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 5.h),
                  child: Center(
                    child: Column(
                      children: [
                        SizedBox(
                          height: 50.h,
                        ),
                        Text(
                          "Enter your Preferred Amount",
                          style: StyleUtility.soraRegularFFFFFTextStyle
                              .copyWith(fontSize: 14.sp),
                        ),
                        SizedBox(
                          height: 30.h,
                        ),
                        Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 10.0),
                            child: Row(
                              children: [
                                InkWell(
                                  onTap: controller.decrementAmount,
                                  child: Icon(
                                    Icons.remove,
                                    size: 24.h,
                                    color: ColorUtility.colorFFFFF,
                                  ),
                                ),
                                SizedBox(
                                  width: 10.w,
                                ),
                                Expanded(
                                  child: TextFormField(
                                    controller: controller.amountController,
                                    keyboardType: TextInputType.number,
                                    textAlign: TextAlign.center,
                                    style: StyleUtility.soraBoldFBF8FFTextStyle
                                        .copyWith(fontSize: 32.sp),
                                    decoration: InputDecoration(
                                      border: InputBorder.none,
                                      hintText: "100",
                                      hintStyle:
                                          TextStyle(color: Colors.white54),
                                    ),
                                    // onChanged: controller.validateAmount,

                                    onEditingComplete: () => FocusScope.of(
                                            context)
                                        .unfocus(), // Hide keyboard on enter
                                  ),
                                ),
                                SizedBox(
                                  width: 10.w,
                                ),
                                InkWell(
                                  onTap: controller.incrementAmount,
                                  child: Icon(
                                    Icons.add,
                                    size: 24.h,
                                    color: ColorUtility.colorFFFFF,
                                  ),
                                )
                              ],
                            )),
                        SizedBox(
                          height: 8.h,
                        ),
                        Text(
                          "Add Amount in multiples x 100 ",
                          style: StyleUtility.soraSemiBoldFBF8FFTextStyle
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
                          style: StyleUtility.soraSemiBoldFBF8FFTextStyle
                              .copyWith(
                                  fontSize: 12.sp,
                                  color: ColorUtility.colorFBF8FF
                                      .withValues(alpha: 0.60)),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              SelectPurchaseNft(
                                text: "\$500+",
                              ),
                              SelectPurchaseNft(
                                text: "\$1000+",
                              ),
                              SelectPurchaseNft(
                                text: "\$10000+",
                              ),
                              SelectPurchaseNft(
                                text: "Custom",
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
                              child: Image.asset(ImageUtility.sprinkleLeft),
                            ),
                            Column(
                              children: [
                                SizedBox(
                                  width: 205.w,
                                  height: 157.w,
                                  child: Image.asset(
                                    ImageUtility.nftBoxImg,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                                SizedBox(
                                  height: 5.h,
                                ),
                                Text(
                                  "Current Holdings",
                                  style: StyleUtility.soraRegularFFFFFTextStyle
                                      .copyWith(fontSize: 12.sp),
                                ),
                                Text(
                                  "\$ 900",
                                  style: StyleUtility.soraBoldFFFFFTextStyle
                                      .copyWith(fontSize: 18.sp),
                                )
                              ],
                            ),
                            SizedBox(
                              width: 65.w,
                              child: Image.asset(ImageUtility.sprinkleLeft),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              alignment: Alignment.center,
                              height: 12.h,
                              width: 12.w,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(3.sp),
                                  color: ColorUtility.color41D2FF),
                              child: Text(
                                "!",
                                style: StyleUtility.soraRegularDBDBDBTextStyle
                                    .copyWith(
                                        fontSize: 10.sp,
                                        color: ColorUtility.bgColor),
                              ),
                            ),
                            SizedBox(
                              width: 10.w,
                            ),
                            Text(
                              "Add \$100 more to step into Builder Category",
                              style: StyleUtility.soraRegularFFFFFTextStyle
                                  .copyWith(
                                fontSize: 10.sp,
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        CustomButton(
                          onTap: () {
                            AppLogger.logD("ghfgh");
                          },
                          buttonText: "Proceed",
                          height: 48.h,
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: 50.h,
                ),
                Positioned(
                  bottom: 0.0,
                  child: SizedBox(
                    height: 198.h,
                    child: Image.asset(ImageUtility.commonFooterBgImg),
                  ),
                )
              ],
            )
          ],
        )));
  }
}

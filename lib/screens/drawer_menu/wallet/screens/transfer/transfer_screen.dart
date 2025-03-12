import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';

class TransferScreen extends StatelessWidget {
  const TransferScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
      width: getWidth(),
      padding: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.0),
          image: DecorationImage(
              image: ExactAssetImage(ImageUtility.walletBg),
              fit: BoxFit.cover)),
      child: Padding(
        padding: EdgeInsets.all(8.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                // "Wallet Balance",
                "Total Balance",
                style: StyleUtility.ts16white400SoroFBF8FF,
              ),
            ),
            Row(
              children: [
                SizedBox(
                  width: getWidth(0.07),
                  child: Image.asset(ImageUtility.coinIcon),
                ),
                RichText(
                    text: TextSpan(
                  // text: ' ${controller.walletStatisticsMap.value.mainBalance}',
                  text: ' ',
                  style: StyleUtility.ts24white600SoroFBF8FF,
                  children: <TextSpan>[
                    TextSpan(
                        text: ' MNT',
                        style: TextStyle(
                            fontWeight: FontWeight.w300,
                            fontSize: TextSizeUtility.textSize16)),
                  ],
                )),
              ],
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      getFormattedText(
                         " userController.userData.value.bnbAddress"),
                      style: StyleUtility.ts14white400Soro.copyWith(),
                    ),
                  ),
                  sizedboxWidth(50),
                  GestureDetector(
                      onTap: () {
                        // Clipboard.setData(ClipboardData(
                        //   text: userController.userData.value.bnbAddress,
                        // ));
                        // AppNotifier.showSuccessSnackBar(
                        //     message:
                        //         '${userController.userData.value.bnbAddress} ${AppStrings.toastCopied}');
                      },
                      child: Container(
                        width: 38.w,
                        height: 32.h,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.0),
                            color: ColorUtility.colorE8E8E8),
                        child: SizedBox(
                          width: 16,
                          height: 16,
                          child: Image.asset(
                            ImageUtility.copy,
                            color: Colors.black,
                          ),
                        ),
                      ))
                ],
              ),
            ),
            sizedboxheight(10),
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.start,
            //   children: [
            //     transferBtnWidget(
            //         "Show Wallets", ImageUtility.withdraw, 2, controller),
            //   ],
            // ),
            sizedboxheight(10),
          ],
        ),
      ),
    ));
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';

class BuyYouFitnessScreen extends StatelessWidget {
  const BuyYouFitnessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
      width: getWidth(),
      height: double.infinity,
      decoration: const BoxDecoration(
          image: DecorationImage(
              image: ExactAssetImage(
                ImageUtility.buyYouFitnessAccessories,
              ),
              fit: BoxFit.cover)),
      child: SafeArea(
          child: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(15.w),
            child: appBarRow("Buy your fitness accessories"),
          ),
          Center(
            child: SizedBox(
              height: 30.h,
              width: getWidth(0.8),
            ),
          )
        ],
      )),
    ));
  }
}

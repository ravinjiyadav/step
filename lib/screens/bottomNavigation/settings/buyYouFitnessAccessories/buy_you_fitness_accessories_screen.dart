import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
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
    ));
    ;
  }
}

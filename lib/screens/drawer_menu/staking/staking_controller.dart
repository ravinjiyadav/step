import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StakingController extends GetxController {
  RxInt selectIndex =1.obs;
  GlobalKey<FormState> formKey = GlobalKey();
  TextEditingController amountController = TextEditingController();

  // @override
  // void dispose() {
  //   super.dispose();
  //   amountController.clear();
  // }
}

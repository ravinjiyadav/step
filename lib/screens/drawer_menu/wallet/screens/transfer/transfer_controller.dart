import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TransferController extends GetxController{
  GlobalKey<FormState> formKey = GlobalKey();
  TextEditingController amountController =TextEditingController();
  RxBool termCondCheckBox = false.obs;


}
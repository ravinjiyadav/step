import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

Widget checkboxCustom(RxBool checkboxValue) {
  return SizedBox(
      width: 20.h,
      height: 20.h,
      child: Obx(() => Checkbox(
          value: checkboxValue.value,
          onChanged: (val) {
            if (val == null) return;
            checkboxValue.value = val;
          })));
}

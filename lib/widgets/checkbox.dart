import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

Widget checkboxCustom(RxBool checkboxValue, {bool? clickDisable}) {
  return Obx(() => GestureDetector(
        onTap: () {
          checkboxValue.value = !checkboxValue.value;
        },
        child: SizedBox(
          width: 32.w,
          height: 32.h,
          child: Transform.scale(
            scale: 1.2, // Adjust the scale factor to increase size
            child: Checkbox(
                value: checkboxValue.value,
                onChanged: (val) {
                  if (val == null) return;
                  checkboxValue.value = val;
                }),
          ),
        ),
      ));
}

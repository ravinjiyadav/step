import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';

// Widget checkboxCustom(RxBool checkboxValue) {
//   return Obx(() => SizedBox(
//       width: 23.h,
//       height: 20.h,
//       child: Checkbox(
//           value: checkboxValue.value,
//           onChanged: (val) {
//             if (val == null) return;
//             checkboxValue.value = val;
//           })));
// }
Widget checkboxCustom(RxBool checkboxValue, {bool? clickDisable}) {
  return Obx(() => GestureDetector(
        onTap: () {
          checkboxValue.value = !checkboxValue.value;
        },
        child: SizedBox(
          width: 26.w,
          height: 20.h,
          child: Checkbox(
              value: checkboxValue.value,
              onChanged: (val) {
                if (val == null) return;
                checkboxValue.value = val;
              }),
        ),
      ));
}

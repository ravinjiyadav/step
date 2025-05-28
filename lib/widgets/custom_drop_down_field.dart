import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';

class CustomDropDownField extends StatelessWidget {
  final RxString value;
  final ValueChanged<String?> onChanged;
  final List<String> items;
  final String? label;
  final bool? labelShow;

  const CustomDropDownField({
    super.key,
    this.label,
    this.labelShow = false,
    required this.value,
    required this.onChanged,
    this.items = const [],
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() => DropdownButtonFormField<String>(
          value: items.contains(value.value) ? value.value : null,
          icon: const Icon(Icons.keyboard_arrow_down, color: Colors.white),
          decoration: InputDecoration(
            label: labelShow == true
                ? RichText(
                    text: TextSpan(
                      text: label,
                      style: StyleUtility.ts14white400SoroFBF8FF
                          .copyWith(fontSize: TextSizeUtility.textSize16.sp),
                      children: [
                        TextSpan(
                          text: '*',
                          style: TextStyle(color: Colors.red),
                        )
                      ],
                    ),
                  )
                : null,
            labelStyle: StyleUtility.hintTextStyle.copyWith(
              fontSize: TextSizeUtility.textSize14.sp,
              color: Colors.white,
            ),
            filled: true,
            fillColor: Colors.black.withOpacity(0.6),
            contentPadding:
                EdgeInsets.symmetric(horizontal: 16.sp, vertical: 16.h),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.sp),
              borderSide: BorderSide(color: ColorUtility.colorEEEEEE),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.sp),
              borderSide: const BorderSide(color: ColorUtility.colorEEEEEE),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.sp),
              borderSide: const BorderSide(color: ColorUtility.colorEEEEEE),
            ),
          ),
          dropdownColor: ColorUtility.color171717,
          style: const TextStyle(color: Colors.white),
          hint:
              const Text("Select One", style: TextStyle(color: Colors.white70)),
          onChanged: onChanged,
          items: items.map((goal) {
            return DropdownMenuItem<String>(
              value: goal,
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      goal,
                      style: StyleUtility.soraNormalFFFFFTextStyle,
                    ),
                  ),
                  SizedBox(height: 3.h),
                  if (goal != items.last)
                    Divider(color: Colors.grey.shade700, height: 1),
                ],
              ),
            );
          }).toList(),
        ));
  }
}

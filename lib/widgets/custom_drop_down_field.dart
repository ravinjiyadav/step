import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';

class CustomDropDownField<T> extends StatelessWidget {
  final Rx value;
  final ValueChanged onChanged;
  final List<DropdownMenuItem<T>> items;
  final String? label;
  final bool? labelShow;
  final String? hintText;
  final VoidCallback? onTap;
  const CustomDropDownField({
    super.key,
    this.label,
    this.labelShow = false,
    required this.value,
    required this.onChanged,
    required this.items,
    this.hintText,
    this.onTap,
  });
  // {required List<DropdownMenuItem<T>>? items}
  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<T>(
      value: items.any((item) => item.value == value.value)
          ? value.value
          : null,
      onTap: onTap ?? null,
      icon: const Icon(Icons.keyboard_arrow_down, color: Colors.white),
      isExpanded: true,
      decoration: InputDecoration(
        label: labelShow == true
            ? RichText(
                text: TextSpan(
                  text: label,
                  style: StyleUtility.ts14white400SoroFBF8FF.copyWith(
                    fontSize: TextSizeUtility.textSize16.sp,
                  ),
                  // children: [
                  //   TextSpan(
                  //     text: '*',
                  //     style: TextStyle(color: Colors.red),
                  //   ),
                  // ],
                ),
              )
            : null,
        labelStyle: StyleUtility.hintTextStyle.copyWith(
          fontSize: TextSizeUtility.textSize14.sp,
          color: Colors.white,
        ),
        filled: true,
        fillColor: Colors.black.withOpacity(0.6),
        contentPadding: EdgeInsets.symmetric(horizontal: 16.sp),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.sp),
          borderSide: BorderSide(color: ColorUtility.colorEEEEEE, width: 1.0),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.sp),
          borderSide: const BorderSide(
            color: ColorUtility.colorEEEEEE,
            width: 1.0,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.sp),
          borderSide: const BorderSide(
            color: ColorUtility.colorEEEEEE,
            width: 1.0,
          ),
        ),
      ),
      dropdownColor: ColorUtility.color171717,
      style: const TextStyle(color: Colors.white),
      hint: Text(
        hintText ?? "Select One",
        style: TextStyle(color: Colors.white70),
      ),
      onChanged: onChanged,
      items: items,
    );
  }
}

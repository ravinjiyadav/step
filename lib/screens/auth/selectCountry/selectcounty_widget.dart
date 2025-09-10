import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/models/country_model.dart';
import 'package:step_app/screens/auth/selectCountry/select_country_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';

Widget appBarCountry() {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 16.w),
    child: Text(
    //  "Select your Country",
      "Select Your Correct Timezone",
      style: StyleUtility.soraSemiBold2F3034TextStyle.copyWith(
          fontSize: TextSizeUtility.textSize16.sp,
          color: ColorUtility.colorFFFFF),
    ),
  );
}

Widget textNote() {
  return Center(
    child: Padding(
      padding: EdgeInsets.only(left: 20.w),
      child: Column(
        children: [
          Text(
             // "Selecting the right country is essential : an incorrect choice might cause disruptions.",
              "Please choose your accurate timezone to ensure smooth platform functionality.",
              style: StyleUtility.ts15white600SoroFBF8FF.copyWith(
                  fontSize: TextSizeUtility.textSize14.sp, color: Colors.orange)),
          Text(
             // "Selecting the right country is essential : an incorrect choice might cause disruptions.",
              "Incorrect selection may lead to disruptions in platform operations.",
              style: StyleUtility.ts15white600SoroFBF8FF.copyWith(
                fontStyle: FontStyle.italic,
                  fontSize: TextSizeUtility.textSize14.sp, color: Colors.orange)),
        ],
      ),
    ),
  );
}

Widget countryList(SelectCountryController controller) {
  return Expanded(
    child: ListView.builder(
      padding: EdgeInsets.only(bottom: 25.h),
      itemCount: controller.countryList.length,
      itemBuilder: (context, index) {
        return Obx(() {
          CountryModel countryModel = controller.countryList[index];

          bool isSelected =
              controller.selectedCountyId.value == countryModel.id;

          return GestureDetector(
            onTap: () {
              controller.selectedCountyId.value = countryModel.id;
            },
            child: Container(
              margin: EdgeInsets.symmetric(
                  horizontal: TextSizeUtility.scafoldPadding),
              color: isSelected
                  ? ColorUtility.colorF1E3FF
                  : ColorUtility.color0D0D0E,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: EdgeInsets.only(top: 16.h, bottom: 16.h),
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Text(
                      countryModel.name,
                      style: StyleUtility.soraSemiBold2F3034TextStyle.copyWith(
                          fontSize: TextSizeUtility.textSize16.sp,
                          color: isSelected
                              ? ColorUtility.color0D0D0E
                              : ColorUtility.colorFFFFF
                          // ColorUtility.colorFFFFF
                          ),
                    ),
                  ),
                  Container(
                    height: 1,
                    width: MediaQuery.of(context).size.width,
                    color: ColorUtility.borderColor,
                  ),
                ],
              ),
            ),
          );
        });
      },
    ),
  );
}

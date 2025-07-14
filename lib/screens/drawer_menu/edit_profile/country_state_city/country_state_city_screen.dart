import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/models/country_state_city_model.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/country_state_city/country_state_city_controller.dart';
import 'package:step_app/screens/set_reminder_module/new_reminder/widgets/pop_up/show_pop_for_gender.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/textfield/blacktextfield.dart';
import 'package:step_app/widgets/textfield/validations_field.dart';

class CountryStateCityScreen extends StatelessWidget {
  CountryStateCityScreen({super.key});

  final controller = Get.put(CountryStateCityController());
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        BlacktextField(
          readonly: true,
          key: controller.countryGlobalKey,
          isEnable: false,
          title: "Country",
          validators: validateCountry,
          onTapTextField: () async {
            final selected = await showSelectionDialogCommon(
              context: Get.context!,
              key: controller.countryGlobalKey,
              items: controller.countryList,
              widget: ListViewCommon(itemList: controller.countryList),
            );

            if (selected != null) {
              // controller.selectCountryType.value = selected as String;
              controller.countryController.text = selected.name.toString();
              controller.getStateListApi(selected.id);
              controller.stateController.clear();
              controller.cityController.clear();
            }
          },
          controller: controller.countryController,
          hintText: "Select Country",
          suffixIconSow: true,
          suffixIcon: Icons.arrow_drop_down,
          suffixIconColor: Colors.white,
        ),
        SizedBox(height: 17.h),
        BlacktextField(
          readonly: true,
          key: controller.stateGlobalKey,
          isEnable: false,
          title: "State",
          onTapTextField: () async {
            final selected = await showSelectionDialogCommon(
              context: Get.context!,
              key: controller.stateGlobalKey,
              items: controller.stateList,
              widget: ListViewCommon(itemList: controller.stateList),
            );

            if (selected != null) {
              // controller.selectCountryType.value = selected.toString();
              controller.stateController.text = selected.name.toString();
              controller.getCityListApi(selected.id);
              controller.cityController.clear();
            }
          },
          controller: controller.stateController,
          hintText: "Select State",
          suffixIconSow: true,
          suffixIcon: Icons.arrow_drop_down,
          suffixIconColor: Colors.white,
          validators: validateState,
        ),
        SizedBox(height: 17.h),
        BlacktextField(
          readonly: true,
          key: controller.cityGlobalKey,
          isEnable: false,
          validators: validateCity,
          title: "City",
          onTapTextField: () async {
            final selected = await showSelectionDialogCommon(
              context: Get.context!,
              key: controller.cityGlobalKey,
              items: controller.cityList,
              widget: ListViewCommon(itemList: controller.cityList),
            );
            if (selected != null) {
              controller.selectCityId.value = selected.id ?? 0;
              controller.cityController.text = selected.name.toString();
            }
          },
          controller: controller.cityController,
          hintText: "Select City",
          suffixIconSow: true,
          suffixIcon: Icons.arrow_drop_down,
          suffixIconColor: Colors.white,
        ),
        SizedBox(height: 17.h),
      ],
    );
  }
}

class ListViewCommon extends StatelessWidget {
  final List itemList;
  const ListViewCommon({super.key, required this.itemList});

  @override
  Widget build(BuildContext context) {
    return itemList.isEmpty
        ? Container(
            padding: EdgeInsets.all(16.w),
            child: Text(
              "There is no data. Please select Country first, then State, and finally City.",
              style: StyleUtility.soraBoldFBF8FFTextStyle.copyWith(
                fontSize: 14.sp,
              ),
            ),
          )
        : ListView.builder(
            padding: EdgeInsets.symmetric(vertical: 15.h),
            shrinkWrap: true,
            itemCount: itemList.length,
            itemBuilder: (context, index) {
              CountryModelDataList itemModel = itemList[index];
              return InkWell(
                onTap: () {
                  itemModel = itemModel;
                  Navigator.pop(context, itemModel);
                },
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 6.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Text(
                          itemModel.name.toString(),
                          style: StyleUtility.soraNormalFFFFFTextStyle.copyWith(
                            fontSize: 14.sp,
                          ),
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Divider(
                        color: ColorUtility.colorFFFFF.withAlpha(20),
                        thickness: 0.5,
                      ),
                    ],
                  ),
                ),
              );
            },
          );
  }
}

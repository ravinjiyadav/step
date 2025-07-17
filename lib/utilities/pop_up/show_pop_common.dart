import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/country_state_city/country_state_city_screen.dart';
import 'package:step_app/screens/health_profile_setup/health_profile_model/fitness_goal_model.dart';
import 'package:step_app/screens/health_profile_setup/health_profile_model/fitness_level_model.dart';
import 'package:step_app/screens/health_profile_setup/health_profile_model/gender_health_profile_model.dart';
import 'package:step_app/screens/health_profile_setup/health_profile_model/profession_model.dart';
import 'package:step_app/screens/health_profile_setup/health_profile_model/weight_units_model.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';

import '../../models/country_state_city_model.dart';
import '../../screens/drawer_menu/edit_profile/edit_profile_widget.dart';

Future<GenderDataList?> showPopMenuForGenderData({
  required BuildContext context,
  required GlobalKey key,
  required List<GenderDataList> items,
}) async {
  final RenderBox renderBox =
      key.currentContext!.findRenderObject() as RenderBox;
  final Offset offset = renderBox.localToGlobal(Offset.zero);
  final Size size = renderBox.size;
  GenderDataList? selected;

  await showMenu(
    context: context,
    position: RelativeRect.fromLTRB(
      offset.dx,
      offset.dy + size.height,
      offset.dx + size.width,
      0,
    ),
    color: ColorUtility.color171717,
    constraints: BoxConstraints(minWidth: size.width, maxWidth: size.width),

    items: [
      PopupMenuItem<GenderDataList>(
        enabled: false,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: items.map((item) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.of(context).pop(item);
                      selected = item;
                    },
                    child: Container(
                      margin: EdgeInsets.only(bottom: 5.h, top: 10),
                      alignment: Alignment.centerLeft,

                      width: double.infinity,
                      child: Column(
                        mainAxisSize: MainAxisSize.max,

                        children: [
                          Text(
                            item.gender ?? '',
                            style: StyleUtility.soraNormalFFFFFTextStyle,
                          ),
                          SizedBox(height: 15.h),
                        ],
                      ),
                    ),
                  ),
                  Divider(
                    color: ColorUtility.colorFFFFF.withAlpha(20),

                    thickness: 0.5,
                  ),
                ],
              );
            }).toList(),
          ),
        ),
      ),
    ],
    // items:  // items.map((item) {
    // return       PopupMenuItem<GenderDataList>(
    //         value: item,
    //         child: Column(
    //           crossAxisAlignment: CrossAxisAlignment.start,
    //           children: [
    //             SizedBox(height: 5.h),
    //             Text(
    //               item.gender.toString(),
    //               style: StyleUtility.soraNormalFFFFFTextStyle,
    //             ),
    //             SizedBox(height: 5.h),
    //             Divider(
    //               color: ColorUtility.colorFFFFF.withAlpha(40),
    //               thickness: 0.5,
    //             ),
    //           ],
    //         ),
    //       );
    //     }).toList(),
  );

  return selected;
}

Future<WeightUnitsData?> showPopMenuForUnit({
  required BuildContext context,
  required GlobalKey key,
  required List<WeightUnitsData> items,
}) async {
  final RenderBox renderBox =
      key.currentContext!.findRenderObject() as RenderBox;
  final Offset offset = renderBox.localToGlobal(Offset.zero);
  final Size size = renderBox.size;
  // final selected =

  WeightUnitsData? selected;
  await showMenu(
    context: context,
    position: RelativeRect.fromLTRB(
      offset.dx,
      offset.dy + size.height,
      offset.dx + size.width,
      0,
    ),
    color: ColorUtility.color171717,
    constraints: BoxConstraints(minWidth: size.width, maxWidth: size.width),
    // items: items.map((item) {
    //   return PopupMenuItem<WeightUnitsData>(
    //     value: item,
    //     child: Column(
    //       crossAxisAlignment: CrossAxisAlignment.start,
    //       children: [
    //         SizedBox(height: 5.h),
    //         Text(
    //           item.unit.toString(),
    //           style: StyleUtility.soraNormalFFFFFTextStyle,
    //         ),
    //         SizedBox(height: 5.h),
    //         Divider(
    //           color: ColorUtility.colorFFFFF.withAlpha(20),
    //           thickness: 0.5,
    //         ),
    //       ],
    //     ),
    //   );
    // }).toList(),
    items: [
      PopupMenuItem<WeightUnitsData>(
        enabled: false,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: items.map((item) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.of(context).pop(item); // Return selected item
                        selected = item;
                      },
                      child: Container(
                        alignment: Alignment.centerLeft,
                        width: double.infinity,
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Text(
                              item.unit ?? '',
                              style: StyleUtility.soraNormalFFFFFTextStyle,
                            ),
                            SizedBox(height: 10.h),
                          ],
                        ),
                      ),
                    ),
                    Divider(
                      color: ColorUtility.colorFFFFF.withAlpha(20),
                      thickness: 0.5,
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ),
    ],
  );
  return selected;
}

// Future<ProfessionList?> showPopMenuFoProfession({
//   required BuildContext context,
//   required GlobalKey key,
//   required List<ProfessionList> items,
// }) async {
//   final RenderBox renderBox =
//       key.currentContext!.findRenderObject() as RenderBox;
//   final Offset offset = renderBox.localToGlobal(Offset.zero);
//   final Size size = renderBox.size;
//   final selected = await showMenu(
//     context: context,
//     position: RelativeRect.fromLTRB(
//       offset.dx,
//       offset.dy + size.height,
//       offset.dx + size.width,
//       0,
//     ),
//     color: ColorUtility.color171717,
//     constraints: BoxConstraints(minWidth: size.width, maxWidth: size.width),
//     items: items.map((item) {
//       return PopupMenuItem<ProfessionList>(
//         value: item,
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             SizedBox(height: 5.h),
//             Text(
//               item.profession.toString(),
//               style: StyleUtility.soraNormalFFFFFTextStyle,
//             ),
//             SizedBox(height: 5.h),
//             Divider(
//               color: ColorUtility.colorFFFFF.withAlpha(20),
//               thickness: 0.5,
//             ),
//           ],
//         ),
//       );
//     }).toList(),
//   );
//   return selected;
// }

Future<ProfessionList?> showPopMenuFoProfession({
  required BuildContext context,
  required GlobalKey key,
  required List<ProfessionList> items,
}) async {
  final RenderBox renderBox =
      key.currentContext!.findRenderObject() as RenderBox;
  final Offset offset = renderBox.localToGlobal(Offset.zero);
  final Size size = renderBox.size;

  ProfessionList? selected;

  await showMenu(
    context: context,
    position: RelativeRect.fromLTRB(
      offset.dx,
      offset.dy + size.height,
      offset.dx + size.width,
      0,
    ),
    color: ColorUtility.color171717,
    constraints: BoxConstraints(
      minWidth: size.width,
      maxWidth: size.width,
      maxHeight: 300, // Enable scrolling
    ),
    items: [
      PopupMenuItem<ProfessionList>(
        enabled: false,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: items.map((item) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.of(context).pop(item); // Return selected item
                        selected = item;
                      },
                      child: SizedBox(
                        width: double.infinity,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 10.h),
                            Text(
                              item.profession ?? '',
                              style: StyleUtility.soraNormalFFFFFTextStyle,
                            ),
                            SizedBox(height: 10.h),
                          ],
                        ),
                      ),
                    ),

                    Divider(
                      color: ColorUtility.colorFFFFF.withAlpha(20),
                      thickness: 0.5,
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ),
    ],
  );

  return selected;
}

Future<FitnessLevelList?> showPopMenuForFitnessLevel({
  required BuildContext context,
  required GlobalKey key,
  required List<FitnessLevelList> items,
}) async {
  final RenderBox renderBox =
      key.currentContext!.findRenderObject() as RenderBox;
  final Offset offset = renderBox.localToGlobal(Offset.zero);
  final Size size = renderBox.size;

  FitnessLevelList? selected;

  await showMenu(
    context: context,
    position: RelativeRect.fromLTRB(
      offset.dx,
      offset.dy + size.height,
      offset.dx + size.width,
      0,
    ),
    color: ColorUtility.color171717,
    constraints: BoxConstraints(
      minWidth: size.width,
      maxWidth: size.width,
      maxHeight: 200, // Enable internal scroll
    ),
    items: [
      PopupMenuItem<FitnessLevelList>(
        enabled: false,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: items.map((item) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.of(context).pop(item); // Return selected item
                        selected = item;
                      },
                      child: SizedBox(
                        width: double.infinity,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 10.h),
                            Text(
                              item.fitnessLevel ?? '',
                              style: StyleUtility.soraNormalFFFFFTextStyle,
                            ),
                            SizedBox(height: 10.h),
                          ],
                        ),
                      ),
                    ),

                    Divider(
                      color: ColorUtility.colorFFFFF.withAlpha(20),
                      thickness: 0.5,
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ),
    ],
  );

  return selected;
}

Future<FitnessGoalList?> showPopMenuForFitnessGoal({
  required BuildContext context,
  required GlobalKey key,
  required List<FitnessGoalList> items,
}) async {
  final RenderBox renderBox =
      key.currentContext!.findRenderObject() as RenderBox;
  final Offset offset = renderBox.localToGlobal(Offset.zero);
  final Size size = renderBox.size;

  FitnessGoalList? selected;

  await showMenu(
    context: context,
    position: RelativeRect.fromLTRB(
      offset.dx,
      offset.dy + size.height,
      offset.dx + size.width,
      0,
    ),
    color: ColorUtility.color171717,
    constraints: BoxConstraints(
      minWidth: size.width,
      maxWidth: size.width,
      maxHeight: 150, // Limit height to allow scroll
    ),
    items: [
      PopupMenuItem<FitnessGoalList>(
        enabled: false,
        child: SizedBox(
          height: 170.h, // Fixed height for scroll view
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: items.map((item) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.of(
                            context,
                          ).pop(item); // Return selected item
                          selected = item;
                        },
                        child: SizedBox(
                          width: double.infinity,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: 10.h),
                              Text(
                                item.goal ?? '',
                                style: StyleUtility.soraNormalFFFFFTextStyle,
                              ),
                              SizedBox(height: 10.h),
                            ],
                          ),
                        ),
                      ),

                      Divider(
                        color: ColorUtility.colorFFFFF.withAlpha(20),
                        thickness: 0.5,
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ),
    ],
  );

  return selected;
}

Future<T?> showCommonDialogForCountryStateCity<T>({
  required BuildContext context,
  required GlobalKey key,
  bool isFlag = false,
  required List<CountryModelDataList> items,
  double borderRadius = 8.0,
  EdgeInsets padding = const EdgeInsets.symmetric(horizontal: 12),
}) async {
  final renderBox = key.currentContext?.findRenderObject() as RenderBox?;
  if (renderBox == null) return null;

  List<CountryModelDataList> filteredCountryList = [...items];

  return await showDialog<T>(
    context: context,
    barrierColor: Colors.transparent,
    builder: (BuildContext dialogContext) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 18.w),
        child: SafeArea(
          child: Center(
            child: Material(
              color: ColorUtility.color171717,
              elevation: 4,
              borderRadius: BorderRadius.circular(borderRadius),
              child: Container(
                constraints: BoxConstraints(
                  minWidth: renderBox.size.width,
                  maxWidth: renderBox.size.width,
                ),
                child: StatefulBuilder(
                  builder: (context, setState) {
                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(height: 10.h),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 14.w,
                            vertical: 8.h,
                          ),
                          child: TextField(
                            onChanged: (val) {
                              final query = val.trim().toLowerCase();

                              setState(() {
                                if (query.isEmpty) {
                                  filteredCountryList = [...items];
                                } else {
                                  filteredCountryList = items
                                      .where(
                                        (c) =>
                                            c.name?.toLowerCase().contains(
                                              query,
                                            ) ??
                                            false,
                                      )
                                      .toList();
                                }
                              });

                              AppLogger.logD(
                                "List length is ${filteredCountryList.length}",
                              );
                            },
                            style: StyleUtility.soraRegularFFFFFTextStyle
                                .copyWith(fontSize: 14.sp, color: Colors.white),
                            cursorColor: Colors.white,
                            decoration: InputDecoration(
                              labelText: 'Search ',

                              labelStyle: TextStyle(color: Colors.white54),
                              filled: true,
                              fillColor: Colors.grey[900],
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.r),
                                borderSide: BorderSide(
                                  width: 1,
                                  color: ColorUtility.colorEEEEEE,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8.r),
                                borderSide: BorderSide(
                                  width: 1,
                                  color: ColorUtility.colorEEEEEE,
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 12.h),
                        Expanded(
                          child: ListViewCommon(
                            itemList: filteredCountryList,
                            isFlag: isFlag,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      );
    },
  );
}

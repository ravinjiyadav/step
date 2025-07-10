import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/screens/health_profile_setup/health_profile_model/fitness_goal_model.dart';
import 'package:step_app/screens/health_profile_setup/health_profile_model/fitness_level_model.dart';
import 'package:step_app/screens/health_profile_setup/health_profile_model/gender_health_profile_model.dart';
import 'package:step_app/screens/health_profile_setup/health_profile_model/profession_model.dart';
import 'package:step_app/screens/health_profile_setup/health_profile_model/weight_units_model.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';

Future<GenderDataList?> showPopMenuForGenderData({
  required BuildContext context,
  required GlobalKey key,
  required List<GenderDataList> items,
}) async {
  final RenderBox renderBox =
      key.currentContext!.findRenderObject() as RenderBox;
  final Offset offset = renderBox.localToGlobal(Offset.zero);
  final Size size = renderBox.size;
  final selected = await showMenu(
    context: context,
    position: RelativeRect.fromLTRB(
      offset.dx,
      offset.dy + size.height,
      offset.dx + size.width,
      0,
    ),
    color: ColorUtility.color171717,
    constraints: BoxConstraints(minWidth: size.width, maxWidth: size.width),
    items: items.map((item) {
      return PopupMenuItem<GenderDataList>(
        value: item,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 5.h),
            Text(
              item.gender.toString(),
              style: StyleUtility.soraNormalFFFFFTextStyle,
            ),
            SizedBox(height: 5.h),
            Divider(
              color: ColorUtility.colorFFFFF.withAlpha(20),
              thickness: 0.5,
            ),
          ],
        ),
      );
    }).toList(),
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
  final selected = await showMenu(
    context: context,
    position: RelativeRect.fromLTRB(
      offset.dx,
      offset.dy + size.height,
      offset.dx + size.width,
      0,
    ),
    color: ColorUtility.color171717,
    constraints: BoxConstraints(minWidth: size.width, maxWidth: size.width),
    items: items.map((item) {
      return PopupMenuItem<WeightUnitsData>(
        value: item,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 5.h),
            Text(
              item.unit.toString(),
              style: StyleUtility.soraNormalFFFFFTextStyle,
            ),
            SizedBox(height: 5.h),
            Divider(
              color: ColorUtility.colorFFFFF.withAlpha(20),
              thickness: 0.5,
            ),
          ],
        ),
      );
    }).toList(),
  );
  return selected;
}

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
              return InkWell(
                onTap: () {
                  Navigator.of(context).pop(item); // Return selected item
                  selected = item;
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.profession ?? '',
                        style: StyleUtility.soraNormalFFFFFTextStyle,
                      ),
                      Divider(
                        color: ColorUtility.colorFFFFF.withAlpha(20),
                        thickness: 0.5,
                      ),
                    ],
                  ),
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
              return InkWell(
                onTap: () {
                  Navigator.of(context).pop(item); // Return selected item
                  selected = item;
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.fitnessLevel ?? '',
                        style: StyleUtility.soraNormalFFFFFTextStyle,
                      ),
                      Divider(
                        color: ColorUtility.colorFFFFF.withAlpha(20),
                        thickness: 0.5,
                      ),
                    ],
                  ),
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
                return InkWell(
                  onTap: () {
                    Navigator.of(context).pop(item);
                    selected = item;
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.goal ?? '',
                          style: StyleUtility.soraNormalFFFFFTextStyle,
                        ),
                        Divider(
                          color: ColorUtility.colorFFFFF.withAlpha(20),
                          thickness: 0.5,
                        ),
                      ],
                    ),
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

Future<T?> showSelectionDialog<T>({
  required BuildContext context,
  required GlobalKey key,
  required List<T> items,
  required Widget Function(T item, bool isLast) itemBuilder,
  double borderRadius = 8.0,
  EdgeInsets padding = const EdgeInsets.symmetric(horizontal: 12),
}) async {
  final renderBox = key.currentContext?.findRenderObject() as RenderBox?;
  if (renderBox == null) return null;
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
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: ListView.builder(
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        itemCount: items.length,
                        itemBuilder: (context, index) {
                          final item = items[index];
                          final isLast = index == items.length - 1;
                          return InkWell(
                            onTap: () => Navigator.pop(context, item),
                            child: Padding(
                              padding: padding,
                              child: itemBuilder(item, isLast),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    },
  );
}
Future<T?> showSelectionDialogCommon<T>({
  required BuildContext context,
  required GlobalKey key,
  required List<T> items,
  // required Widget Function(T item, bool isLast) itemBuilder,
  required Widget widget,
  double borderRadius = 8.0,
  EdgeInsets padding = const EdgeInsets.symmetric(horizontal: 12),
}) async {
  final renderBox = key.currentContext?.findRenderObject() as RenderBox?;
  if (renderBox == null) return null;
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
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: widget
                      
                      // ListView.builder(
                      //   padding: EdgeInsets.zero,
                      //   shrinkWrap: true,
                      //   itemCount: items.length,
                      //   itemBuilder: (context, index) {
                      //     final item = items[index];
                      //     final isLast = index == items.length - 1;
                      //     return InkWell(
                      //       onTap: () => Navigator.pop(context, item),
                      //       child: Padding(
                      //         padding: padding,
                      //         child: itemBuilder(item, isLast),
                      //       ),
                      //     );
                      //   },
                      // ),
                  
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    },
  );
}

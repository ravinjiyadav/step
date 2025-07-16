import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/models/country_state_city_model.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';

class ListViewCommon extends StatelessWidget {
  final List itemList;
  final bool? isFlag;

  ListViewCommon({super.key, required this.itemList, this.isFlag});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.symmetric(vertical: 15.h),
      shrinkWrap: true,
      itemCount: itemList.length,
      itemBuilder: (context, index) {
        CountryModelDataList item = itemList[index];
        return InkWell(
          onTap: () => Navigator.pop(context, item),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 6.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  child: Row(
                    children: [
                      if (isFlag == true)
                        Text(
                          "${item.emoji ?? ''}  ",
                          style: StyleUtility.soraNormalFFFFFTextStyle.copyWith(
                            fontSize: 20.sp,
                          ),
                        ),
                      Text(
                        item.name ?? '',
                        style: StyleUtility.soraNormalFFFFFTextStyle.copyWith(
                          fontSize: 14.sp,
                        ),
                      ),
                    ],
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

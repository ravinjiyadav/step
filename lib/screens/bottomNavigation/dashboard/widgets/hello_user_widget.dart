import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/edit_profile_controller.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/shared_preference.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';

class HelloUserWidget extends StatelessWidget {
  final EditProfileController editProfileController;

  const HelloUserWidget({super.key, required this.editProfileController});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 16.w, top: 12.h),
      alignment: Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Hello,",
            style: StyleUtility.ts24white600SoroFBF8FF
                .copyWith(fontSize: TextSizeUtility.textSize18.sp),
          ),
          Row(
            children: [
              Flexible(
                child:
                    // Text(
                    //     editProfileController.userProfileData.value.firstName != ""
                    //         ? editProfileController.userProfileData.value.firstName
                    //         : "StepMint User",
                    //     style: StyleUtility.ts24white600SoroFBF8FF
                    //         .copyWith(fontSize: TextSizeUtility.textSize18.sp),
                    //     maxLines: 1,
                    //     // Ensures single-line text
                    //     overflow: TextOverflow.ellipsis),

                    Text(Preference.getFName(),
                        style: StyleUtility.ts24white600SoroFBF8FF
                            .copyWith(fontSize: TextSizeUtility.textSize18.sp),
                        maxLines: 1,
                        // Ensures single-line text
                        overflow: TextOverflow.ellipsis),
              ),
              Padding(
                padding: EdgeInsets.only(left: 7.w, right: 10.w),
                child: Image.asset(
                   ImageUtility.helloIcon,
                //  ImageUtility.helloGif,
                //   width: 34.w,
                //   height: 30.h,
                  width: 22.w,
                  height: 22.w,
                  fit: BoxFit.fill,
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}

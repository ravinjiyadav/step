import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:path/path.dart';
import 'package:step_app/screens/bottomNavigation/settings/ticket_raise/ticket_raise_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/utilities/textfield.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/no_data_found.dart';
import 'package:step_app/widgets/textfield/message_textfield.dart';
import 'package:step_app/widgets/textfield/validations_field.dart';

Widget generateTicketFormWidget(TicketRaiseController controller) {
  return SingleChildScrollView(
    keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
    child: Container(
      width: getWidth(),
      padding: EdgeInsets.only(right: 8.0, left: 8.0),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.0),
          gradient: LinearGradient(colors: ColorUtility.borderButtonColor)),
      child: Form(
        key: controller.formKey,
        child: Column(
          children: [
            // SizedBox(height: 7.h),
            // Text("Generate Ticket",
            //     style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
            //       fontSize: TextSizeUtility.textSize24.sp,
            //     )),
            SizedBox(height: 12.h),
            titleTextFieldTicketWidget(controller),
            SizedBox(height: 10.h),
            messageBoxQueryTextField(
                "Query", controller.queryController, validateQueryrequired),
            SizedBox(height: 15.h),
            imageUploadTicketWidget(controller),
            SizedBox(height: 15.h),
            videoUploadTicketWidget(controller),
            SizedBox(height: 15.h),
            submitBtnTicket(controller),
            SizedBox(height: 15.h),
          ],
        ),
      ),
    ),
  );
}

Widget titleTextFieldTicketWidget(TicketRaiseController controller) {
  return SimpleTextField(
    inputTextHeader: "Title",
    star: true,
    validators: validateTitlerequired,
    controller: controller.titleController,
    hintText: "Enter Title",
  );
}

Widget imageUploadTicketWidget(TicketRaiseController controller) {
  return Column(
    children: [
      Row(
        children: [
          Expanded(
            child: Text(
              "Please upload a screenshot for reference",
              style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
                  fontSize: TextSizeUtility.textSize16.sp,
                  fontWeight: FontWeight.w400),
            ),
          ),
          // Text("*",
          //     style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
          //       fontSize: TextSizeUtility.textSize16.sp,
          //       color: ColorUtility.colorFC2E2E,
          //       fontWeight: FontWeight.w400,
          //     ))
        ],
      ),
      sizedboxheight(8),
      Obx(
        () => Container(
          width: getWidth(),
          height: 130.h,
          decoration: BoxDecoration(
            border: Border.all(
                color: ColorUtility.colorFBF8FF.withOpacity(0.30), width: 1),
            borderRadius: borderRadiuscircular(4.r),
          ),
          child: controller.isLoadingImage.value
              ? circleProgressIndCustom()
              : controller.imagePath.value != ""
                  ? Stack(
                      children: [
                        Center(
                          child: Image.file(File(controller.imagePath.value)),
                        ),
                        Positioned(
                            top: 5.h,
                            right: 5.h,
                            child: InkWell(
                              onTap: () {
                                controller.imagePath.value = '';
                              },
                              child: Icon(
                                Icons.cancel,
                                color: Colors.white,
                              ),
                            ))
                      ],
                    )
                  : InkWell(
                      onTap: () {
                        controller.imagePickOnClick();
                      },
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 40.h,
                            height: 40.h,
                            child: Image.asset(ImageUtility.uploadIcon),
                          ),
                          // Container(
                          //   padding: EdgeInsets.symmetric(horizontal: 20.w),
                          //   child: Text(
                          //       'Please upload a screenshot to help us better assist you',
                          //       textAlign: TextAlign.center,
                          //       style: StyleUtility.ts12white300Soro),
                          // ),
                          Text('upload',
                              style: StyleUtility.inputTextStyle
                                  .copyWith(color: ColorUtility.colorFFFFF)),
                        ],
                      ),
                    ),
        ),
      )
    ],
  );
}

Widget videoUploadTicketWidget(TicketRaiseController controller) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        "Please upload a video for reference",
        style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
            fontSize: TextSizeUtility.textSize16.sp,
            fontWeight: FontWeight.w400),
      ),
      sizedboxheight(10),
      Container(
        // height: 48,
        padding: EdgeInsets.all(8.0),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4.0),
            border: Border.all(color: Colors.white, width: 0.25)),
        child: Row(
          children: [
            Obx(
              () => Expanded(
                  child: Text(
                controller.videoPath.value == ''
                    ? "Upload video"
                    : basename(controller.videoPath.value),
                style: StyleUtility.ts14white400Soro,
              )),
            ),
            InkWell(
              onTap: () {
                controller.videoOnClick();
              },
              child: Container(
                height: 35.h,
                width: 35.h,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4.0.r),
                    gradient: const LinearGradient(
                        colors: ColorUtility.blueGradientColor)),
                child: Icon(
                  Icons.upload,
                  size: 26.sp,
                  color: Colors.white,
                ),
              ),
            )
          ],
        ),
      ),
    ],
  );
}

// Widget videoUploadTicketWidget(TicketRaiseController controller) {
//   return Column(
//     children: [
//       Row(
//         children: [
//           Expanded(
//             child: Text(
//               "Please upload a video for reference",
//               style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
//                   fontSize: TextSizeUtility.textSize16.sp,
//                   fontWeight: FontWeight.w400),
//             ),
//           ),
//           // Text("*",
//           //     style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
//           //       fontSize: TextSizeUtility.textSize16.sp,
//           //       color: ColorUtility.colorFC2E2E,
//           //       fontWeight: FontWeight.w400,
//           //     ))
//         ],
//       ),
//       sizedboxheight(8),
//       Obx(() => Container(
//             width: getWidth(),
//             height: 150.h,
//             decoration: BoxDecoration(
//               border: Border.all(
//                   color: ColorUtility.colorFBF8FF.withOpacity(0.30), width: 1),
//               borderRadius: borderRadiuscircular(4.r),
//             ),
//             child: controller.isLoadingVideo.value
//                 ? circleProgressIndCustom()
//                 : controller.videoPath.value != ""
//                     ? Stack(
//                         children: [
//                           Center(
//                             child: Container(
//                               padding: EdgeInsets.all(8.h),
//                               child: Text(
//                                 basename(controller.videoPath.value),
//                                 textAlign: TextAlign.center,
//                                 style: StyleUtility.ts12white400Soro,
//                               ),
//                             ),
//                           ),
//                           Positioned(
//                               top: 5.h,
//                               right: 5.h,
//                               child: InkWell(
//                                 onTap: () {
//                                   controller.videoPath.value = '';
//                                 },
//                                 child: Icon(
//                                   Icons.cancel,
//                                   color: Colors.white,
//                                 ),
//                               ))
//                         ],
//                       )
//                     : InkWell(
//                         onTap: () {
//                           controller.videoOnClick();
//                         },
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             SizedBox(
//                               width: 40.h,
//                               height: 40.h,
//                               child: Image.asset(ImageUtility.uploadIcon),
//                             ),
//                             Text('upload',
//                                 style: StyleUtility.inputTextStyle
//                                     .copyWith(color: ColorUtility.colorFFFFF)),
//                           ],
//                         ),
//                       ),
//           ))
//     ],
//   );
// }

Widget submitBtnTicket(TicketRaiseController controller) {
  return CustomButton(
    buttonText: "Submit",
    onTap: () {
      controller.submitBtnClick();
    },
  );
}

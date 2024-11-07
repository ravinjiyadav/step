import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:path/path.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/drawer_menu/ticket_raise/ticket_raise_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/utilities/textfield.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/checkbox.dart';
import 'package:step_app/widgets/no_data_found.dart';
import 'package:step_app/widgets/textfield/message_textfield.dart';
import 'package:step_app/widgets/textfield/validations_field.dart';

Widget generateTicketFormWidget(TicketRaiseController controller) {
  return SingleChildScrollView(
    child: Container(
      width: getWidth(),
      padding: const EdgeInsets.only(right: 8.0, left: 8.0),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.0),
          gradient: LinearGradient(colors: ColorUtility.borderButtonColor)),
      child: Form(
        key: controller.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // SizedBox(height: 7.h),
            // Text("Generate Ticket",
            //     style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
            //       fontSize: TextSizeUtility.textSize24.sp,
            //     )),

            // ticketRule(),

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

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                checkboxCustom(controller.termCondCheckBox),
                sizedboxWidth(8.0),
                InkWell(
                  onTap: () {
                    // Routes.ticketTermConditionScreen();
                    Routes.ticketSupportTermConditionWebViewScreen();
                  },
                  child: RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      text: "Please read the",
                      style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
                        fontSize: TextSizeUtility.textSize13.sp,
                      ),
                      children: <TextSpan>[
                        TextSpan(
                          text: " Terms & Conditions",
                          style:
                              StyleUtility.soraRegularWhiteTextStyle.copyWith(
                            fontSize: TextSizeUtility.textSize13.sp,
                            decoration: TextDecoration.underline,
                            color: ColorUtility.color5C65E1,
                            decorationColor: ColorUtility.color5C65E1,
                          ),
                        ),
                        
                      ],
                    ),
                  ),
                  // Text(
                  //   "Terms & Conditions",
                  //   style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
                  //     fontSize: TextSizeUtility.textSize13.sp,
                  //     decoration: TextDecoration.underline,
                  //     color: ColorUtility.color5C65E1,
                  //     decorationColor: ColorUtility.color5C65E1,
                  //   ),
                  // ),
                )
              ],
            ),

            SizedBox(height: 25.h),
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
    hintText: "Enter title",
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
                              child: const Icon(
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
        padding: const EdgeInsets.all(8.0),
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

Widget ticketRule() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      SizedBox(
        height: 15.h,
      ),
      Text(
        "Ticket Raise Rule :-",
        style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
            fontSize: TextSizeUtility.textSize16.sp,
            fontWeight: FontWeight.w400),
      ),
      SizedBox(
        height: 15.h,
      ),
      ticketRuleText(
          "1. All tickets awaiting user response will be automatically closed after 24 hours of user inactivity."),
      SizedBox(
        height: 7.h,
      ),
      ticketRuleText(
          "2. Please avoid creating duplicate or multiple tickets for the same issue, as they will be automatically closed."),
      SizedBox(
        height: 7.h,
      ),
      ticketRuleText(
          "3. Only technical issue tickets will be addressed and resolved by the support team. Kindly ensure that each ticket provides complete details of the technical problem faced in the app. Non-technical matters like LDP or general inquiries will not be handled through support tickets."),
      SizedBox(
        height: 15.h,
      ),
    ],
  );
}

Widget ticketRuleText(String title) {
  return Text(
    title,
    style: StyleUtility.soraRegularWhiteTextStyle.copyWith(
        fontSize: TextSizeUtility.textSize14.sp, fontWeight: FontWeight.w400),
  );
}

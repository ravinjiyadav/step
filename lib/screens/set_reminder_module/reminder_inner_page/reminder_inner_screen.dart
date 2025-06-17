import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/api_end_point.dart';
import 'package:step_app/screens/set_reminder_module/reminder_inner_page/reminder_inner_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/enum.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/footer_gif_widget.dart';

class ReminderInnerScreen extends StatefulWidget {
  const ReminderInnerScreen({super.key});

  @override
  State<ReminderInnerScreen> createState() => _ReminderInnerScreenState();
}

class _ReminderInnerScreenState extends State<ReminderInnerScreen> {
  final ReminderInnerController controller = Get.find();
  @override
  void initState() {
    super.initState();
    if (Get.arguments != null && Get.arguments?["id"] != null) {
      controller.id = Get.arguments?["id"];
      AppLogger.logD('Reminderid ${controller.id}');
    }
    controller.getReminderScreenApi(controller.id);
  }

  @override
  Widget build(BuildContext context) {
    // AppLogger.logD('Datafdgfhbjk ${controller.reminderScreenList.length}');
    return
    // Scaffold(
    //   body: SafeArea(
    //     child: Stack(
    //       children: [
    //         FooterGifWidget(),
    //         Padding(
    //           padding: EdgeInsets.all(16.sp),
    //           child: Column(
    //             children: [
    //               SizedBox(height: 45.h),
    //               Row(
    //                 crossAxisAlignment: CrossAxisAlignment.center,
    //                 children: [
    //                   Container(
    //                     width: 30.w,
    //                     height: 30.h,
    //                     padding: EdgeInsets.all(3.sp),
    //                     decoration: BoxDecoration(
    //                       shape: BoxShape.circle,
    //                       color: Colors.white.withValues(alpha: 0.1),
    //                     ),
    //                     child: Image.asset(ImageUtility.waterIcon),
    //                   ),
    //                   SizedBox(width: 10.w),
    //                   Column(
    //                     mainAxisAlignment: MainAxisAlignment.start,
    //                     crossAxisAlignment: CrossAxisAlignment.start,
    //                     children: [
    //                       Text(
    //                         // "StepMint Reminder",
    //                         controller.reminderScreenList[0].message ?? '',
    //                         style: StyleUtility.soraRegularBDBDBDTextStyle
    //                             .copyWith(fontSize: 12.sp),
    //                       ),
    //                       Text(
    //                         "10:30 PM",
    //                         style: StyleUtility.soraSemiBoldFFFFFTextStyle
    //                             .copyWith(fontSize: 14.sp),
    //                       ),
    //                     ],
    //                   ),
    //                 ],
    //               ),
    //               SizedBox(height: 20.h),
    //               Container(
    //                 width: double.infinity,
    //                 padding: EdgeInsets.all(16.sp),
    //                 decoration: BoxDecoration(
    //                   borderRadius: BorderRadius.circular(16.sp),
    //                   gradient: LinearGradient(
    //                     colors: ColorUtility.borderButtonColor10opacity,
    //                   ),
    //                 ),
    //                 child: Column(
    //                   children: [
    //                     SizedBox(height: 20.h),
    //                     Text(
    //                       "Time to Hydrate",
    //                       style: StyleUtility.soraSemiBoldFFFFFTextStyle
    //                           .copyWith(fontSize: 22.sp),
    //                     ),
    //                     SizedBox(height: 15.h),
    //                     Text(
    //                       "Time for a sip! Your body will thank you Drink 300ml now!sbhfhjhsdhuhsggasiiaddiogif",
    //                       textAlign: TextAlign.center,
    //                       style: StyleUtility.soraRegular7D7D7DTextStyle
    //                           .copyWith(fontSize: 16.sp),
    //                     ),
    //                     SizedBox(height: 15.h),
    //                     Container(
    //                       width: 120.w,
    //                       height: 120.h,
    //                       padding: EdgeInsets.all(3.sp),
    //                       decoration: BoxDecoration(
    //                         shape: BoxShape.circle,
    //                         color: Colors.white.withValues(alpha: 0.1),
    //                       ),
    //                       child: Image.asset(ImageUtility.waterIcon),
    //                     ),
    //                     SizedBox(height: 15.h),
    //                     CustomButton(
    //                       buttonText: 'Done',
    //                       onTap: () {
    //                         Get.back();
    //                       },
    //                       buttonType: ButtonType.borderType,
    //                     ),
    //                   ],
    //                 ),
    //               ),
    //             ],
    //           ),
    //         ),
    //       ],
    //     ),
    //   ),
    // );
    //   Scaffold(
    //   body: SafeArea(
    //     child: Obx(() {
    //       if (controller.isLoading.value) {
    //         return Center(child: CircularProgressIndicator());
    //       }
    //       if (controller.reminderScreenList.isEmpty) {
    //         return Center(child: Text("No Reminders Found"));
    //       }
    //       // For simplicity, I'm taking first item [0]
    //       final reminder = controller.reminderScreenList[0];
    //       return Stack(
    //         children: [
    //           FooterGifWidget(),
    //           Padding(
    //             padding: EdgeInsets.all(16.sp),
    //             child: Column(
    //               children: [
    //                 SizedBox(height: 45.h),
    //                 Row(
    //                   crossAxisAlignment: CrossAxisAlignment.center,
    //                   children: [
    //                     Container(
    //                       width: 30.w,
    //                       height: 30.h,
    //                       padding: EdgeInsets.all(3.sp),
    //                       decoration: BoxDecoration(
    //                         shape: BoxShape.circle,
    //                         color: Colors.white.withOpacity(0.1), // fixed: withOpacity instead of withValues
    //                       ),
    //                       child: reminder.iconUrl != null
    //                           ? Image.network(reminder.iconUrl!)
    //                           : Image.asset(ImageUtility.waterIcon),
    //                     ),
    //                     SizedBox(width: 10.w),
    //                     Column(
    //                       crossAxisAlignment: CrossAxisAlignment.start,
    //                       children: [
    //                         Text(
    //                           reminder.message ?? '',
    //                           style: StyleUtility.soraRegularBDBDBDTextStyle.copyWith(fontSize: 12.sp),
    //                         ),
    //                         Text(
    //                           reminder.time ?? '',   // Bind API time
    //                           style: StyleUtility.soraSemiBoldFFFFFTextStyle.copyWith(fontSize: 14.sp),
    //                         ),
    //                       ],
    //                     ),
    //                   ],
    //                 ),
    //                 SizedBox(height: 20.h),
    //                 Container(
    //                   width: double.infinity,
    //                   padding: EdgeInsets.all(16.sp),
    //                   decoration: BoxDecoration(
    //                     borderRadius: BorderRadius.circular(16.sp),
    //                     gradient: LinearGradient(
    //                       colors: ColorUtility.borderButtonColor10opacity,
    //                     ),
    //                   ),
    //                   child: Column(
    //                     children: [
    //                       SizedBox(height: 20.h),
    //                       Text(
    //                         reminder.title ?? '',  // Bind API title
    //                         style: StyleUtility.soraSemiBoldFFFFFTextStyle.copyWith(fontSize: 22.sp),
    //                       ),
    //                       SizedBox(height: 15.h),
    //                       Text(
    //                         reminder.message ?? '',  // Bind API message again (or create new description field)
    //                         textAlign: TextAlign.center,
    //                         style: StyleUtility.soraRegular7D7D7DTextStyle.copyWith(fontSize: 16.sp),
    //                       ),
    //                       SizedBox(height: 15.h),
    //                       Container(
    //                         width: 120.w,
    //                         height: 120.h,
    //                         padding: EdgeInsets.all(3.sp),
    //                         decoration: BoxDecoration(
    //                           shape: BoxShape.circle,
    //                           color: Colors.white.withOpacity(0.1),
    //                         ),
    //                         child: reminder.imageUrl != null
    //                             ? Image.network(reminder.imageUrl!)
    //                             : Image.asset(ImageUtility.waterIcon),
    //                       ),
    //                       SizedBox(height: 15.h),
    //                       CustomButton(
    //                         buttonText: 'Done',
    //                         onTap: () {
    //                           Get.back();
    //                         },
    //                         buttonType: ButtonType.borderType,
    //                       ),
    //                     ],
    //                   ),
    //                 ),
    //               ],
    //             ),
    //           ),
    //         ],
    //       );
    //     }),
    //   ),
    // );
    Scaffold(
      // appBar: AppBar(

      // ),
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          final reminderList =
              controller.reminderScreenList.value.reminderScreen;

          if (reminderList == null || reminderList.isEmpty) {
            return const Center(child: Text("No Reminders Found"));
          }

          final reminder = reminderList[0]; // First item logic retained
          AppLogger.logD("reminder $reminder");

          return Stack(
            children: [
              FooterGifWidget(),
              Padding(
                padding: EdgeInsets.all(16.sp),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Row(
                    //   crossAxisAlignment: CrossAxisAlignment.center,
                    //   children: [
                    //     Container(
                    //       width: 30.w,
                    //       height: 30.h,
                    //       padding: EdgeInsets.all(5.sp),
                    //       decoration: BoxDecoration(
                    //         shape: BoxShape.circle,
                    //         color: Colors.white.withOpacity(0.1),
                    //       ),
                    //       child: cachedNetworkImageCustom(
                    //         ApiEndPoint.imageBaseURLProfilePic +
                    //                 reminder.iconUrl.toString() ??
                    //             '',
                    //       ),
                    //     ),
                    //     SizedBox(width: 10.w),
                    //     Column(
                    //       crossAxisAlignment: CrossAxisAlignment.start,
                    //       children: [
                    //         Text(
                    //           'Stepmint Reminder',
                    //           style: StyleUtility.soraRegularBDBDBDTextStyle
                    //               .copyWith(fontSize: 12.sp),
                    //         ),
                    //         Text(
                    //           reminder.time ?? '',
                    //           style: StyleUtility.soraSemiBoldFFFFFTextStyle
                    //               .copyWith(fontSize: 14.sp),
                    //         ),
                    //       ],
                    //     ),
                    //   ],
                    // ),

                    // SizedBox(height: 20.h),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(16.sp),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16.sp),
                        gradient: LinearGradient(
                          colors: ColorUtility.borderButtonColor10opacity,
                        ),
                      ),
                      child: Column(
                        children: [
                          Icon(
                            Icons.alarm,
                            color: ColorUtility.colorFFFFF,
                            size: 30,
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            reminder.time ?? '',
                            style: StyleUtility.soraSemiBoldFFFFFTextStyle
                                .copyWith(fontSize: 28.sp),
                          ),
                          SizedBox(height: 11.h),
                          Text(
                            reminder.title ?? '',
                            style: StyleUtility.soraSemiBoldFFFFFTextStyle
                                .copyWith(fontSize: 24.sp),
                          ),
                          SizedBox(height: 11.h),
                          Text(
                            reminder.message ?? '',
                            textAlign: TextAlign.center,
                            style: StyleUtility.soraRegular7D7D7DTextStyle
                                .copyWith(fontSize: 16.sp),
                          ),
                          SizedBox(height: 15.h),
                          Container(
                            width: 120.w,
                            height: 120.h,
                            padding: EdgeInsets.all(20.sp),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withOpacity(0.1),
                            ),
                            child: cachedNetworkImageCustom(
                              ApiEndPoint.imageBaseURLProfilePic +
                                      reminder.iconUrl.toString() ??
                                  '',
                            ),
                          ),
                          SizedBox(height: 15.h),
                          CustomButton(
                            buttonText: 'Done',
                            onTap: () => Get.back(),
                            buttonType: ButtonType.borderType,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}

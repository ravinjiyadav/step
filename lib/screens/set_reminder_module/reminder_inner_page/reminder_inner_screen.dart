import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/api_end_point.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/screens/set_reminder_module/reminder_inner_page/reminder_inner_controller.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/enum.dart';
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

      String id = Get.arguments?["id"];
      controller.id = int.tryParse(id) ?? 0;
      AppLogger.logD('Reminderid ${controller.id}');
    }
    controller.getReminderScreenApi(controller.id);
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Routes.bottomBarScreen();
        return false; // Prevent default back navigation

      },
      child: Scaffold(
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
                              width: 150.w,
                              height: 150.h,
                              padding: EdgeInsets.all(5.sp),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                // color: Colors.white.withOpacity(0.1),
                              ),
                              child: cachedNetworkImageCustomLatest(
                                ApiEndPoint.imageBaseURLProfilePic +
                                        reminder.imageUrl.toString() ,
                              ),
                            ),
                            SizedBox(height: 15.h),
                            CustomButton(
                              buttonText: 'Done',
                              onTap: (){
                                Routes.bottomBarScreen();
                              },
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
      ),
    );
  }
}

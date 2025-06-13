import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/set_reminder_module/new_reminder/new_remainder_controller.dart';
import 'package:step_app/screens/set_reminder_module/new_reminder/widgets/days_remider_menu_widget.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/footer_gif_widget.dart';
import 'package:step_app/widgets/textfield/blacktextfield.dart';

class EditReminderScreen extends StatelessWidget {
  const EditReminderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final NewReminderController controller = Get.put(NewReminderController());
    void showTimePickerModal(controller, TextEditingController textController) {
      showModalBottomSheet(
        context: Get.context!,
        backgroundColor: Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        builder: (context) {
          return SizedBox(
            height: 300,
            child: Column(
              children: [
                SizedBox(height: 10),
                Container(
                  width: 50,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
                Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        child: Obx(
                          () => CupertinoPicker(
                            backgroundColor: Colors.transparent,
                            scrollController: FixedExtentScrollController(
                              initialItem: controller.selectedHour.value - 1,
                            ),
                            itemExtent: 40,
                            onSelectedItemChanged: (index) {
                              controller.selectedHour.value = index + 1;
                              textController.text = controller.formattedTime;
                            },
                            children: List.generate(
                              12,
                              (index) => Center(
                                child: Text(
                                  "${index + 1} h",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Obx(
                          () => CupertinoPicker(
                            backgroundColor: Colors.transparent,
                            scrollController: FixedExtentScrollController(
                              initialItem: controller.selectedMinute.value,
                            ),
                            itemExtent: 40,
                            onSelectedItemChanged: (index) {
                              controller.selectedMinute.value = index;
                              textController.text = controller.formattedTime;
                            },
                            children: List.generate(
                              60,
                              (index) => Center(
                                child: Text(
                                  "${index.toString().padLeft(2, '0')} min",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Obx(
                          () => CupertinoPicker(
                            backgroundColor: Colors.transparent,
                            scrollController: FixedExtentScrollController(
                              initialItem:
                                  controller.selectedPeriod.value == 'AM'
                                  ? 0
                                  : 1,
                            ),
                            itemExtent: 40,
                            onSelectedItemChanged: (index) {
                              controller.selectedPeriod.value = index == 0
                                  ? 'AM'
                                  : 'PM';
                              textController.text = controller.formattedTime;
                            },
                            children: ['AM', 'PM']
                                .map(
                                  (p) => Center(
                                    child: Text(
                                      p,
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10),
              ],
            ),
          );
        },
      );
    }

    return Scaffold(
      appBar: appbarOnlyTitleCenterBackgroundColorBlack(
        "Reminder",
        isBackBtnShow: true,
        centerTitle: false,
      ),
      body: Obx(
        () => SafeArea(
          child: Stack(
            children: [
              FooterGifWidget(),
              SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.all(16.sp),
                  child: Column(
                    children: [
                      BlacktextField(
                        controller: controller.typecontroller,
                        key: controller.typeGlobalKey,
                        hintText: 'Choose Reminder Type',
                        isEnable: false,
                        title: 'Type',
                        onTapTextField: () async {
                          // final selected = await showCommonPopupMenuWithImage(
                          //   context: context,
                          //   key: controller.typeGlobalKey,
                          //   items: controller.reminderTitlesList,
                          // );
                          // if (selected != null) {
                          //   controller.selecteReminderTypeMap.value = selected;
                          //   controller.typecontroller.text = selected.label;
                          // }
                        },
                        suffixIconSow: true,
                        suffixIcon: Icons.arrow_drop_down,
                        suffixIconColor: ColorUtility.colorFFFFF,
                        prefixIcon: controller.selectedIcon != null
                            ? Image.asset(controller.selectedIcon!)
                            : null,
                      ),

                      SizedBox(height: 20.h),
                      BlacktextField(
                        controller: controller.messageController,
                        key: controller.messageGlobalKey,
                        hintText: 'Select One',
                        isEnable: false,
                        title: 'Message',
                        onTapTextField: () async {
                          // final selected = await showCommonPopupMenu(
                          //   context: context,
                          //   key: controller.messageGlobalKey,
                          //   items: controller.messageTypesList,
                          // );
                          // if (selected != null) {
                          //   controller.selectedMessageMap.value = selected;
                          //   controller.messageController.text = selected.label;
                          // }
                        },
                        suffixIconSow: true,
                        suffixIcon: Icons.arrow_drop_down,
                        suffixIconColor: ColorUtility.colorFFFFF,
                      ),

                      SizedBox(height: 20.h),
                      BlacktextField(
                        controller: controller.timeController,
                        hintText: 'Reminder Time',
                        isEnable: false,
                        title: 'Time',
                        onTapTextField: () async {
                          showTimePickerModal(
                            controller,
                            controller.timeController,
                          );
                        },
                        suffixIconSow: true,

                        // prefixIcon: Icon(Icons.time,color: Colors.white,),
                        suffixIcon: Icons.arrow_drop_down,
                        suffixIconColor: ColorUtility.colorFFFFF,
                      ),
                      SizedBox(height: 20.h),
                      BlacktextField(
                        controller: controller.selectDaysController,
                        key: controller.daysGlobalKey,
                        hintText: 'Select days',
                        isEnable: false,
                        title: 'Days',
                        onTapTextField: () async {
                          // await showDaysPopupMenu(
                          //   context: context,
                          //   key: controller.daysGlobalKey,
                          //   controller: controller,
                          // );

                          // Update text after popup closes
                          controller.selectDaysController.text =
                              controller.repeatSummary;
                          controller.update();
                        },
                        suffixIconSow: true,
                        suffixIcon: Icons.arrow_drop_down,
                        suffixIconColor: ColorUtility.colorFFFFF,
                      ),
                      SizedBox(height: 20.h),
                      BlacktextField(
                        controller: controller.repeatController,
                        key: controller.repeatGlobalKey,
                        hintText: 'Choose Repeat',
                        isEnable: false,
                        title: 'Repeat',
                        onTapTextField: () async {
                          // final selected = await showCommonPopupMenuWithImage(
                          //   context: context,
                          //   key: controller.repeatGlobalKey,
                          //   items: controller.reminderTypes,
                          // );
                          // if (selected != null) {
                          //   controller.selecteReminderTypeMap.value = selected;
                          //   controller.repeatController.text = selected.label;
                          // }
                        },
                        suffixIconSow: true,
                        suffixIcon: Icons.arrow_drop_down,
                        suffixIconColor: ColorUtility.colorFFFFF,
                        prefixIcon: controller.selectedIcon != null
                            ? Image.network(controller.selectedIcon!)
                            : null,
                      ),
                      SizedBox(height: 280.h),
                      CustomButton(
                        buttonText: "Save Reminder",
                        onTap: () {
                          Get.back();
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

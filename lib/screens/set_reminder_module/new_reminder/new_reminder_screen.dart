import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/logger/app_logger.dart';
import 'package:step_app/networking/api_end_point.dart';
import 'package:step_app/screens/set_reminder_module/models/dropdownitem_model.dart';
import 'package:step_app/screens/set_reminder_module/models/reminder_message_list_model.dart';
import 'package:step_app/screens/set_reminder_module/reminder_page/widgets/reminder_message_menu_widget.dart';
import 'package:step_app/screens/set_reminder_module/reminder_page/widgets/reminder_title_menu_widget.dart';
import 'package:step_app/screens/set_reminder_module/reminder_page/widgets/repeat_menu_widget.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/footer_gif_widget.dart';
import 'package:step_app/widgets/textfield/blacktextfield.dart';
import 'new_remainder_controller.dart';

class NewReminderScreen extends StatefulWidget {
  const NewReminderScreen({super.key});

  @override
  State<NewReminderScreen> createState() => _NewReminderScreenState();
}

class _NewReminderScreenState extends State<NewReminderScreen> {
  final NewReminderController controller = Get.find();
  @override
  void initState() {
    super.initState();
    controller.getReminderTitleListApi();
    controller.getRepeatReminderListApi();
  }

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
                            initialItem: controller.selectedPeriod.value == 'AM'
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appbarOnlyTitleCenterBackgroundColorBlack(
        "New Reminder",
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
                          final selected = await showReminderTitleListMenu(
                            context: context,
                            key: controller.typeGlobalKey,
                            items: controller.reminderTitleList,
                          );
                          controller.messageController.text = '';
                          if (selected != null) {
                            controller.selectReminderType.value = selected;
                            controller.typecontroller.text = selected.title
                                .toString();
                            controller.getReminderMessageListApi(selected.id);
                          }
                        },
                        suffixIconSow: true,
                        suffixIcon: Icons.arrow_drop_down,
                        suffixIconColor: ColorUtility.colorFFFFF,
                        prefixIcon: controller.selectedIcon != null
                            ? cachedNetworkImageCustom(
                                ApiEndPoint.imageBaseURLProfilePic +
                                    controller.selectedIcon.toString(),
                              )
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
                          if (controller.messageTypesList.isEmpty) {
                            AppLogger.logD(
                              "No message available. Please select reminder type first.",
                            );
                            // Optionally show snackbar or toast
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  "Please select Reminder Type first",
                                ),
                              ),
                            );
                            return;
                          }

                          final selected = await showPopMenuForReminderMessage(
                            context: context,
                            key: controller.messageGlobalKey,
                            items: controller.messageTypesList,
                          );
                          if (selected != null) {
                            controller.selectMessageType.value = selected;
                            controller.messageController.text = selected.message
                                .toString();

                            ///  Add this condition for 'Other'
                            if (selected.id == 1) {
                              controller.isOtherSelected.value = true;
                            } else {
                              controller.isOtherSelected.value = false;
                            }
                          }
                        },
                        suffixIconSow: true,
                        suffixIcon: Icons.arrow_drop_down,
                        suffixIconColor: ColorUtility.colorFFFFF,
                      ),
                      SizedBox(height: 20.h),
                      Obx(
                        () => controller.isOtherSelected.value
                            ? Column(
                                children: [
                                  BlacktextField(
                                    controller:
                                        controller.otherMessageController,
                                    hintText: 'Type your custom message',
                                    title: 'Custom Message',
                                  ),
                                  SizedBox(height: 20.h),
                                ],
                              )
                            : SizedBox.shrink(),
                      ),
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
                          await showDaysPopupMenu(
                            context: context,
                            key: controller.daysGlobalKey,
                            controller: controller,
                          );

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
                          final selected = await showRepeatReminderList(
                            context: context,
                            key: controller.repeatGlobalKey,
                            items: controller.repeatReminderList,
                          );
                          if (selected != null) {
                            controller.selectRepeatType.value = selected;
                            controller.repeatController.text = selected
                                .description
                                .toString();
                          }
                        },
                        suffixIconSow: true,
                        suffixIcon: Icons.arrow_drop_down,
                        suffixIconColor: ColorUtility.colorFFFFF,
                        prefixIcon: Icon(Icons.alarm,color: ColorUtility.colorFFFFF,)
                      
                      ),
                      SizedBox(height: 280.h),
                      CustomButton(
                        buttonText: "Set Reminder",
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


Future<void> showDaysPopupMenu({
  required BuildContext context,
  required GlobalKey key,
  required NewReminderController controller,
}) async {
  final RenderBox renderBox =
      key.currentContext!.findRenderObject() as RenderBox;
  final Offset offset = renderBox.localToGlobal(Offset.zero);
  final Size size = renderBox.size;

  await showMenu(
    context: context,
    position: RelativeRect.fromLTRB(
      offset.dx,
      offset.dy + size.height,
      offset.dx + size.width,
      0,
    ),
    color: Color(0xFF171717),
    constraints: BoxConstraints(
      minWidth: size.width,
      maxWidth: size.width,
      maxHeight: 350,
    ),
    items: [
      PopupMenuItem(
        enabled: false,
        child: GetBuilder<NewReminderController>(
          builder: (_) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildRadioOption(controller, "Everyday", RepeatType.everyday),
              Divider(
                color: ColorUtility.colorFFFFF.withAlpha(20),
                thickness: 0.5,
              ),
              _buildRadioOption(controller, "Weekdays", RepeatType.weekdays),
              Divider(
                color: ColorUtility.colorFFFFF.withAlpha(20),
                thickness: 0.5,
              ),
              _buildRadioOption(controller, "Custom", RepeatType.custom),
              Divider(
                color: ColorUtility.colorFFFFF.withAlpha(20),
                thickness: 0.5,
              ),
              SizedBox(height: 10),
              Text(
                "Repeat: ${controller.repeatSummary}",
                style: StyleUtility.soraNormalFFFFFTextStyle.copyWith(
                  fontSize: 16.sp,
                ),
              ),
              SizedBox(height: 10),
              if (controller.selectedType.value == RepeatType.custom)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(7, (index) {
                    bool isSelected = controller.selectedCustomDays.contains(
                      index,
                    );
                    const weekDays = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];
                    return GestureDetector(
                      onTap: () {
                        controller.toggleCustomDay(index);
                        controller.update();
                      },
                      child: Container(
                        height: 40.h,
                        width: 40.w,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: isSelected
                              ? LinearGradient(
                                  colors: ColorUtility.blueGradientColor,
                                )
                              : LinearGradient(
                                  colors: [
                                    Colors.transparent,
                                    Colors.transparent,
                                  ],
                                ),
                        ),
                        child: Text(
                          weekDays[index],
                          style: StyleUtility.soraNormalFFFFFTextStyle,
                        ),
                      ),
                    );
                  }),
                ),
            ],
          ),
        ),
      ),
    ],
  );
}

Widget _buildRadioOption(
  NewReminderController controller,
  String title,
  RepeatType value,
) {
  return Row(
    children: [
      Radio<RepeatType>(
        value: value,
        groupValue: controller.selectedType.value,
        onChanged: (val) {
          controller.selectedType.value = val!;
          if (val != RepeatType.custom) {
            controller.selectedCustomDays.clear();
          }
          controller.update();
        },
        activeColor: Colors.white,
      ),
      // SizedBox(width: 4),
      Text(
        title,
        style: StyleUtility.soraNormalFFFFFTextStyle.copyWith(fontSize: 16.sp),
      ),
    ],
  );
}

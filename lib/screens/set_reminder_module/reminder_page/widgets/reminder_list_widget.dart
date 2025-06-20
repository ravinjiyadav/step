import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/networking/api_end_point.dart';
import 'package:step_app/routes/app_routes.dart';
import 'package:step_app/routes/route_name.dart';
import 'package:step_app/screens/set_reminder_module/models/reminder_list_model.dart';
import 'package:step_app/screens/set_reminder_module/reminder_page/reminder_controller.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/common_alert_dialog.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/shimmer_effect_animation.dart';

class ReminderListWidget extends StatefulWidget {
  ReminderListWidget({super.key});
  @override
  State<ReminderListWidget> createState() => _ReminderListWidgetState();
}

class _ReminderListWidgetState extends State<ReminderListWidget> {
  final ReminderController controller = Get.put(ReminderController());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (!controller.isLoading.value && controller.allReminderList.isEmpty) {
        // No reminders available
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(10.w),
                child: Image.asset(ImageUtility.noReminderImage),
              ),
              SizedBox(height: 20.h),
              Text(
                "Set your Reminders Today!",
                style: StyleUtility.soraBoldFBF8FFTextStyle.copyWith(
                  fontSize: 22.sp,
                ),
              ),
              SizedBox(height: 5.h),
              Text(
                "Smart reminders for smarter living.",
                style: StyleUtility.soraRegularDBDBDBTextStyle.copyWith(
                  fontSize: 16.sp,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
        );
      }
      if (controller.isLoading.value && controller.allReminderList.isEmpty) {
        return ShimmerEffectWithListView();
      }
      // Display list of reminders
      return ListView.builder(
        controller: controller.scrollController,
        itemCount:
            controller.allReminderList.length +
            (controller.isFetchingMore.value ? 1 : 0),
        itemBuilder: (context, index) {
          if (index < controller.allReminderList.length) {
            final item = controller.allReminderList[index];
            return ReminderItem(item: item);
          } else {
            // Show loader at the bottom when fetching more
            return const Padding(
              padding: EdgeInsets.all(8.0),
              child: Center(child: CircularProgressIndicator()),
            );
          }
        },
      );
    });
  }
}

class ReminderItem extends StatelessWidget {
  final AllReminderList item;
  final ReminderController controller = Get.find();
  ReminderItem({super.key, required this.item});

  Future<void> navigateToEditReminder(id) async {
    var result = await Get.toNamed(
      RouteName.editReminderScreen,
      arguments: {"id": id},
    );

    if (result == true) {
      controller.getReminderListApi(isLoadMore: false); // refresh after add
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.sp),
      margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: ColorUtility.color000000,
        borderRadius: BorderRadius.circular(8.sp),
        border: Border.all(color: ColorUtility.colorF5F5F5.withAlpha(50),width: 2.w),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 50.w,
                height: 50.h,
                padding: EdgeInsets.all(1.sp),
                decoration: BoxDecoration(shape: BoxShape.circle),
                child: cachedNetworkImageCustomLatest(
                  item.isActive == true
                      ? ApiEndPoint.imageBaseURLProfilePic +
                            item.enabledIconUrl.toString()
                      : ApiEndPoint.imageBaseURLProfilePic +
                            item.disabledIconUrl.toString(),
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${item.time} | ${item.title}",
                      style: StyleUtility.soraSemiBoldFFFFFTextStyle.copyWith(
                        fontSize: 14.sp,
                        color: item.isActive == false
                            ? Colors.grey
                            : ColorUtility.colorFFFFF,
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      item.message ?? "",
                      style: StyleUtility.soraRegularBDBDBDTextStyle.copyWith(
                        fontSize: 12.sp,
                        color: item.isActive == false
                            ? Colors.grey
                            : ColorUtility.colorFFFFF,
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      // "Repeat: [${controller.getDayNamesFromDynamic(item.daysValue).join(", ")}]",
                      "Days: ${controller.getDayName(item)}",
                      style: StyleUtility.soraRegularFFFFFTextStyle.copyWith(
                        fontSize: 12.sp,
                        color: item.isActive == false
                            ? Colors.grey
                            : ColorUtility.colorFFFFF,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          Divider(
            color: ColorUtility.colorF5F5F5.withAlpha(30),
            thickness: 1.sp,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  InkWell(
                    onTap: () async {
                      navigateToEditReminder(item.id ?? 0);
                    },
                    child: Row(
                      children: [
                        Icon(
                          Icons.edit,
                          color: ColorUtility.colorFFFFF,
                          size: 14.sp,
                        ),
                        SizedBox(width: 5.w),
                        Text(
                          "Edit",
                          style: StyleUtility.soraRegularFFFFFTextStyle
                              .copyWith(fontSize: 14.sp),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 30.w),
                  InkWell(
                    onTap: () async {
                      await deleteReminderCard(controller, item.id);
                    },
                    child: Row(
                      children: [
                        Icon(
                          Icons.delete,
                          color: ColorUtility.colorFF3B30,
                          size: 14.sp,
                        ),
                        SizedBox(width: 5.w),
                        Text(
                          "Delete",
                          style: StyleUtility.soraRegularBDBDBDTextStyle
                              .copyWith(
                                fontSize: 14.sp,
                                color: ColorUtility.colorFF3B30,
                              ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              CustomToggleSwitch(
                value: item.isActive ?? false,
                onChanged: (val) {
                  controller.toggleSwitch(item.id!, val);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

Future<bool> deleteReminderCard(ReminderController controller, id) async {
  final showPopUp = await CommonAlertDialog.showDialogCommonWithBoolValue(
    "Are you sure you want to delete this reminder?",
    AppStrings.buttonYes,
    AppStrings.buttonNo,
    isLoading: controller.isLoading.value,
    () async {
      await controller.getReminderDeleteApi(id);
      Get.back();
    },
  );

  return showPopUp ?? false;
}

class CustomToggleSwitch extends StatefulWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  const CustomToggleSwitch({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  State<CustomToggleSwitch> createState() => _CustomToggleSwitchState();
}

class _CustomToggleSwitchState extends State<CustomToggleSwitch> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        widget.onChanged(!widget.value);
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        width: 50,
        height: 30,
        padding: EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: ColorUtility.bgColor, // dark purple shades
          borderRadius: BorderRadius.circular(30),
        ),
        child: AnimatedAlign(
          duration: Duration(milliseconds: 200),
          alignment: widget.value
              ? Alignment.centerRight
              : Alignment.centerLeft,
          child: Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: widget.value
                  ? ColorUtility.color19C5DC
                  : ColorUtility.colorFFFFF, // light cyan
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }
}

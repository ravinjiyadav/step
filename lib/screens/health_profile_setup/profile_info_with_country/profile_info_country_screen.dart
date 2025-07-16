import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/country_state_city/country_state_city_controller.dart';
import 'package:step_app/screens/drawer_menu/edit_profile/country_state_city/country_state_city_screen.dart';
import 'package:step_app/screens/health_profile_setup/profile_info_with_country/profile_info_country_controller.dart';
import 'package:step_app/screens/health_profile_setup/widgets/progress_bar_widget.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/footer_gif_widget.dart';
import 'package:step_app/widgets/shimmer_effect_animation.dart';

class ProfileInfoCountryScreen extends StatefulWidget {
  const ProfileInfoCountryScreen({super.key});

  @override
  State<ProfileInfoCountryScreen> createState() =>
      _ProfileInfoCountryScreenState();
}

class _ProfileInfoCountryScreenState extends State<ProfileInfoCountryScreen> {
  final CountryStateCityController countryController = Get.find();

  final ProfileInfoWithCountryController controller = Get.find();
  @override
  void initState() {
    super.initState();
    countryController.getUserCountryList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appbarOnlyTitleCenterBackgroundColorBlack(
        "Profile Setup",
        isBackBtnShow: true,
        centerTitle: false,
      ),
      body: SafeArea(
        child: Stack(
          children: [
            FooterGifWidget(),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
              child: Obx(
                () => controller.isLoading.value
                    ? ShimmerEffectWithListView()
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ProgressBarWidget(
                            stepIndex: 2,
                            totalSteps: 3,
                            quetionText: '3',
                            titleText: 'Complete Your Profile',
                            subText:
                                'Select your country, state, and city to personalize your experience.',
                          ),
                          SizedBox(height: 24.h),
                          Expanded(
                            child: Form(
                              key: controller.formKey,
                              child: CountryStateCityScreen(isEditProfile: false,),
                            ),
                          ),
                          CustomButton(
                            buttonText: "Submit",
                            isLoading: controller.isLoading.value,
                            height: 44.h,
                            onTap: () async {
                              if (!controller.formKey.currentState!
                                  .validate()) {
                                return;
                              }
                              controller.updateCountryStateCity();
                            },
                          ),
                        ],
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

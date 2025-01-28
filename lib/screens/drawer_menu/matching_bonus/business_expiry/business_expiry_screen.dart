import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/appbars/common_appbar.dart';

class BusinessExpiryScreen extends StatefulWidget {
  const BusinessExpiryScreen({super.key});

  @override
  State<BusinessExpiryScreen> createState() => _BusinessExpiryScreenState();
}

class _BusinessExpiryScreenState extends State<BusinessExpiryScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appbarOnlyTitleCenter("Business Expiry", isBackBtnShow: true),
      body: SafeArea(
        child: Padding(
          padding:  EdgeInsets.all(16.w),
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(8.sp),
                decoration: BoxDecoration(
                    gradient: LinearGradient(
                        colors: ColorUtility.blueGradientColorDisable)),
                child: Row(
                  children: [
                    Text(
                      "Total Business : ",
                      style: StyleUtility.soraRegularFFFFFTextStyle
                          .copyWith(fontSize: 14.sp),
                    ),
                    Text(
                      "2000",
                      style: StyleUtility.soraRegularFFFFFTextStyle
                          .copyWith(fontSize: 14.sp),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 15.h,
              ),
               Container(
                padding: EdgeInsets.all(8.sp),
                decoration: BoxDecoration(
                    gradient: LinearGradient(
                        colors: ColorUtility.blueGradientColorDisable)),
                child: Row(
                  children: [
                    Text(
                      "Remaining : ",
                      style: StyleUtility.soraRegularFFFFFTextStyle
                          .copyWith(fontSize: 14.sp),
                    ),
                    Text(
                      "2000",
                      style: StyleUtility.soraRegularFFFFFTextStyle
                          .copyWith(fontSize: 14.sp),
                    ),
                  ],
                ),
              ),
         

         Expanded(child: ListView.builder(itemBuilder: (context,i){
          // return 
         }))
         

         
            ],
          ),
        ),
      ),
    );
  }
}

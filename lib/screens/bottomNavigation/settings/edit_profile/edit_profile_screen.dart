// ignore_for_file: avoid_print

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/image_utility.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/utilities/text_size_utility.dart';
import 'package:step_app/utilities/textfield.dart';
import 'package:step_app/utilities/validation.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  TextEditingController firstNameController = TextEditingController();
  XFile? profileFile;

  Future getProfileImage() async {
    ImagePicker picker = ImagePicker();
    var image = await picker.pickImage(source: ImageSource.gallery);
    print('PickedFileLogo: ${image.toString()}');
    setState(() {
      profileFile = XFile(image!.path);
      // Navigator.pop(this.context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: ColorUtility.bgColor,
        // backgroundColor: ColorUtility.colorFFFFF,
        appBar: AppBar(
          iconTheme: const IconThemeData(color: ColorUtility.whiteColor),
          elevation: 0,
          backgroundColor: ColorUtility.bgColor,
          centerTitle: false,
          title: Text(
            'Edit Profile',
            style: StyleUtility.headerTextStyle
                .copyWith(fontSize: TextSizeUtility.textSize16.sp),
          ),
        ),
        body: SafeArea(
            child: SingleChildScrollView(
                child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 10.h,
                          ),
                          Center(
                            child: SizedBox(
                                width: 135,
                                height: 135,
                                child: Stack(children: [
                                  profileFile == null
                                      ? SizedBox(
                                          width: 135,
                                          height: 135,
                                          child: ClipOval(
                                              child: Image.asset(
                                                  ImageUtility.profileImage)
                                              // CachedNetworkImage(
                                              //     imageUrl:
                                              //         ImageUtility.profileImage,
                                              //     fit: BoxFit.cover)),
                                              ))
                                      : SizedBox(
                                          width: 135,
                                          height: 135,
                                          child: ClipOval(
                                              child: Image.file(
                                            File(profileFile!.path),
                                            fit: BoxFit.cover,
                                          )),
                                        ),
                                  Positioned(
                                    right: 0,
                                    bottom: 25,
                                    child: GestureDetector(
                                      onTap: () {
                                        print("tap");
                                        getProfileImage().then((value) {
                                          setState(() {});
                                        });
                                      },
                                      child: Container(
                                        width: 25,
                                        height: 25,
                                        decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                                colors: ColorUtility
                                                    .borderButtonColor),
                                            borderRadius:
                                                BorderRadius.circular(8.0)),
                                        child:
                                            // Icon(Icons.camera)
                                            Image.asset(ImageUtility.camera),
                                      ),
                                    ),
                                  ),
                                ])),
                          ),
                          Padding(
                            padding:
                                const EdgeInsets.only(right: 8.0, left: 8.0),
                            child: SimpleTextField(
                                inputTextHeader: "Name",
                                // star: false,
                                validators: Validators(context).validatorName,
                                controller: firstNameController,
                                fillColor: Colors.white,
                                hintText: "Enter your Name"),
                          ),
                        ])))));
  }
}

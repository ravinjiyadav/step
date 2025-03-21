// ignore_for_file: depend_on_referenced_packages, avoid_print
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:step_app/utilities/app_notifier.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/color_utility.dart';
import 'package:step_app/utilities/const_funtions.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/buttons/custom_button.dart';
import 'package:step_app/widgets/permission_handler/permission_handler.dart';

class ImagePickerController extends GetxController {
  // image pic from image picker
  Future<String> getImageFromImagePicker(bool isProfile, RxBool isLoad) async {
    int selectCameraGallary = await showdialogImagePickerSelect();

    if (selectCameraGallary == 0) return '';

    int version = await deviceVersionAndroid();

    bool checkPermission =
        await PermissionHandlerCustom.permissionCheck(selectCameraGallary == 1
            ? Permission.camera
            : version >= 33
                ? Permission.photos
                : Permission.storage);

    if (checkPermission == false) return '';

    await Future.delayed(const Duration(milliseconds: 200));

    final pickedFile = await ImagePicker().pickImage(
        source:
            selectCameraGallary == 1 ? ImageSource.camera : ImageSource.gallery,
        imageQuality: 100);

    await Future.delayed(const Duration(milliseconds: 200));
    if (pickedFile == null) {
      isLoad.value = false;
      return '';
    }
    isLoad.value = true;
    await Future.delayed(const Duration(milliseconds: 100));
    double fileSizeInMb = getFileSizeInMB(pickedFile.path);
    if (fileSizeInMb > 8) {
     // showSnakBarBottomCustomRed('File Size must be less than 8 MB');
      // CommonMethod.showErrorMsg(msg: "File Size must be less than 8 MB");
      AppNotifier.showErrorSnackBar(message: AppStrings.toastFileSizeMustBeLessThan8MB);
      isLoad.value = false;
      return '';
    }
    await Future.delayed(const Duration(milliseconds: 100));

    XFile? xFile = await compressImage(pickedFile.path, 35);

    if (xFile == null) {
      isLoad.value = false;
      return '';
    }
    await Future.delayed(const Duration(milliseconds: 100));
    isLoad.value = false;
    // printDebugCustom('image size BEFORE compresse ===>${File(pickedFile.path).lengthSync() / 1024} kb , AFTER compresse ===>${file.lengthSync() / 1024} kb');
    return xFile.path;
  }
  // Future<String> getImageFromImagePicker(bool isProfile, RxBool isLoad) async {
  //   int selectCameraGallary = await showdialogImagePickerSelect();

  //   if (selectCameraGallary == 0) return '';

  //   int version = await deviceVersionAndroid();

  //   bool checkPermission =
  //       await PermissionHandlerCustom.permissionCheck(selectCameraGallary == 1
  //           ? Permission.camera
  //           : version >= 33
  //               ? Permission.photos
  //               : Permission.storage);

  //   if (checkPermission == false) return '';

  //   isLoad.value = true;
  //   await Future.delayed(const Duration(milliseconds: 300));

  //   final pickedFile = await ImagePicker().pickImage(
  //       source:
  //           selectCameraGallary == 1 ? ImageSource.camera : ImageSource.gallery,
  //       imageQuality: 100);

  //   await Future.delayed(const Duration(seconds: 1));
  //   if (pickedFile == null) {
  //     // Get.snackbar('Error'.tr, 'No image Clicked',
  //     //     snackPosition: SnackPosition.BOTTOM);
  //     isLoad.value = false;
  //     return '';
  //   }
  //   await Future.delayed(const Duration(milliseconds: 300));
  //   XFile? xFile = await cropImage(pickedFile, isProfile);
  //   if (xFile == null) {
  //     isLoad.value = false;
  //     return '';
  //   }
  //   await Future.delayed(const Duration(milliseconds: 300));
  //   xFile = await compressImage(xFile.path, 35);

  //   if (xFile == null) {
  //     isLoad.value = false;
  //     return '';
  //   }
  //   await Future.delayed(const Duration(milliseconds: 300));
  //   isLoad.value = false;
  //   // printDebugCustom('image size BEFORE compresse ===>${File(pickedFile.path).lengthSync() / 1024} kb , AFTER compresse ===>${file.lengthSync() / 1024} kb');
  //   return xFile.path;
  // }

// ------ croper -----
  // static Future<XFile?> cropImage(XFile file, isProfile) async {
  //   final CroppedFile? croppedImage = await ImageCropper().cropImage(
  //       sourcePath: file.path,
  //       aspectRatio: CropAspectRatio(
  //           ratioX: isProfile ? 1 : 3, ratioY: isProfile ? 1 : 2));
  //   if (croppedImage == null) return null;
  //   return XFile(croppedImage.path);
  // }

// -------- compresser --------
  Future<XFile?> compressImage(String path, int quality) async {
    // final newPath = p.join((await getTemporaryDirectory()).path,
    //     "${DateTime.now()}.${p.extension(path)}"); // ..png
    final newPath = p.join((await getTemporaryDirectory()).path,
        "image-${DateTime.now().microsecondsSinceEpoch}${p.extension(path)}"); // .png

    final result = await FlutterImageCompress.compressAndGetFile(path, newPath,
        quality: quality);
    return result;
  }

  // ----- image pick full size without crop
  Future<String> getFullImageFromImagePicker(
      bool isProfile, RxBool isLoad) async {
    int selectCameraGallary = await showdialogImagePickerSelect();

    if (selectCameraGallary == 0) return '';

    int version = await deviceVersionAndroid();

    bool checkPermission =
        await PermissionHandlerCustom.permissionCheck(selectCameraGallary == 1
            ? Permission.camera
            : version >= 33
                ? Permission.photos
                : Permission.storage);

    if (checkPermission == false) return '';

    await Future.delayed(const Duration(milliseconds: 300));

    final pickedFile = await ImagePicker().pickImage(
        source:
            selectCameraGallary == 1 ? ImageSource.camera : ImageSource.gallery,
        imageQuality: 100);

    await Future.delayed(const Duration(seconds: 1));
    if (pickedFile == null) {
      // Get.snackbar('Error'.tr, 'No image Clicked',
      //     snackPosition: SnackPosition.BOTTOM);
      isLoad.value = false;
      return '';
    }

    await Future.delayed(const Duration(milliseconds: 100));
    isLoad.value = true;
    double fileSizeInMb = getFileSizeInMB(pickedFile.path);
    if (fileSizeInMb > 8) {
     // showSnakBarBottomCustomRed('File Size must be less than 8 MB');
      // CommonMethod.showErrorMsg(msg: "File Size must be less than 8 MB");
      AppNotifier.showErrorSnackBar(message: AppStrings.toastFileSizeMustBeLessThan8MB);
      isLoad.value = false;
      return '';
    }
    isLoad.value = true;
    XFile? xFile = await compressImage(pickedFile.path, 35);

    if (xFile == null) {
      isLoad.value = false;
      return '';
    }
    await Future.delayed(const Duration(milliseconds: 200));
    isLoad.value = false;
    return xFile.path;
  }

  // ----- video pick from image picker
  // Future<String> getVedioFromImagePicker(bool isProfile, RxBool isLoad) async {
  //   int selectCameraGallary = await showdialogImagePickerSelect(title: 'Video');

  //   if (selectCameraGallary == 0) return '';

  //   int version = await deviceVersionAndroid();

  //   bool checkPermission =
  //       await PermissionHandlerCustom.permissionCheck(selectCameraGallary == 1
  //           ? Permission.camera
  //           : version >= 33
  //               ? Permission.videos
  //               : Permission.storage);

  //   if (checkPermission == false) return '';

  //   isLoad.value = true;
  //   await Future.delayed(const Duration(milliseconds: 300));

  //   final pickedFile = await ImagePicker().pickVideo(
  //     source:
  //         selectCameraGallary == 1 ? ImageSource.camera : ImageSource.gallery,
  //   );

  //   await Future.delayed(const Duration(seconds: 1));
  //   if (pickedFile == null) {
  //     // Get.snackbar('Error'.tr, 'No image Clicked',
  //     //     snackPosition: SnackPosition.BOTTOM);
  //     isLoad.value = false;
  //     return '';
  //   }

  //   await Future.delayed(const Duration(milliseconds: 300));

  //   MediaInfo? mediaInfo = await VideoCompress.compressVideo(
  //     pickedFile.path,
  //     quality: VideoQuality.DefaultQuality,
  //     deleteOrigin: false, // It's false by default
  //   );

  //   if (mediaInfo == null) {
  //     isLoad.value = false;
  //     return '';
  //   }

  //   await Future.delayed(const Duration(milliseconds: 300));
  //   isLoad.value = false;
  //   return mediaInfo.file?.path ?? "";
  //   // isLoad.value = false;
  //   // return pickedFile.path;
  // }

  // -----  file upload from gallary --- USING FILE PICKER PACKAGE
  filepickersubmit(RxString filepathFront, RxString fileNameFront,
      RxString fileExtensionFront) async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['png', 'jpg', 'pdf', 'jpeg']);

    if (result != null) {
      PlatformFile pickedfile = result.files.first;

      filepathFront.value = pickedfile.path.toString();
      fileNameFront.value = pickedfile.name;
      fileExtensionFront.value = pickedfile.extension.toString();
    }
  }

  // ----- video file upload from gallary --- USING FILE PICKER PACKAGE
  Future<String> videofilepickersubmit(RxBool isLoad,
      {double filesizeCheckInMB = 0.0}) async {
    int version = await deviceVersionAndroid();
    bool checkPermission = await PermissionHandlerCustom.permissionCheck(
        version >= 33 ? Permission.photos : Permission.storage);
    if (checkPermission == false) return '';
    isLoad.value = true;
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.video,
      // allowedExtensions: ['png', 'jpg', 'pdf', 'jpeg']
    );
    if (result == null) {
      isLoad.value = false;
      return '';
    }

    PlatformFile pickedfile = result.files.first;
    if (pickedfile.path == null) {
      isLoad.value = false;
      return '';
    }

    double fileSizeInMb = getFileSizeInMB(pickedfile.path!);

    if (filesizeCheckInMB != 0.0 && fileSizeInMb > filesizeCheckInMB) {
    //  showSnakBarBottomCustomRed('File Size must be less than 5 MB');
      // CommonMethod.showErrorMsg(msg: "File Size must be less than 5 MB");
      AppNotifier.showErrorSnackBar(message: AppStrings.toastFileSizeMustBeLessThan5MB);
      isLoad.value = false;
      return '';
    }

    // fileNameFront.value = pickedfile.name;
    // fileExtensionFront.value = pickedfile.extension.toString();
    //    printDebugCustom('image size BEFORE compresse ===>${File(pickedFile.path).lengthSync() / 1024} kb , AFTER compresse ===>${file.lengthSync() / 1024} kb');

    isLoad.value = false;
    return pickedfile.path ?? "";
  }
}

double getFileSizeInMB(String path) {
  final file = File(path);
  int sizeInBytes = file.lengthSync();
  double sizeInMb = sizeInBytes / (1024 * 1024);
  return sizeInMb;
  // if (sizeInMb > 10) {
  //   // This file is Longer the
  // }
}

Future<int> showdialogImagePickerSelect({String title = 'Photo'}) async {
  final showPopUp = await showDialog(
    context: Get.context!,
    builder: (context) {
      return AlertDialog(
        title: Text(
          'Select $title',
          textAlign: TextAlign.center,
          style: StyleUtility.ts16white400SoroFBF8FF,
        ),
        content: SizedBox(
          height: getHeight(0.15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomButton(
                buttonText: AppStrings.buttonCamera,
                width: getWidth(0.3),
                height: 40.h,
                onTap: () {
                  Navigator.of(context).pop(1);
                },
              ),
              // TextButton(
              //     onPressed: () {
              //       Navigator.of(context).pop(1);
              //     },
              //     child: Text(
              //       'Camera',
              //       style: StyleUtility.ts14white400Soro,
              //     )),
              sizedboxGetheight(0.025),
              CustomButton(
                buttonText: AppStrings.buttonGallery,
                width: getWidth(0.3),
                height: 40.h,
                onTap: () {
                  Navigator.of(context).pop(2);
                },
              ),
              // TextButton(
              //     onPressed: () {
              //       Navigator.of(context).pop(2);
              //     },
              //     child: Text(
              //       'Gallery',
              //       style: StyleUtility.ts14white400Soro,
              //     )),
            ],
          ),
        ),
        backgroundColor: ColorUtility.bgColor,
      );
    },
  );
  return showPopUp ?? 0;
}

// home exist
import 'package:flutter/material.dart';
import 'package:step_app/utilities/app_strings.dart';
import 'package:step_app/utilities/common_alert_dialog.dart';

Future<bool> onWillPopExistApp(context) async {
  final showPopUp = await CommonAlertDialog.showDialogCommonWithBoolValue(
    'Are you sure you want to close the Stepmint?',
    AppStrings.buttonYes,
    AppStrings.buttonNo,
    () {
      Navigator.of(context).pop(true);
    },
  );

  return showPopUp ?? false;
}

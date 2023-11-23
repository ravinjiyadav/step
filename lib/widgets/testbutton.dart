import 'package:flutter/material.dart';
import 'package:step_app/utilities/style_utility.dart';

Widget textButtonCustom(String text, {required Function() onPressed}) {
  return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
          padding: EdgeInsets.zero,
          minimumSize: const Size(50, 30),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          alignment: Alignment.centerLeft),
      child: Text(
        text,
        style: StyleUtility.ts16white400SoroFBF8FF,
      ));
}

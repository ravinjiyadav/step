import 'package:flutter/material.dart';

import '../../utilities/style_utility.dart';

AppBar appbarOnlyTitleCenter(String titleText) {
  return AppBar(
    centerTitle: true,
    backgroundColor: Colors.transparent,
    title: Text(
      titleText,
      style: StyleUtility.soraRegularWhiteTextStyle,
    ),
  );
}

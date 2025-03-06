import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:step_app/utilities/style_utility.dart';
import 'package:step_app/widgets/graident_text.dart';

class CustomCountDownWidget extends StatefulWidget {
  final DateTime endTime;
  final TextStyle textStyle;
  final VoidCallback? onEnd;

  const CustomCountDownWidget(
      {super.key, required this.endTime, required this.textStyle, this.onEnd});

  @override
  State<CustomCountDownWidget> createState() => _CustomCountDownWidgetState();
}

class _CustomCountDownWidgetState extends State<CustomCountDownWidget> {
  late Duration _remaining;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _updateRemaining();
    _timer =
        Timer.periodic(const Duration(seconds: 1), (_) => _updateRemaining());
  }

  void _updateRemaining() {
    final now = DateTime.now();
    final diff = widget.endTime.difference(now);
    if (diff.isNegative) {
      _timer?.cancel();
      if (widget.onEnd != null) widget.onEnd!();
      setState(() {
        _remaining = Duration.zero;
      });
    } else {
      setState(() {
        _remaining = diff;
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  // Returns a string with at least 2 digits.
  String _twoDigits(int n) => n.toString().padLeft(2, '0');

  @override
  Widget build(BuildContext context) {
    // Calculate total hours remaining
    final hours = _remaining.inHours;
    final minutes = _remaining.inMinutes.remainder(60);
    final seconds = _remaining.inSeconds.remainder(60);

    final formattedTime =
      //  "$hours : ${_twoDigits(minutes)} : ${_twoDigits(seconds)}";
        "${_twoDigits(hours)} : ${_twoDigits(minutes)} : ${_twoDigits(seconds)}";

    return

    //   Text(
    //   formattedTime,
    //   style: widget.textStyle,
    // )

      GradientText(
        formattedTime,
        style: StyleUtility.soraRegular2F3034TextStyle
            .copyWith(fontSize: 14.sp),
        gradient: const LinearGradient(colors: [
          Color(0xFF53CFD2),
          Color(0xFFC8219C),
          Color(0xFF5C65E1),
        ]),
      )

    ;
  }
}

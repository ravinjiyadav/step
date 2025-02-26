import 'dart:async';

import 'package:flutter/material.dart';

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

    return Text(
      formattedTime,
      style: widget.textStyle,
    );
  }
}

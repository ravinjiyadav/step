// ignore_for_file: library_private_types_in_public_api, use_super_parameters

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyLoadingIndicator extends StatefulWidget {
  final Widget child;
  const MyLoadingIndicator({
    required this.child,
    Key? key,
  }) : super(key: key);

  @override
  _MyLoadingIndicatorState createState() => _MyLoadingIndicatorState();
}

class _MyLoadingIndicatorState extends State<MyLoadingIndicator>
    with TickerProviderStateMixin {
  AnimationController? rotateController;
  Animation<double>? rotateAnimation;
  AnimationController? scaleController;
  Animation<double>? scaleAnimation;

  @override
  void initState() {
    super.initState();
    rotateController = AnimationController(
      duration: const Duration(seconds: 1),
      reverseDuration: const Duration(seconds: 1),
      vsync: this,
    );

    rotateAnimation =
        CurvedAnimation(parent: rotateController!, curve: Curves.linear);
    rotateController?.repeat(
      min: 0,
      max: 1,
      period: const Duration(seconds: 2),
    );
    scaleController = AnimationController(
      duration: const Duration(seconds: 1),
      reverseDuration: const Duration(seconds: 1),
      vsync: this,
    );

    scaleAnimation =
        CurvedAnimation(parent: scaleController!, curve: Curves.linear);
    scaleController?.repeat(
      min: 0.6,
      max: 1,
      period: const Duration(seconds: 2),
      reverse: true,
    );
  }

  @override
  void dispose() {
    rotateController?.dispose();
    scaleController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: rotateAnimation!,
      child: ScaleTransition(
        scale: scaleAnimation!,
        child: SizedBox(
          height: 150.h,
          width: 150.h,
          child: widget.child,
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Loading extends StatelessWidget {
  final double size;
  final Color color;

  const Loading({super.key, this.size = 40, this.color = Colors.white});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: size.h,
      width: size.w,
      child: CircularProgressIndicator(strokeWidth: 2, color: color),
    );
  }
}

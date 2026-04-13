import 'package:client/core/theme/text_styles.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FailureView extends StatelessWidget {
  final String message;

  const FailureView({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(32.r),
        child: Text(
          message,
          style: TextStyles.bodyMedium,
        ),
      ),
    );
  }
}

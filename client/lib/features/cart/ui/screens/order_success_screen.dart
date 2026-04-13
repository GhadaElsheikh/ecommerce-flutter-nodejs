import 'package:client/core/helper/spacing.dart';
import 'package:client/core/router/app_routes.dart';
import 'package:client/core/theme/app_colors.dart';
import 'package:client/core/theme/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrderSuccessScreen extends StatelessWidget {
  const OrderSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 32.r),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 100.r,
                height: 100.r,
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.check_rounded,
                  color: AppColors.white,
                  size: 52.r,
                ),
              ),
              verticalSpace(24),
              Text(
                'Order Placed Successfully!',
                style: TextStyles.heading3,
                textAlign: TextAlign.center,
              ),
              verticalSpace(12),
              Text(
                'Your order is on its way. You can track it from your orders page.',
                style: TextStyles.bodyMedium,
                textAlign: TextAlign.center,
              ),
              verticalSpace(40),
              ElevatedButton(
                onPressed: () => Navigator.pushNamedAndRemoveUntil(
                  context,
                  AppRoutes.shell,
                  (route) => false,
                ),
                child: const Text('Continue Shopping'),
              ),
              verticalSpace(12),
            ],
          ),
        ),
      ),
    );
  }
}

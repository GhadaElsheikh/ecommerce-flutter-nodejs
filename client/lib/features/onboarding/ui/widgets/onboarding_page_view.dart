import 'package:client/core/helper/spacing.dart';
import 'package:client/core/theme/text_styles.dart';
import 'package:client/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnboardingPageView extends StatelessWidget {
  const OnboardingPageView({super.key, required this.controller});

  final PageController controller;

  @override
  Widget build(BuildContext context) {
    return PageView(
      controller: controller,
      children: [
        PageViewItem(
          imagePath: Assets.images.onboarding1.path,
          title: 'Welcome to Our E-commerce App',
          description:
              "Hey there, It's a pleasure to meet you.We are excited that you're joining us so let's get started",
        ),
        PageViewItem(
          imagePath: Assets.images.onboarding2.path,
          title: 'No More Irrelevant Results',
          description:
              "No need to ravage through irrelevant items anymore, we got you covered. "
              "Nikovi's AI shows you relevant items based off of your habits and interests.",
        ),
        PageViewItem(
          imagePath: Assets.images.onboarding3.path,
          title: "Get What You're Interested In",
          description:
              "Tell us what you're interested in. No, really, it helps the AI serving you with great products. You just keep shopping.",
        ),
      ],
    );
  }
}

class PageViewItem extends StatelessWidget {
  const PageViewItem({
    super.key,
    required this.imagePath,
    required this.title,
    required this.description,
  });

  final String imagePath;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(
          imagePath,
          height: 330.h,
          width: 330.w,
        ),
        Text(
          title,
          style: TextStyles.heading3,
          textAlign: TextAlign.center,
        ),
        verticalSpace(20),
        Text(
          description,
          style: TextStyles.bodyMedium,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}


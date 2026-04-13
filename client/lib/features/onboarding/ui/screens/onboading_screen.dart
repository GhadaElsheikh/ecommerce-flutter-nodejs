import 'package:client/core/helper/spacing.dart';
import 'package:client/features/onboarding/ui/widgets/onboarding_page_view.dart';
import 'package:client/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:client/core/router/app_routes.dart';
import 'package:client/core/theme/app_colors.dart';

class OnboadingScreen extends StatefulWidget {
  const OnboadingScreen({super.key});

  @override
  State<OnboadingScreen> createState() => _OnboadingScreenState();
}

class _OnboadingScreenState extends State<OnboadingScreen> {
  final PageController _controller = PageController();
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            const SpiralImage(),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.r),
              child: Column(
                children: [
                  const SkipButton(),
                  verticalSpace(100),
                  Expanded(child: OnboardingPageView(controller: _controller)),
                  PageIndicator(controller: _controller),
                  verticalSpace(60),
                  NextButton(controller: _controller),
                  verticalSpace(20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SpiralImage extends StatelessWidget {
  const SpiralImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      Assets.images.onboardingSpiral.path,
      width: 240.r,
      height: 240.r,
      fit: BoxFit.fill,
    );
  }
}

class NextButton extends StatelessWidget {
  const NextButton({super.key, required PageController controller})
    : _controller = controller;

  final PageController _controller;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        final current = _controller.page?.round() ?? 0;
        if (current == 2) {
          Navigator.pushReplacementNamed(context, AppRoutes.login);
          return;
        }
        _controller.nextPage(
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeInOut,
        );
      },
      child: const Text('Next'),
    );
  }
}

class PageIndicator extends StatelessWidget {
  const PageIndicator({super.key, required this.controller});

  final PageController controller;

  @override
  Widget build(BuildContext context) {
    return SmoothPageIndicator(
      controller: controller,
      count: 3,
      effect: WormEffect(
        dotHeight: 10.h,
        dotWidth: 10.w,
        spacing: 8.w,
        activeDotColor: AppColors.primary,
        dotColor: AppColors.lightPink,
      ),
    );
  }
}

class SkipButton extends StatelessWidget {
  const SkipButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentGeometry.topRight,
      child: TextButton(
        onPressed: () {
          Navigator.pushReplacementNamed(context, AppRoutes.login);
        },
        child: const Text('SKIP'),
      ),
    );
  }
}

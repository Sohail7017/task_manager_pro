import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AnimatedLogo extends StatelessWidget {
  final AnimationController controller;

  const AnimatedLogo({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AnimatedBuilder(
      animation: controller,
      builder: (_, child) {
        final scale = 0.95 + (controller.value * 0.08);

        final translateY = -8 + (controller.value * 16);

        return Transform.translate(
          offset: Offset(0, translateY),
          child: Transform.scale(
            scale: scale,
            child: Container(
              width: 120.w,
              height: 120.w,
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: BorderRadius.circular(20.r),
                boxShadow: [
                  BoxShadow(
                    color: theme.colorScheme.primary.withOpacity(.18),
                    blurRadius: 35,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Center(
                child: Image.asset(

                  "assets/icons/app_logo.webp",
                  height: 150.h,
                  width: 150.w,                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
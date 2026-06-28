

import 'dart:async';

import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';


import '../../../../app_config/app_routes/routes_name.dart';
import '../widgets/animated_logo.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);

   nexPage();
  }

  void nexPage(){
     Timer(const Duration(seconds: 3), () {
      if (mounted) {
        context.go(RouteNames.home);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: .center,
            children: [
              const Spacer(),

              Center(child: AnimatedLogo(controller: _controller)),

              SizedBox(height: 30.h),

              Center(
                child: FadeTransition(
                  opacity: CurvedAnimation(
                    parent: _controller,
                    curve: Curves.easeIn,
                  ),
                  child: Text(
                    "Task Manager Pro",
                    style: theme.textTheme.displaySmall,
                  ),
                ),
              ),

              SizedBox(height: 12.h),

              Text(
                "Organize • Focus • Achieve",
                style: theme.textTheme.bodyMedium,
              ),

              SizedBox(height: 40.h),

              SizedBox(
                width: 28.w,
                height: 28.w,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: theme.colorScheme.primary,
                ),
              ),

              const Spacer(),

              Text(
                "Powered by SK Dev",
                style: theme.textTheme.bodySmall,
              ),

              SizedBox(height: 10.h),

              Icon(
                Icons.flutter_dash_rounded,
                color: theme.colorScheme.primary,
                size: 34.sp,
              ),

              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }
}
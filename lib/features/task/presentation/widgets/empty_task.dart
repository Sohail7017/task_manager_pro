import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EmptyTask extends StatelessWidget {
  const EmptyTask({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 50.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.task_alt_rounded,
              size: 80.sp,
              color: theme.colorScheme.primary.withOpacity(.7),
            ),

            SizedBox(height: 20.h),

            Text(
              "No Tasks Yet",
              style: textTheme.titleLarge,
            ),

            SizedBox(height: 8.h),

            Text(
              "Tap the + button to create your first task.",
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}

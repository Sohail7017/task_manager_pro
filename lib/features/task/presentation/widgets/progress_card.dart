import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

import '../../../../core/widgets/app_card.dart';
import '../../domain/entities/progress_entity.dart';

class ProgressCard extends StatelessWidget {
  const ProgressCard({
    super.key,
    required this.progress,
  });

  final ProgressEntity progress;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final colorScheme = theme.colorScheme;

    final total = progress.totalTasks;
    final completed = progress.completedTasks;

    final percent = total == 0 ? 0.0 : completed / total;

    final percentageText = "${(percent * 100).toInt()}%";

    return AppCard(
      child: Row(
        children: [
          CircularPercentIndicator(
            radius: 45.r,
            lineWidth: 8.w,
            percent: percent.clamp(0.0, 1.0),
            animation: true,
            animationDuration: 800,
            circularStrokeCap: CircularStrokeCap.round,
            progressColor: colorScheme.primary,
            backgroundColor: theme.dividerColor,
            center: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  percentageText,
                  style: textTheme.titleLarge,
                ),
                Text(
                  "Done",
                  style: textTheme.bodySmall,
                ),
              ],
            ),
          ),

          SizedBox(width: 20.w),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Today's Progress",
                  style: textTheme.titleLarge,
                ),

                SizedBox(height: 6.h),

                Text(
                  total == 0
                      ? "Start by creating your first task."
                      : completed == total
                      ? "Awesome! All tasks completed."
                      : "Keep going, you're making progress.",
                  style: textTheme.bodySmall,
                ),

                SizedBox(height: 18.h),

                Row(
                  children: [
                    Container(
                      width: 10.w,
                      height: 10.w,
                      decoration: const BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                      ),
                    ),

                    SizedBox(width: 8.w),

                    Text(
                      "$completed / $total Tasks Completed",
                      style: textTheme.bodyMedium,
                    ),
                  ],
                ),

                SizedBox(height: 16.h),

                ClipRRect(
                  borderRadius: BorderRadius.circular(10.r),
                  child: LinearProgressIndicator(
                    value: percent.clamp(0.0, 1.0),
                    minHeight: 7.h,
                    backgroundColor: theme.dividerColor,
                    color: colorScheme.primary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
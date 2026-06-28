import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/widgets/app_card.dart';

class TaskCard extends StatelessWidget {
  const TaskCard({
    super.key,
    required this.title,
    required this.description,
    required this.category,
    required this.priority,
    required this.date,
    required this.time,
    required this.isCompleted,
    this.onChanged,
    this.onMoreTap,
    this.categoryColor,
    this.onTap,

  });

  final String title;
  final String description;
  final String category;
  final String priority;
  final String date;
  final String time;

  final bool isCompleted;

  final Color? categoryColor;

  final ValueChanged<bool?>? onChanged;
  final VoidCallback? onMoreTap;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final colorScheme = theme.colorScheme;

    return InkWell(
      borderRadius: BorderRadius.circular(20.r),
      onTap: onTap,
      child: AppCard(
        padding: EdgeInsets.all(10.h),
        margin: EdgeInsets.only(bottom: 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Row(
              children: [

                Checkbox(
                  value: isCompleted,
                  onChanged: onChanged,
                ),

                SizedBox(width: 4.w),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        title,
                        style: textTheme.titleSmall?.copyWith(
                          decoration: isCompleted
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),

                      SizedBox(height: 4.h),

                      Text(
                        description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),

                IconButton(
                  onPressed: onMoreTap,
                  icon: const Icon(Icons.more_vert),
                )
              ],
            ),

            SizedBox(height: 18.h),

            Wrap(
              spacing: 10.w,
              runSpacing: 10.h,
              children: [

                _Tag(
                  icon: Icons.work_outline_rounded,
                  label: category,
                  color: categoryColor ?? colorScheme.primary,
                ),

                _Tag(
                  icon: Icons.flag_rounded,
                  label: priority,
                  color: Colors.red,
                ),

                _Tag(
                  icon: Icons.calendar_today_outlined,
                  label: date,
                  color: Colors.orange,
                ),

                _Tag(
                  icon: Icons.access_time_rounded,
                  label: time,
                  color: Colors.green,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 12.w,
        vertical: 8.h,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(.12),
        borderRadius: BorderRadius.circular(30.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [

          Icon(
            icon,
            size: 16.sp,
            color: color,
          ),

          SizedBox(width: 6.w),

          Text(
            label,
            style: textTheme.labelMedium?.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
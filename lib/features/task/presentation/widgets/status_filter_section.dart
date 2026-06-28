import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app_config/app_theme/app_colors.dart';
import '../../domain/entities/filter_entity.dart';

class StatusFilterSection extends StatelessWidget {
  const StatusFilterSection({
    super.key,
    required this.selectedStatus,
    required this.onChanged,
  });

  final TaskStatusFilter selectedStatus;
  final ValueChanged<TaskStatusFilter> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Status',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 12.h),

        Wrap(
          spacing: 10.w,
          runSpacing: 10.h,
          children: [
            _StatusChip(
              label: 'All',
              selected: selectedStatus == TaskStatusFilter.all,
              color: theme.colorScheme.primary,
              onTap: () => onChanged(TaskStatusFilter.all),
            ),

            _StatusChip(
              label: 'Pending',
              selected: selectedStatus == TaskStatusFilter.pending,
              color: AppColors.warning,
              onTap: () => onChanged(TaskStatusFilter.pending),
            ),

            _StatusChip(
              label: 'Completed',
              selected: selectedStatus == TaskStatusFilter.completed,
              color: AppColors.success,
              onTap: () => onChanged(TaskStatusFilter.completed),
            ),
          ],
        ),
      ],
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({
    required this.label,
    required this.selected,
    required this.color,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      borderRadius: BorderRadius.circular(30.r),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        padding: EdgeInsets.symmetric(
          horizontal: 18.w,
          vertical: 11.h,
        ),
        decoration: BoxDecoration(
          color: selected ? color : theme.cardColor,
          borderRadius: BorderRadius.circular(30.r),
          border: Border.all(
            color: selected ? color : theme.dividerColor,
          ),
        ),
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 250),
          style: theme.textTheme.bodyMedium!.copyWith(
            fontWeight: FontWeight.w600,
            color: selected
                ? Colors.white
                : theme.textTheme.bodyMedium!.color,
          ),
          child: Text(label),
        ),
      ),
    );
  }
}
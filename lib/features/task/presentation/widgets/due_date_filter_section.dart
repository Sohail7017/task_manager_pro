import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../domain/entities/filter_entity.dart';

class DueDateFilterSection extends StatelessWidget {
  const DueDateFilterSection({
    super.key,
    required this.selectedDueDate,
    required this.onChanged,
    required this.onCustomDateTap,
    this.customDate,
  });

  final DueDateFilter selectedDueDate;
  final DateTime? customDate;

  final ValueChanged<DueDateFilter> onChanged;
  final VoidCallback onCustomDateTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Due Date',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 12.h),

        Wrap(
          spacing: 10.w,
          runSpacing: 10.h,
          children: [
            _DueDateChip(
              title: 'All',
              selected: selectedDueDate == DueDateFilter.all,
              onTap: () => onChanged(DueDateFilter.all),
            ),

            _DueDateChip(
              title: 'Today',
              selected: selectedDueDate == DueDateFilter.today,
              onTap: () => onChanged(DueDateFilter.today),
            ),

            _DueDateChip(
              title: 'Tomorrow',
              selected: selectedDueDate == DueDateFilter.tomorrow,
              onTap: () => onChanged(DueDateFilter.tomorrow),
            ),

            _DueDateChip(
              title: 'This Week',
              selected: selectedDueDate == DueDateFilter.thisWeek,
              onTap: () => onChanged(DueDateFilter.thisWeek),
            ),

            _DueDateChip(
              title: customDate == null
                  ? 'Custom Date'
                  : "${customDate!.day}/${customDate!.month}/${customDate!.year}",
              selected: selectedDueDate == DueDateFilter.custom,
              onTap: onCustomDateTap,
            ),
          ],
        ),
      ],
    );
  }
}

class _DueDateChip extends StatelessWidget {
  const _DueDateChip({
    required this.title,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final bool selected;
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
          color: selected
              ? theme.colorScheme.primary
              : theme.cardColor,
          borderRadius: BorderRadius.circular(30.r),
          border: Border.all(
            color: selected
                ? theme.colorScheme.primary
                : theme.dividerColor,
          ),
        ),
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 250),
          style: theme.textTheme.bodyMedium!.copyWith(
            color: selected
                ? Colors.white
                : theme.textTheme.bodyMedium!.color,
            fontWeight: FontWeight.w600,
          ),
          child: Text(title),
        ),
      ),
    );
  }
}
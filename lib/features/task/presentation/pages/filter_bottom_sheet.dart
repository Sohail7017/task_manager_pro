import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/category_config.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_card.dart';

import '../../domain/entities/filter_entity.dart';
import '../../domain/entities/task_entity.dart';


import '../bloc/task_bloc/task_bloc.dart';
import '../widgets/category_chip.dart';
import '../widgets/due_date_filter_section.dart';
import '../widgets/filter_header.dart';
import '../widgets/status_filter_section.dart';

class FilterBottomSheet extends StatefulWidget {
  const FilterBottomSheet({
    super.key,
    required this.initialFilter,
  });

  final FilterEntity initialFilter;

  @override
  State<FilterBottomSheet> createState() =>
      _FilterBottomSheetState();
}

class _FilterBottomSheetState
    extends State<FilterBottomSheet> {

  late FilterEntity _filter;

  @override
  void initState() {
    super.initState();
    _filter = widget.initialFilter;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      child: AnimatedPadding(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: AppCard(
          margin: EdgeInsets.zero,
          padding: EdgeInsets.all(24.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [

                /// Drag Handle
                Center(
                  child: Container(
                    width: 48.w,
                    height: 5.h,
                    decoration: BoxDecoration(
                      color: theme.dividerColor,
                      borderRadius:
                      BorderRadius.circular(100.r),
                    ),
                  ),
                ),

                SizedBox(height: 24.h),

                FilterHeader(
                  onReset: () {
                    setState(() {
                      _filter =
                      const FilterEntity();
                    });
                  },
                ),

                SizedBox(height: 28.h),

                Text(
                  "Category",
                  style: theme.textTheme.titleMedium
                      ?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),

                SizedBox(height: 14.h),

                Wrap(
                  spacing: 10.w,
                  runSpacing: 10.h,
                  children: categoryItems.map((item) {
                    return CategoryChip(
                      title: item.title,
                      icon: item.icon,
                      isSelected: _filter.category == item.category,
                      onTap: () {
                        setState(() {
                          _filter = _filter.copyWith(
                            category: item.category,
                          );
                        });
                      },
                    );
                  }).toList(),
                ),

                SizedBox(height: 30.h),

                SizedBox(height: 28.h),

                StatusFilterSection(
                  selectedStatus: _filter.status,
                  onChanged: (status) {
                    setState(() {
                      _filter = _filter.copyWith(
                        status: status,
                      );
                    });
                  },
                ),

                SizedBox(height: 28.h),

                DueDateFilterSection(
                  selectedDueDate: _filter.dueDate,
                  customDate: _filter.customDate,
                  onChanged: (dueDate) {
                    setState(() {
                      _filter = _filter.copyWith(
                        dueDate: dueDate,
                      );
                    });
                  },
                  onCustomDateTap: () async {
                    final date = await showDatePicker(
                      context: context,
                      initialDate:
                      _filter.customDate ?? DateTime.now(),
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2100),
                      builder: (context, child) {
                        return Theme(
                          data: Theme.of(context).copyWith(
                            colorScheme: Theme.of(context).colorScheme,
                          ),
                          child: child!,
                        );
                      },
                    );

                    if (date == null) return;

                    setState(() {
                      _filter = _filter.copyWith(
                        dueDate: DueDateFilter.custom,
                        customDate: date,
                      );
                    });
                  },
                ),

                SizedBox(height: 32.h),
                Divider(
                  height: 40.h,
                ),

                Row(
                  children: [

                    /// Clear All
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          context
                              .read<TaskBloc>()
                              .add(ClearFilterEvent());

                          Navigator.pop(context);
                        },
                        style: OutlinedButton.styleFrom(
                          minimumSize: Size.fromHeight(54.h),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16.r),
                          ),
                        ),
                        child: const Text(
                          'Clear All',
                        ),
                      ),
                    ),

                    SizedBox(width: 14.w),

                    /// Apply
                    Expanded(
                      flex: 1,
                      child: AppButton(
                        title: "Apply Filters",
                        onPressed: () {

                          context.read<TaskBloc>().add(
                            ApplyFilterEvent(_filter),
                          );

                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 8.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
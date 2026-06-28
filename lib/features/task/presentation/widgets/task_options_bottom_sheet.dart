import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TaskOptionsBottomSheet extends StatelessWidget {
  const TaskOptionsBottomSheet({
    super.key,
    required this.onEdit,
    required this.onDelete,
  });

  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 24.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            Container(
              width: 45.w,
              height: 5.h,
              decoration: BoxDecoration(
                color: colorScheme.outline.withOpacity(.3),
                borderRadius: BorderRadius.circular(100),
              ),
            ),

            SizedBox(height: 20.h),

            Text(
              "Task Options",
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),

            SizedBox(height: 20.h),

            _optionTile(
              context,
              icon: Icons.edit_outlined,
              title: "Edit Task",
              color: colorScheme.primary,
              onTap: onEdit,
            ),

            SizedBox(height: 10.h),

            _optionTile(
              context,
              icon: Icons.delete_outline_rounded,
              title: "Delete Task",
              color: colorScheme.error,
              onTap: onDelete,
            ),

            SizedBox(height: 8.h),
          ],
        ),
      ),
    );
  }


  Widget _optionTile(BuildContext context, {
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }){
final textTheme = Theme
    .of(context)
    .textTheme;
return Material(
color: color.withOpacity(.08),
borderRadius: BorderRadius.circular(18.r),
child: InkWell(
borderRadius: BorderRadius.circular(18.r),
onTap: onTap,
child: Padding(
padding: EdgeInsets.symmetric(
horizontal: 16.w,
vertical: 16.h,
),
child: Row(
children: [

CircleAvatar(
radius: 22.r,
backgroundColor: color.withOpacity(.15),
child: Icon(
icon,
color: color,
),
),

SizedBox(width: 16.w),

Expanded(
child: Text(
title,
style: textTheme.titleSmall?.copyWith(
fontWeight: FontWeight.w600,
),
),
),

Icon(
Icons.arrow_forward_ios_rounded,
size: 16.sp,
color: Colors.grey,
),
],
),
),
),
);

}
}

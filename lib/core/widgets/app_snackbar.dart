import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task_manager/core/widgets/app_undo_snackbar.dart';

import '../../app_config/app_theme/app_colors.dart';

enum SnackBarType {
  success,
  error,
  warning,
}

class AppSnackBar {
  AppSnackBar._();

  static void show({
    required BuildContext context,
    required String message,
    SnackBarType type = SnackBarType.success,
    Duration duration = const Duration(seconds: 3),
    String? actionLabel,
    VoidCallback? onAction,
  }) {


    late IconData icon;
    late Color color;

    switch (type) {
      case SnackBarType.success:
        icon = Icons.check_circle_rounded;
        color = AppColors.success;
        break;

      case SnackBarType.error:
        icon = Icons.cancel_rounded;
        color = AppColors.error;
        break;

      case SnackBarType.warning:
        icon = Icons.warning_amber_rounded;
        color = AppColors.warning;
        break;
    }

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          duration: duration,
          behavior: SnackBarBehavior.floating,
          elevation: 0,
          backgroundColor: Colors.transparent,
          margin: EdgeInsets.symmetric(
            horizontal: 8.w,
            vertical: 10.h,
          ),
          content: _snackContent(
            context,
            icon: icon,
            color: color,
            message: message,
            actionLabel: actionLabel,
            onAction: onAction,
          ),
        ),
      );
  }

  static void showSuccess(
      BuildContext context, {
        required String message,
      }) {
    show(
      context: context,
      message: message,
      type: SnackBarType.success,
    );
  }

  static void showError(
      BuildContext context, {
        required String message,
      }) {
    show(
      context: context,
      message: message,
      type: SnackBarType.error,
    );
  }

  static void showWarning(
      BuildContext context, {
        required String message,
      }) {
    show(
      context: context,
      message: message,
      type: SnackBarType.warning,
    );
  }


  static void showUndo({
    required BuildContext context,
    required String message,
    required VoidCallback onUndo,
  }) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 5),
          margin: const EdgeInsets.all(20),
          content: AppUndoSnackbar(
            message: message,
            onUndo: onUndo,
          ),
        ),
      );
  }

  static Widget _snackContent(BuildContext context, {
    required IconData icon,
    required Color color,
    required String message,
    String? actionLabel,
    VoidCallback? onAction,
  }){
    final theme = Theme.of(context);
    return  Container(
      padding: EdgeInsets.symmetric(
        horizontal: 16.w,
        vertical: 14.h,
      ),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(22.r),

        border: Border.all(
          color: theme.brightness == Brightness.dark
              ? Colors.white.withOpacity(.06)
              : Colors.black.withOpacity(.05),
          width: 1,
        ),

        boxShadow: [

          // Soft glow
          BoxShadow(
            color: color.withOpacity(
              theme.brightness == Brightness.dark ? .22 : .12,
            ),
            blurRadius: 30,
            spreadRadius: 1,
            offset: const Offset(0, 8),
          ),

          // Main shadow
          BoxShadow(
            color: Colors.black.withOpacity(
              theme.brightness == Brightness.dark ? .45 : .10,
            ),
            blurRadius: 22,
            offset: const Offset(0, 12),
          ),

          // Top highlight (3D look)
          BoxShadow(
            color: Colors.white.withOpacity(
              theme.brightness == Brightness.dark ? .02 : .65,
            ),
            blurRadius: 2,
            offset: const Offset(0, -1),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18.r,
            backgroundColor: color.withOpacity(.12),
            child: Icon(
              icon,
              color: color,
              size: 20.sp,
            ),
          ),

          SizedBox(width: 14.w),

          Expanded(
            child: Text(
              message,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          if (actionLabel != null)
            TextButton(
              onPressed: onAction,
              child: Text(
                actionLabel!,
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
    );

  }


}


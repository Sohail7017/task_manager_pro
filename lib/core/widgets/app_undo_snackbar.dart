import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task_manager/app_config/app_theme/app_colors.dart';

class AppUndoSnackbar extends StatefulWidget {
  const AppUndoSnackbar({
    super.key,
    required this.message,
    required this.onUndo,
    this.duration = const Duration(seconds: 5),
  });

  final String message;
  final VoidCallback onUndo;
  final Duration duration;

  @override
  State<AppUndoSnackbar> createState() =>
      _AppUndoSnackbarState();
}

class _AppUndoSnackbarState
    extends State<AppUndoSnackbar> {
  late int secondsLeft;

  Timer? _timer;

  bool _undoPressed = false;

  @override
  void initState() {
    super.initState();

    secondsLeft = widget.duration.inSeconds;

    _timer = Timer.periodic(
      const Duration(seconds: 1),
          (timer) {
        if (!mounted) return;

        if (secondsLeft == 1) {
          timer.cancel();

          ScaffoldMessenger.of(context).hideCurrentSnackBar();

          return;
        }

        setState(() {
          secondsLeft--;
        });
      },
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _undo() {
    if (_undoPressed) return;

    _undoPressed = true;

    _timer?.cancel();

    widget.onUndo();

    ScaffoldMessenger.of(context).hideCurrentSnackBar();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final colorScheme = theme.colorScheme;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      padding: EdgeInsets.symmetric(
        horizontal: 10.w,
        vertical: 10.h,
      ),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(22.r),

        border: Border.all(
          color: theme.brightness == Brightness.dark
              ? Colors.white.withOpacity(.06)
              : Colors.black.withOpacity(.05),
        ),

        boxShadow: [

          BoxShadow(
            color: AppColors.error.withOpacity(
              theme.brightness == Brightness.dark ? .22 : .12,
            ),
            blurRadius: 28,
            spreadRadius: 1,
            offset: const Offset(0, 8),
          ),

          BoxShadow(
            color: Colors.black.withOpacity(
              theme.brightness == Brightness.dark ? .45 : .10,
            ),
            blurRadius: 22,
            offset: const Offset(0, 12),
          ),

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
            backgroundColor:
            AppColors.error.withOpacity(.16),
            child: Icon(
              Icons.delete_outline_rounded,
              color: AppColors.error,
              size: 22.sp,
            ),
          ),

          SizedBox(width: 14.w),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [

                Text(
                  widget.message,
                  style: theme.textTheme.titleSmall
                      ?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),

                SizedBox(height: 4.h),

                Text(
                  "$secondsLeft s",
                  style: theme.textTheme.bodySmall
                      ?.copyWith(
                    color: colorScheme.primary,
                  ),
                ),
              ],
            ),
          ),

          TextButton(
            onPressed: _undo,
            child: const Text("UNDO"),
          ),
        ],
      ),
    );
  }
}
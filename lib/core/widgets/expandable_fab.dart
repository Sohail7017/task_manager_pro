  // ignore_for_file: deprecated_member_use

  import 'dart:math' as math;

  import 'package:flutter/material.dart';
  import 'package:flutter_screenutil/flutter_screenutil.dart';

  class ExpandableFab extends StatefulWidget {
    final VoidCallback onAddTask;
    final VoidCallback onAddCategory;
    final VoidCallback onSettings;

    const ExpandableFab({
      super.key,
      required this.onAddTask,
      required this.onAddCategory,
      required this.onSettings,
    });

    @override
    State<ExpandableFab> createState() => _ExpandableFabState();
  }

  class _ExpandableFabState extends State<ExpandableFab>
      with SingleTickerProviderStateMixin {
    late final AnimationController _controller;

    late final Animation<double> _rotation;
    late final Animation<double> _fade;

    bool _isOpen = false;

    @override
    void initState() {
      super.initState();

      _controller = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 280),
        reverseDuration: const Duration(milliseconds: 220),
      );

      _rotation = Tween<double>(
        begin: 0,
        end: .125,
      ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

      _fade = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
    }

    @override
    void dispose() {
      _controller.dispose();
      super.dispose();
    }

    Future<void> _open() async {
      if (_controller.isAnimating || _isOpen) return;

      setState(() => _isOpen = true);

      await _controller.forward();
    }

    Future<void> _close() async {
      if (_controller.isAnimating || !_isOpen) return;

      await _controller.reverse();

      if (mounted) {
        setState(() => _isOpen = false);
      }
    }

    Future<void> _toggle() async {
      if (_isOpen) {
        await _close();
      } else {
        await _open();
      }
    }

    Future<void> _perform(VoidCallback action) async {
      await _close();

      if (mounted) {
        action();
      }
    }

    @override
    Widget build(BuildContext context) {
      final colors = Theme.of(context).colorScheme;

      return PopScope(
        canPop: !_isOpen,
        onPopInvokedWithResult: (_, __) async {
          if (_isOpen) {
            await _close();
          }
        },
        child: SizedBox.expand(
          child: Stack(
            children: [
              /// Overlay
              if (_isOpen)
                Positioned.fill(
                  child: FadeTransition(
                    opacity: _fade,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: _close,
                      child: Container(color: Colors.black.withOpacity(.35)),
                    ),
                  ),
                ),

              /// Menu
              Positioned(right: 35.w, bottom: 110.h, child: _buildMenu()),

              /// FAB
              Positioned(

                right: 35.w,
                bottom: MediaQuery.paddingOf(context).bottom + 10.h,
                child: AnimatedBuilder(
                  animation: _rotation,
                  builder: (_, __) {
                    return Transform.rotate(
                      angle: _rotation.value * 2 * math.pi,
                      child: FloatingActionButton(
                        heroTag: "expandableFab",
                        elevation: 8,
                        backgroundColor: _isOpen
                            ? colors.errorContainer
                            : colors.primary,
                        foregroundColor: _isOpen
                            ? colors.onErrorContainer
                            : colors.onPrimary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14.r),
                        ),
                        onPressed: _toggle,
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 180),
                          child: Icon(
                            _isOpen ? Icons.close_rounded : Icons.add_rounded,
                            key: ValueKey(_isOpen),
                            size: 28.sp,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      );
    }

    Widget _buildMenu() {
      if (!_isOpen && _controller.isDismissed) {
        return const SizedBox.shrink();
      }

      return AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisSize: MainAxisSize.min,
            children: [
              _FabMenuItem(
                label: "Add Task",
                icon: Icons.add_task_rounded,
                color: Theme.of(context).colorScheme.primary,
                progress: _controller.value,
                delay: 0.0,
                onTap: () => _perform(widget.onAddTask),
              ),

              SizedBox(height: 14.h),

              _FabMenuItem(
                label: "Add Category",
                icon: Icons.category_rounded,
                color: Colors.green,
                progress: _controller.value,
                delay: .08,
                onTap: () => _perform(widget.onAddCategory),
              ),

              SizedBox(height: 14.h),

              _FabMenuItem(
                label: "Theme",
                icon: Icons.palette_outlined,
                color: Colors.orange,
                progress: _controller.value,
                delay: .16,
                onTap: () => _perform(widget.onSettings),
              ),
            ],
          );
        },
      );
    }
  }

  class _FabMenuItem extends StatelessWidget {
    final String label;
    final IconData icon;
    final Color color;
    final double progress;
    final double delay;
    final VoidCallback onTap;

    const _FabMenuItem({
      required this.label,
      required this.icon,
      required this.color,
      required this.progress,
      required this.delay,
      required this.onTap,
    });

    @override
    Widget build(BuildContext context) {
      final opacity = ((progress - delay) / (1 - delay)).clamp(0.0, 1.0);

      final scale = Curves.easeOutBack.transform(opacity).clamp(0.0, 1.2);

      return IgnorePointer(
        ignoring: opacity < .95,
        child: Opacity(
          opacity: opacity,
          child: Transform.translate(
            offset: Offset(0, (1 - opacity) * 30),
            child: Transform.scale(
              scale: .85 + (.15 * scale),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(30.r),
                  onTap: onTap,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14.r),
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 14.w,
                            vertical: 10.h,
                          ),
                          child: Text(
                            label,
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                        ),
                      ),

                      SizedBox(width: 12.w),

                      CircleAvatar(
                        radius: 22.r,
                        backgroundColor: color,
                        child: Icon(icon, color: Colors.white, size: 20.sp),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    }
  }

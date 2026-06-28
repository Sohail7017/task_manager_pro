import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/bloc/theme_bloc.dart';
import '../../../../core/theme/bloc/theme_event.dart';

import '../../../../core/theme/bloc/theme_state.dart';


class ThemeBottomSheet extends StatelessWidget {
  const ThemeBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, state) {
        return SafeArea(
          top: false,
          child: Container(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
            decoration: BoxDecoration(
              color: colorScheme.surface,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(28),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 46,
                  height: 5,
                  decoration: BoxDecoration(
                    color: colorScheme.outlineVariant,
                    borderRadius: BorderRadius.circular(100),
                  ),
                ),

                const SizedBox(height: 20),

                Row(
                  children: [
                    Icon(
                      Icons.palette_rounded,
                      color: colorScheme.primary,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      "Choose Theme",
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                _themeCard(
                  context,
                  icon: Icons.light_mode_rounded,
                  title: "Light Theme",
                  subtitle: "Bright appearance for daytime",
                  selected: state.themeMode == ThemeMode.light,
                  onTap: () {
                    context.read<ThemeBloc>().add(
                      const ToggleThemeEvent(ThemeMode.light),
                    );

                    Navigator.pop(context);
                  },
                ),

                const SizedBox(height: 14),

                _themeCard(
                  context,
                  icon: Icons.dark_mode_rounded,
                  title: "Dark Theme",
                  subtitle: "Comfortable in low light",
                  selected: state.themeMode == ThemeMode.dark,
                  onTap: () {
                    context.read<ThemeBloc>().add(
                      const ToggleThemeEvent(ThemeMode.dark),
                    );

                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
  Widget _themeCard (BuildContext context,{
    required IconData icon,
    required String title,
    required String subtitle,
    required bool selected,
    required VoidCallback onTap,
  }){

    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        color: selected
            ? colorScheme.primaryContainer
            : colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: selected
              ? colorScheme.primary
              : Colors.transparent,
          width: 1.4,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: selected
                        ? colorScheme.primary
                        : colorScheme.surface,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon,
                    color: selected
                        ? (isDark ? Colors.white : Colors.black)
                        : colorScheme.primary,
                  ),
                ),

                const SizedBox(width: 16),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: selected
                              ? (isDark ? Colors.white : Colors.black)
                              : textTheme.titleMedium?.color,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: textTheme.bodySmall?.copyWith(
                          color: selected
                              ? (isDark ? Colors.white70 : Colors.black87)
                              : colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),

                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  child: selected
                      ? Icon(
                    Icons.check_circle_rounded,
                    key: const ValueKey("selected"),
                    color: colorScheme.primary,
                    size: 30,
                  )
                      : Icon(
                    Icons.radio_button_unchecked_rounded,
                    key: const ValueKey("unselected"),
                    color: colorScheme.outline,
                    size: 28,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

  }
}





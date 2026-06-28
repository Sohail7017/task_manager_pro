import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:task_manager/app_config/app_theme/app_colors.dart';
import 'package:task_manager/core/utils/date_time_formatter.dart';
import 'package:task_manager/core/widgets/expandable_fab.dart';

import '../../../../core/widgets/app_icon_button.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../bloc/task_bloc/task_bloc.dart';
import '../widgets/empty_task.dart';
import '../widgets/progress_card.dart';
import '../widgets/task_card.dart';
import 'package:task_manager/app_config/app_routes/routes_name.dart';

import '../widgets/task_options_bottom_sheet.dart';
import '../widgets/theme_bottom_sheet.dart';
import 'filter_bottom_sheet.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {


  @override
  void initState() {
    super.initState();
 context.read<TaskBloc>().add(LoadTasks());

  }

  String getGreeting() {
    final hour = DateTime.now().hour;

    if (hour >= 5 && hour < 12) {
      return "Good Morning";
    } else if (hour >= 12 && hour < 17) {
      return "Good Afternoon ";
    } else if (hour >= 17 && hour < 21) {
      return "Good Evening ";
    } else {
      return "Good Night ";
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme =  Theme.of(context).textTheme;
    final theme = Theme.of(context);
    return Scaffold(


      body: Stack(
        children: [
          Positioned.fill(
            child: SafeArea(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: 20.w,
                  vertical: 16.h,
                ),
                child:  Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                Row(
                children: [
                Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      getGreeting(),
                      style: textTheme.bodyMedium,
                    ),

                    SizedBox(height: 4.h),

                    Text(
                      "Sohail Khan",
                      style: textTheme.headlineSmall,
                    ),

                    SizedBox(height: 4.h),

                    Text(
                      "Let's make today productive",
                      style: textTheme.bodySmall,
                    ),
                  ],
                ),
              ),


        


              ],
            ),

                    SizedBox(height: 24),

                    BlocBuilder<TaskBloc, TaskState>(
                      buildWhen: (previous, current) =>
                      previous.progress != current.progress,
                      builder: (context, state) {
                        return ProgressCard(
                          progress: state.progress,
                        );
                      },
                    ),

                    SizedBox(height: 24),
                    Align(
                      alignment: Alignment.centerRight,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(20),
                        onTap: () => showFilterBottomSheet(context),
                        child: Container(
                          height: 46,
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          decoration: BoxDecoration(
                            gradient: theme.brightness == Brightness.dark
                                ? LinearGradient(
                              colors: [
                                const Color(0xff1D2233),
                                const Color(0xff2B3145),
                              ],
                            )
                                : LinearGradient(
                              colors: [
                                AppColors.white,
                                const Color(0xffF5F7FA),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: theme.colorScheme.primary.withOpacity(.18),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: theme.colorScheme.primary.withOpacity(.10),
                                blurRadius: 16,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.tune_rounded,
                                color: theme.colorScheme.primary,
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                "Filter",
                                style: textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),


                    SizedBox(height: 24),

                    BlocBuilder<TaskBloc, TaskState>(
                      builder: (context, state) {

                        if (state.status == TaskStatus.loading) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }

                        if (state.status == TaskStatus.failure) {
                          print(state.errorMessage);
                          return Center(
                            child: Text(state.errorMessage ?? "Something went wrong"),
                          );
                        }

                        if (state.tasks.isEmpty) {
                          return const EmptyTask();
                        }

                        return ReorderableListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          buildDefaultDragHandles: false,
                          itemCount: state.tasks.length,

                          proxyDecorator: (child, index, animation) {
                            return AnimatedBuilder(
                              animation: animation,
                              child: child,
                              builder: (context, child) {
                                final value = Curves.easeOutBack.transform(animation.value);

                                return Transform.scale(
                                  scale: 1 + (0.03 * value),
                                  child: Transform.rotate(
                                    angle: 0.015 * value,
                                    child: Material(
                                      color: Colors.transparent,
                                      elevation: 20,
                                      borderRadius: BorderRadius.circular(22.r),
                                      shadowColor: Theme.of(context)
                                          .colorScheme
                                          .primary
                                          .withOpacity(.25),
                                      child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(22.r),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Theme.of(context)
                                                  .colorScheme
                                                  .primary
                                                  .withOpacity(.12),
                                              blurRadius: 28,
                                              spreadRadius: 2,
                                            ),
                                          ],
                                        ),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(22.r),
                                          child: child,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            );
                          },

                          onReorder: (oldIndex, newIndex) {
                            context.read<TaskBloc>().add(
                              ReorderTaskEvent(
                                oldIndex: oldIndex,
                                newIndex: newIndex,
                              ),
                            );
                          },

                          itemBuilder: (context, index) {
                            final task = state.tasks[index];

                            return Dismissible(
                              key: ValueKey(task.id),
                              direction: DismissDirection.startToEnd,

                              background: ClipRRect(
                                borderRadius: BorderRadius.circular(20.r),
                                child: Container(
                                  alignment: Alignment.centerLeft,
                                  padding: const EdgeInsets.symmetric(horizontal: 15),
                                  color: AppColors.error,
                                  child: const Icon(
                                    Icons.delete,
                                    color: Colors.white,
                                    size: 30,
                                  ),
                                ),
                              ),

                                                          onDismissed: (_) {
                            final taskBloc = context.read<TaskBloc>();

                            taskBloc.add(
                              DeleteTaskEvent(
                                task: task,
                                index: index,
                              ),
                            );

                            AppSnackBar.showUndo(
                              context: context,
                              message: "Task deleted",
                              onUndo: () {
                                taskBloc.add(
                                  UndoDeleteTaskEvent(),
                                );
                              },
                            );
                                                          },

                                                          child: GestureDetector(
                            key: ValueKey(task.id),
                            onLongPressStart: (_) {
                              HapticFeedback.mediumImpact();
                            },
                            child: ReorderableDelayedDragStartListener(
                              key: ValueKey(task.id),
                              index: index,
                              child: Padding(
                                padding: EdgeInsets.only(bottom: 5.h),
                                child: TaskCard(
                                  title: task.title,
                                  description: task.description,
                                  category: task.category.name,
                                  priority: task.priority.name,
                                  date: DateTimeFormatter.formatDate(task.dueDate),
                                  time: DateTimeFormatter.formatTime(task.reminderTime),
                                  isCompleted: task.isCompleted,

                                  onChanged: (value) {
                                    if (task.id == null) return;

                                    context.read<TaskBloc>().add(
                                      ToggleTaskEvent(
                                        id: task.id!,
                                        isCompleted: value ?? false,
                                      ),
                                    );
                                  },

                                  onMoreTap: () {
                                    showModalBottomSheet(
                                      context: context,
                                      backgroundColor: Theme.of(context).colorScheme.surface,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.vertical(
                                          top: Radius.circular(28.r),
                                        ),
                                      ),
                                      builder: (_) {
                                        return TaskOptionsBottomSheet(
                                          onEdit: () {
                                            context.pop();

                                            context.push(
                                              RouteNames.addEditTask,
                                              extra: {
                                                "task": task,
                                                "isEdit": true,
                                              },
                                            );
                                          },

                                        );
                                      },
                                    );
                                  },
                                ),
                              ),
                            ),
                                                          ),);
                          },
                        );
                      },
                    )




                    // Task List
                  ],
                ),
              ),
            ),
          ),


          ExpandableFab(
              onAddTask: (){
                context.push(RouteNames.addEditTask);
              },
              onAddCategory: (){},
              onSettings: (){
                showModalBottomSheet(
                  context: context,
                  backgroundColor: Colors.transparent,
                  isScrollControlled: true,
                  builder: (_) => const ThemeBottomSheet(),
                );
              }),



        ],
      ),



      /*floatingActionButton: AppFab(
        onAddTask: (){
          context.push(RouteNames.addEditTask);
        },
        onQuickTask: () {},
        onAddCategory: () {},
      ),*/

    );
  }


  Future<void> showFilterBottomSheet(
      BuildContext context,
      ) {
    final bloc = context.read<TaskBloc>();

    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return BlocProvider.value(
          value: bloc,
          child: FilterBottomSheet(
            initialFilter: bloc.state.filter,
          ),
        );
      },
    );
  }
}
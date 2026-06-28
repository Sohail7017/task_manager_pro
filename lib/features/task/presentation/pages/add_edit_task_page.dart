import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:task_manager/core/utils/validations.dart';
import 'package:task_manager/core/widgets/app_button.dart';

import '../../../../app_config/app_theme/app_colors.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../domain/entities/task_entity.dart';
import '../bloc/task_bloc/task_bloc.dart';
import '../widgets/category_chip.dart';
import '../widgets/priority_card.dart';

class AddEditTaskPage extends StatefulWidget {

  const AddEditTaskPage({super.key,});

  @override
  State<AddEditTaskPage> createState() => _AddEditTaskPageState();
}

class _AddEditTaskPageState extends State<AddEditTaskPage>
    with TickerProviderStateMixin {
  late AnimationController _controller;

  late Animation<double> fadeAnimation;

  late Animation<Offset> slideAnimation;

  String selectedPriority = "Medium";
  String selectedCategory = "Work";
  DateTime dueDate = DateTime.now();
  TimeOfDay reminderTime = TimeOfDay.now();
  bool completed = false;

  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
   TaskEntity? task;
   bool isEdit = false;
  bool _isInitialized = false;
  final _formKey = GlobalKey<FormState>();

  final categories = [
    {"title": "Work", "icon": Icons.work_history_outlined},
    {"title": "Personal", "icon": Icons.person_outline},
    {"title": "Study", "icon": Icons.menu_book_outlined},
    {"title": "Health", "icon": Icons.favorite_border},
  ];

  final priorities = [
    {"title": "Low", "color": AppColors.success},
    {"title": "Medium", "color": AppColors.warning},
    {"title": "High", "color": AppColors.error},
  ];

  @override
  void initState() {
    super.initState();


    _initializeAnimations();
    _initializeTask();
  }

  void _initializeAnimations() {
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );

    slideAnimation = Tween<Offset>(
      begin: const Offset(0, .15),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutCubic,
      ),
    );

    _controller.forward();
  }
  void _initializeTask() {
    if (task == null) return;

    final currentTask = task!;

    titleController.text = currentTask.title;
    descriptionController.text = currentTask.description;

    selectedCategory = _categoryToString(currentTask.category);
    selectedPriority = _priorityToString(currentTask.priority);

    dueDate = currentTask.dueDate ?? DateTime.now();
    completed = currentTask.isCompleted;
    reminderTime = task!.reminderTime != null
        ? TimeOfDay.fromDateTime(task!.reminderTime!)
        : TimeOfDay.now();
  }






  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (_isInitialized) return;
    _isInitialized = true;

    final arg = GoRouterState.of(context).extra as Map<String, dynamic>?;

    if (arg != null) {
      task = arg["task"] as TaskEntity?;
      isEdit = arg["isEdit"] as bool? ?? false;
    }

    _initializeTask();
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    _controller.dispose();
    super.dispose();
  }

  String _categoryToString(TaskCategory category) {
    return category.name[0].toUpperCase() +
        category.name.substring(1);
  }

  String _priorityToString(TaskPriority priority) {
    return priority.name[0].toUpperCase() +
        priority.name.substring(1);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
        ),
      ),

      body: FadeTransition(
        opacity: fadeAnimation,
        child: SlideTransition(
          position: slideAnimation,
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(  isEdit ? "Edit Task" : "Add New Task", style: theme.textTheme.headlineMedium),

                  SizedBox(height: 6.h),

                  Text(
                    isEdit
                        ? "Update your task details"
                        : "Create something productive today",
                    style: theme.textTheme.bodyMedium,
                  ),

                  SizedBox(height: 30.h),

                  Text("Task Title", style: theme.textTheme.titleMedium),

                  SizedBox(height: 10.h),

                  AppTextField(
                    controller: titleController,
                    labelText: "Task Title",
                    hintText: "Enter task title",
                    prefixIcon: const Icon(Icons.task_alt_rounded),
                    textInputAction: TextInputAction.next,
                    validator: Validations.validateTitle,
                  ),

                  SizedBox(height: 22.h),
                  Text("Description", style: theme.textTheme.titleMedium),

                  SizedBox(height: 10.h),

                  AppTextField(
                    controller: descriptionController,
                    labelText: "Description",
                    hintText: "Write task description...",
                    maxLines: 5,
                    keyboardType: TextInputType.multiline,
                    textInputAction: TextInputAction.newline,
                    validator: Validations.validateDescription,
                  ),

                  SizedBox(height: 22.h),
                  Text("Category", style: theme.textTheme.titleMedium),

                  SizedBox(height: 14.h),
                  SizedBox(
                    height: 46.h,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: categories.length,
                      separatorBuilder: (_, __) => SizedBox(width: 12.w),
                      itemBuilder: (context, index) {
                        final item = categories[index];

                        return CategoryChip(
                          title: item["title"] as String,
                          icon: item["icon"] as IconData,
                          isSelected: selectedCategory == item["title"],
                          onTap: () {
                            setState(() {
                              selectedCategory = item["title"] as String;
                            });
                          },
                        );
                      },
                    ),
                  ),

                  SizedBox(height: 28.h),

                  Text("Priority", style: theme.textTheme.titleMedium),

                  SizedBox(height: 14.h),

                  Row(
                    children: List.generate(priorities.length, (index) {
                      final item = priorities[index];

                      return Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(
                            right: index == priorities.length - 1 ? 0 : 12,
                          ),
                          child: PriorityCard(
                            title: item["title"] as String,
                            color: item["color"] as Color,
                            selected: selectedPriority == item["title"],
                            onTap: () {
                              setState(() {
                                selectedPriority = item["title"] as String;
                              });
                            },
                          ),
                        ),
                      );
                    }),
                  ),

                  SizedBox(height: 28.h),

                  infoTile(
                    icon: Icons.calendar_today_rounded,
                    title: "Due Date",
                    value: DateFormat('dd MMM yyyy').format(dueDate),
                    onTap: () => selectDate(context),
                  ),

                  SizedBox(height: 16.h),

                  infoTile(
                    icon: Icons.access_time_rounded,
                    title: "Reminder",
                    value: reminderTime.format(context),
                    onTap: () => selectTime(context),
                  ),

                  SizedBox(height: 20.h),

                  SwitchListTile(
                    value: completed,
                    contentPadding: EdgeInsets.zero,
                    title: const Text("Mark as Completed"),
                    onChanged: (v) {
                      setState(() {
                        completed = v;
                      });
                    },
                  ),

                  SizedBox(height: 40.h),

                  BlocConsumer<TaskBloc, TaskState>(
                    listener: (context, state) {
                      if (state.status == TaskStatus.success) {
                        AppSnackBar.showSuccess(
                          context,
                          message: "Task Added Successfully",
                        );
                      context.pop();
                      }

                      if (state.status == TaskStatus.failure) {
                        AppSnackBar.showError(
                          context,
                          message: state.errorMessage ?? "Something went wrong",
                        );

                      }
                    },
                    builder: (context, state) {
                      return TweenAnimationBuilder<double>(
                        tween: Tween(begin: .9, end: 1),
                        duration: const Duration(milliseconds: 700),
                        curve: Curves.elasticOut,
                        builder: (_, value, child) {
                          return Transform.scale(
                            scale: value,
                            child: child,
                          );
                        },
                        child: SizedBox(
                          width: double.infinity,
                          child: AppButton(
                            icon: Icons.check,
                            title: isEdit
                                ? "Update Task"
                                : "Save Task",
                            isLoading: state.status == TaskStatus.loading,
                            onPressed: state.status == TaskStatus.loading
                                ? null
                                : (){
                              if(_formKey.currentState!.validate()){
                                _onSaveTask();
                              }
                            },
                          ),
                        ),
                      );
                    },
                  ),

                  SizedBox(height: 30.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget infoTile({
    required IconData icon,
    required String title,
    required String value,
    required VoidCallback onTap,
  }) {
    return ListTile(
      onTap: onTap,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      tileColor: Theme.of(context).cardColor,
      leading: Icon(icon),
      title: Text(title),
      subtitle: Text(value),
      trailing: const Icon(Icons.chevron_right),
    );
  }

  Future<void> selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        dueDate = picked;
      });
    }
  }

  Future<void> selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (picked != null) {
      setState(() {
        reminderTime = picked;
      });
    }
  }




  void _onSaveTask() {
    final task = _buildTask();

    if (isEdit) {
      context.read<TaskBloc>().add(
        UpdateTaskEvent(task),
      );
    } else {
      context.read<TaskBloc>().add(
        AddTaskEvent(task),
      );
    }
  }


  TaskEntity _buildTask() {
    return TaskEntity(
      id: task?.id,
      title: titleController.text.trim(),
      description: descriptionController.text.trim(),
      category: TaskCategory.values.firstWhere(
            (e) => e.name.toLowerCase() == selectedCategory.toLowerCase(),
      ),
      priority: TaskPriority.values.firstWhere(
            (e) => e.name.toLowerCase() == selectedPriority.toLowerCase(),
      ),
      dueDate: dueDate,
      hasReminder: true,
      reminderTime: DateTime(
        dueDate.year,
        dueDate.month,
        dueDate.day,
        reminderTime.hour,
        reminderTime.minute,
      ),
      isCompleted: completed,
      createdAt: task?.createdAt ?? DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }
}

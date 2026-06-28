import 'package:flutter/material.dart';

import '../../features/task/domain/entities/task_entity.dart';

class CategoryItem {
  final TaskCategory category;
  final String title;
  final IconData icon;

  const CategoryItem({
    required this.category,
    required this.title,
    required this.icon,
  });
}

const categoryItems = [
  CategoryItem(
    category: TaskCategory.work,
    title: 'Work',
    icon: Icons.work_outline,
  ),
  CategoryItem(
    category: TaskCategory.personal,
    title: 'Personal',
    icon: Icons.person_outline,
  ),
  CategoryItem(
    category: TaskCategory.study,
    title: 'Study',
    icon: Icons.school_outlined,
  ),
  CategoryItem(
    category: TaskCategory.health,
    title: 'Health',
    icon: Icons.favorite_outline,
  ),
  CategoryItem(
    category: TaskCategory.other,
    title: 'Other',
    icon: Icons.more_horiz,
  ),
];
import 'package:flutter/material.dart';

class Habit {
  final String id;
  final String name;
  final String frequency;
  final IconData icon;
  final Color color;
  final String? reminderTime;
  final int daysCompleted;
  final int totalDays;
  final double progress;

  Habit({
    required this.id,
    required this.name,
    required this.frequency,
    required this.icon,
    required this.color,
    this.reminderTime,
    required this.daysCompleted,
    required this.totalDays,
    required this.progress,
  });
}

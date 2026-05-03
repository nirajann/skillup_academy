import 'package:flutter/material.dart';

class Course {
  final String title;
  final String category;
  final int duration;
  final String instructor;
  final String time;
  final String joining;
  final IconData icon;
  final String description;
  final int progress;
  final int totalLessons;
  final int completedLessons;
  final bool hasUnreadUpdate;
  final String videoUrl;

  const Course({
    required this.title,
    required this.category,
    required this.duration,
    required this.instructor,
    required this.time,
    required this.joining,
    required this.icon,
    required this.description,
    required this.progress,
    required this.totalLessons,
    required this.completedLessons,
    required this.hasUnreadUpdate,
    required this.videoUrl,
  });

  bool get isCompleted => progress >= 100;
}
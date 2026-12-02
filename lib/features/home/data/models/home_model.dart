import 'package:flutter/material.dart';

enum HomeNavigationTab { home, journey, social, profile }

class UserModel {
  final String name;
  final String level;
  final String title;

  const UserModel({
    this.name = 'Aryan',
    this.level = 'Level 1',
    this.title = 'Explorer',
  });

  String get greeting => '👋 Hi, $name';
  String get levelSubtitle => '$level • $title';
}

class CareerJourneyModel {
  final String title;
  final String progressText;
  final int percentage;

  const CareerJourneyModel({
    this.title = 'Your Career Journey',
    this.progressText = 'Month 1 of 6',
    this.percentage = 17,
  });

  double get progressRatio => percentage / 100.0;
}

class WeeklyFocusModel {
  final String label;
  final String title;
  final String description;

  const WeeklyFocusModel({
    this.label = "THIS WEEK'S FOCUS",
    this.title = 'Session 2: Career Clarity',
    this.description = 'Understand your interests and explore possible paths.',
  });
}

class QuickAccessItemModel {
  final String title;
  final IconData icon;
  final Color iconColor;
  final Color backgroundColor;

  const QuickAccessItemModel({
    required this.title,
    required this.icon,
    required this.iconColor,
    required this.backgroundColor,
  });
}

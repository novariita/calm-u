import 'package:flutter/material.dart';

class CopingModel {
  final IconData icon;
  final Color color;
  final String title;
  final String description;
  final int duration;

  const CopingModel({
    required this.icon,
    required this.color,
    required this.title,
    required this.description,
    required this.duration,
  });
}
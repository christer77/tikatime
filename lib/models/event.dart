import 'package:flutter/material.dart';

class Event {
  final String id;
  final String title;
  final DateTime targetDate;
  final String? description;
  final Color color;

  Event({
    required this.id,
    required this.title,
    required this.targetDate,
    this.description,
    this.color = Colors.blue,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'targetDate': targetDate.toIso8601String(),
      'description': description,
      'color': color.value,
    };
  }

  factory Event.fromMap(Map<String, dynamic> map) {
    return Event(
      id: map['id'],
      title: map['title'],
      targetDate: DateTime.parse(map['targetDate']),
      description: map['description'],
      color: Color(map['color']),
    );
  }
}
import 'package:material_ui/material_ui.dart';

class Task {
  final String id;
  final String title;
  final String description;
  final TimeOfDay? time;
  final bool isDone;

  const Task({
    required this.id,
    required this.title,
    this.description = '',
    this.time,
    this.isDone = false,
  });

  Task copyWith({bool? isDone}) => Task(
    id: id,
    title: title,
    description: description,
    time: time,
    isDone: isDone ?? this.isDone,
  );
}

/// Formats a [TimeOfDay] like "9:05 AM".
String formatTime(TimeOfDay time) {
  final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
  final minute = time.minute.toString().padLeft(2, '0');
  final period = time.period == DayPeriod.am ? 'AM' : 'PM';
  return '$hour:$minute $period';
}

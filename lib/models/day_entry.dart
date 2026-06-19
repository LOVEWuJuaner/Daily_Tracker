import 'task_row.dart';

class DayEntry {
  final String date;
  String wakeUpTime;
  String sleepTime;
  String reflection;
  String plan;
  String otherNotes;
  final Map<String, List<TaskRow>> tasks;

  DayEntry({
    required this.date,
    this.wakeUpTime = '',
    this.sleepTime = '',
    this.reflection = '',
    this.plan = '',
    this.otherNotes = '',
    Map<String, List<TaskRow>>? tasks,
  }) : tasks = tasks ?? {
          'morning': [TaskRow()],
          'afternoon': [TaskRow()],
          'evening': [TaskRow()],
          'other': [TaskRow()],
        };

  Map<String, dynamic> toMap() {
    return {
      'date': date,
      'wake_up_time': wakeUpTime,
      'sleep_time': sleepTime,
      'reflection': reflection,
      'plan': plan,
      'other_notes': otherNotes,
    };
  }

  factory DayEntry.fromMap(Map<String, dynamic> map) {
    return DayEntry(
      date: map['date'],
      wakeUpTime: map['wake_up_time'] ?? '',
      sleepTime: map['sleep_time'] ?? '',
      reflection: map['reflection'] ?? '',
      plan: map['plan'] ?? '',
      otherNotes: map['other_notes'] ?? '',
    );
  }
}

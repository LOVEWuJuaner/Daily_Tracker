class TaskRow {
  String thing;
  String estimatedTime;
  bool completed;

  TaskRow({
    this.thing = '',
    this.estimatedTime = '',
    this.completed = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'thing': thing,
      'estimated_time': estimatedTime,
      'completed': completed ? 1 : 0,
    };
  }

  factory TaskRow.fromMap(Map<String, dynamic> map) {
    return TaskRow(
      thing: map['thing'] ?? '',
      estimatedTime: map['estimated_time'] ?? '',
      completed: (map['completed'] ?? 0) == 1,
    );
  }

  TaskRow copyWith({String? thing, String? estimatedTime, bool? completed}) {
    return TaskRow(
      thing: thing ?? this.thing,
      estimatedTime: estimatedTime ?? this.estimatedTime,
      completed: completed ?? this.completed,
    );
  }
}

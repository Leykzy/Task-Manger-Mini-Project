import 'dart:convert';

class Task {
  String title;
  String? description;
  DateTime? duetime;
  bool iscompleted;

  Task({
    required this.title,
    this.description,
    this.duetime,
    this.iscompleted = false,
  });
  void togglecompleted() {
    iscompleted = !iscompleted;
  }

  @override
  String toString() {
    return 'Title: $title\n'
        'Description: ${description ?? "No description"}\n'
        'Due: ${duetime?.toLocal() ?? "No due date"}\n'
        'Status: ${iscompleted ? "Completed" : "Pending"}\n';
  }

  Map<String, dynamic> toJson() => {
    'title': title,
    'description': description,
    'dueTime': duetime?.toIso8601String(),
    'isCompleted': iscompleted,
  };
  factory Task.fromJson(Map<String, dynamic> json) => Task(
    title: json['title'],
    description: json['description'],
    duetime: json['dueTime'] != null ? DateTime.parse(json['dueTime']) : null,
    iscompleted: json['isCompleted'] ?? false,
  );
}

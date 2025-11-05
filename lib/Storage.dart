import 'Task.dart';
import 'dart:io';
import 'dart:convert';

const String filePath = 'tasks.json';

Future<void> saveTasks(List<Task> tasks) async {
  final file = File(filePath);
  final jsonList = tasks.map((task) => task.toJson()).toList();
  await file.writeAsString(jsonEncode(jsonList));
  await Future.delayed(Duration(seconds: 2)); // Simulate delay
}

Future<List<Task>> loadTasks() async {
  final file = File(filePath);
  if (!await file.exists()) return [];
  final content = await file.readAsString();
  final List<dynamic> jsonList = jsonDecode(content);
  return jsonList.map((json) => Task.fromJson(json)).toList();
}

Future<void> checkReminders(List<Task> tasks, bool running) async {
  running = true;
  while (running) {
    DateTime now = DateTime.now();
    for (Task task in tasks) {
      if (task.duetime != null &&
          !task.iscompleted &&
          task.duetime!.difference(now).inSeconds <= 60 &&
          task.duetime!.difference(now).inSeconds > 0) {
        print("🔔 Reminder: '${task.title}' is due at ${task.duetime}");
      }
    }
    await Future.delayed(Duration(seconds: 30));
  }
}

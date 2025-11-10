import 'Task.dart';
import 'dart:io';

//change 1 2nd commit
class TaskManager {
  List<Task> tasks = [];
  int get taskLengths => tasks.length;

  void addTask(Task taskObj) {
    tasks.add(taskObj);
    print("Task '${taskObj.title}' added.");
  }

  void deleteTask(int index) {
    if (index >= 0 && index < tasks.length) {
      print("Task '${tasks[index].title}' removed.");
      tasks.removeAt(index);
    } else {
      print("Invalid task number.");
    }
  }

  void displayTasks() {
    if (tasks.isEmpty) {
      print("No tasks available.");
    } else {
      for (int i = 0; i < tasks.length; i++) {
        print("Task ${i + 1}:\n${tasks[i]}\n");
      }
    }
  }

  void editTask(int index) {
    if (index < 0 || index >= tasks.length) {
      print("Invalid task number.");
      return;
    }

    Task task = tasks[index];

    print("Editing Task: ${task.title}");

    print("Enter new title (leave blank to keep current):");
    String? newTitle = stdin.readLineSync()?.trim();
    if (newTitle != null && newTitle.isNotEmpty) {
      task.title = newTitle;
    }

    print("Enter new description (leave blank to keep current):");
    String? newDesc = stdin.readLineSync()?.trim();
    if (newDesc != null && newDesc.isNotEmpty) {
      task.description = newDesc;
    }

    print("Enter new due date (YYYY-MM-DD HH:MM) or leave blank:");
    String? newDue = stdin.readLineSync()?.trim();
    if (newDue != null && newDue.isNotEmpty) {
      try {
        String formattedInput = newDue.replaceAll(' ', 'T');
        task.duetime = DateTime.parse(formattedInput);
      } catch (e) {
        print("Invalid date format. Keeping old due date.");
      }
    }

    print("Mark as completed? (y/n):");
    String? complete = stdin.readLineSync()?.trim().toLowerCase();
    if (complete == 'y') {
      task.iscompleted = true;
    } else if (complete == 'n') {
      task.iscompleted = false;
    }

    print("Task updated.");
  }
}

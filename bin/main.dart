import 'package:mini_project/Storage.dart';
import 'package:mini_project/Task.dart';
import 'package:mini_project/Task_manager.dart' as task_system;
import 'dart:io';

void main() async {
  task_system.TaskManager manager = task_system.TaskManager();
  bool running = true;
  print("Welcome to Task Manager!");
  while (running) {
    checkReminders(manager.tasks, running);
    print("\n ----- Task Manager ----");
    print("1. Add task");
    print("2. View task");
    print("3. Remove task");
    print("4. Edit task");
    print("5. Exit");
    print(""); // Empty line for readability

    String? choice = stdin.readLineSync();

    if (choice == null || choice.trim().isEmpty) {
      print("No input received. Please try again.");
      continue;
    }

    switch (choice.trim()) {
      case '1':
        print("\nEnter Task Title:");
        String? titleInput = stdin.readLineSync();
        String title = (titleInput?.trim().isEmpty ?? true)
            ? "Untitled"
            : titleInput!.trim();

        print("Enter Description (optional):");
        String? description = stdin.readLineSync()?.trim();

        if (description?.isEmpty ?? true) {
          description = null;
        }

        print("Enter Due Date (YYYY-MM-DD HH:MM) or leave blank:");
        String? dueInput = stdin.readLineSync()?.trim();
        DateTime? dueDate;

        if (dueInput != null && dueInput.isNotEmpty) {
          try {
            // Replace space with 'T' to make it ISO 8601 compliant
            String formattedInput = dueInput.replaceAll(' ', 'T');
            dueDate = DateTime.parse(formattedInput);
            print("✓ Due date set: ${dueDate.toString().split('.')[0]}");
          } catch (e) {
            print(
              "✗ Invalid date format. Please use YYYY-MM-DD HH:MM (e.g., 2025-10-15 14:30)",
            );
            print("Skipping due date.");
          }
        }
        manager.addTask(
          Task(title: title, description: description, duetime: dueDate),
        );
        print("Saving Task....");
        await saveTasks(manager.tasks);
        print("✓ Task saved successfully!");
        break;

      case '2':
        manager.tasks = await loadTasks();
        print("\n--- Your Tasks ---");
        manager.displayTasks();
        break;

      case '3':
        manager.tasks = await loadTasks();
        if (manager.tasks.isEmpty) {
          print("They are no available tasks");
          break;
        }
        print("\n--- Your Tasks ---");
        manager.displayTasks();
        print("\nEnter the task number to remove:");

        String? indexInput = stdin.readLineSync();
        int index = int.tryParse(indexInput?.trim() ?? '') ?? -1;
        if (index > 0 && index <= manager.tasks.length) {
          manager.deleteTask(index - 1);
          print("✓ Task removed successfully!");
          await saveTasks(manager.tasks);
        } else {
          print("✗ Invalid task number.");
        }
        break;

      case '4':
        manager.displayTasks();
        print("Enter task number to edit:");
        int index = int.tryParse(stdin.readLineSync() ?? '') ?? -1;
        if (index > 0 && index <= manager.tasks.length) {
          manager.editTask(index - 1);
        } else {
          print("✗ Invalid task number.");
        }
        await saveTasks(manager.tasks);
        break;

      case '5':
        print("\nExiting Task Manager. Goodbye!");
        running = false;
        break;

      default:
        print("✗ Invalid choice. Please enter a number between 1-4.");
    }
  }
}

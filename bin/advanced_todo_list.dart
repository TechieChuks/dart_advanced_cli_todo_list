import 'dart:io';

void main() {
  List<Map<String, String>> tasks = [];
  bool running = true;

  print("=== Advanced CLI Todo List ===");

  while (running) {
    print("\nCommands: add, remove, list, complete, exit");
    stdout.write("Enter command: ");
    String? command = stdin.readLineSync()?.toLowerCase();

    switch (command) {
      case "add":
        stdout.write("Enter task title: ");
        String? title = stdin.readLineSync();
        if (title != null && title.isNotEmpty) {
          tasks.add({"title": title, "status": "pending"});
          print("Task added!");
        } else {
          print("No task entered.");
        }
        break;

      case "remove":
        stdout.write("Enter task number to remove: ");
        String? input = stdin.readLineSync();
        try {
          int index = int.parse(input!) - 1;
          String removed = tasks.removeAt(index)["title"]!;
          print("Removed task: $removed");
        } catch (e) {
          print("Invalid input or task number out of range.");
        }
        break;

      case "list":
        if (tasks.isEmpty) {
          print("No tasks found.");
        } else {
          print("Your Tasks:");
          for (int i = 0; i < tasks.length; i++) {
            print("${i + 1}. ${tasks[i]['title']} [${tasks[i]['status']}]");
          }
        }
        break;

      case "complete":
        stdout.write("Enter task number to mark as complete: ");
        String? input2 = stdin.readLineSync();
        try {
          int index = int.parse(input2!) - 1;
          tasks[index]['status'] = "done";
          print("Task marked complete: ${tasks[index]['title']}");
        } catch (e) {
          print("Invalid input or task number out of range.");
        }
        break;

      case "exit":
        running = false;
        print("Exiting Todo List. Goodbye!");
        break;

      default:
        print("Invalid command. Try again.");
    }
  }
}

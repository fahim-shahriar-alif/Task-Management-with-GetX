import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controllers/task_controller.dart';

class TaskHomePage extends StatelessWidget {
  const TaskHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final TaskController controller = Get.put(TaskController());
    final titleController = TextEditingController();
    final descController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Task Manager"),
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.taskList.isEmpty) {
          return const Center(child: Text("No tasks yet. Add one!"));
        }
        return ListView.builder(
          padding: const EdgeInsets.only(bottom: 100),
          itemCount: controller.taskList.length,
          itemBuilder: (context, index) {
            final task = controller.taskList[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                leading: Obx(() => Checkbox(
                  value: task.isDone.value,
                  onChanged: (_) => controller.toggleTaskStatus(index),
                )),
                title: Text(
                  task.title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    decoration: task.isDone.value
                        ? TextDecoration.lineThrough
                        : null,
                  ),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(task.description),
                    const SizedBox(height: 4),
                    Obx(() => Chip(
                      label: Text(task.isDone.value ? 'Done' : 'Pending'),
                      backgroundColor: task.isDone.value
                          ? Colors.green[100]
                          : Colors.orange[100],
                    )),
                  ],
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () => controller.deleteTask(index),
                ),
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.defaultDialog(
            title: "Add Task",
            titleStyle: const TextStyle(fontWeight: FontWeight.bold),
            radius: 10,
            content: Column(
              children: [
                TextField(
                  controller: titleController,
                  decoration: const InputDecoration(
                    labelText: 'Task Title',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: descController,
                  decoration: const InputDecoration(
                    labelText: 'Description',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    if (titleController.text.trim().isNotEmpty) {
                      controller.addTask(
                        titleController.text.trim(),
                        descController.text.trim(),
                      );
                      titleController.clear();
                      descController.clear();
                      Get.back();
                    }
                  },
                  child: const Text("Add Task"),
                ),
              ],
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

import 'package:get/get.dart';

class Task {
  String title;
  String description;
  RxBool isDone = false.obs;

  Task({required this.title, required this.description});
}

class TaskController extends GetxController {
  var taskList = <Task>[].obs;

  void addTask(String title, String desc) {
    taskList.add(Task(title: title, description: desc));
  }

  void deleteTask(int index) {
    taskList.removeAt(index);
  }

  void toggleTaskStatus(int index) {
    taskList[index].isDone.toggle();
  }
}

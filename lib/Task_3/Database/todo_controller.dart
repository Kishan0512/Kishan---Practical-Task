import 'dart:async';
import 'package:get/get.dart';

import '../model/todo_model.dart';

class TodoController extends GetxController {
  RxList<TodoModel> todos = <TodoModel>[].obs;
  RxList<TodoModel> searchTodos = <TodoModel>[].obs;

  final Map<int, Timer> timers = {};

  /// Play / Resume
  void playTimer(int index) {
    if (timers.containsKey(index)) return;

    todos[index] = todos[index].copyWith(status: "In-Progress");

    timers[index] = Timer.periodic(
      const Duration(seconds: 1),
          (timer) {
        TodoModel todo = todos[index];

        int min = todo.remainMin;
        int sec = todo.remainSec;

        if (min == 0 && sec == 0) {
          timer.cancel();
          timers.remove(index);

          todos[index] = todo.copyWith(status: "Done");
          return;
        }

        if (sec == 0) {
          min--;
          sec = 59;
        } else {
          sec--;
        }

        todos[index] = todo.copyWith(
          remainMin: min,
          remainSec: sec,
          status: "In-Progress",
        );
      },
    );
  }

  /// Pause
  void pauseTimer(int index) {
    timers[index]?.cancel();
    timers.remove(index);

    todos[index] = todos[index].copyWith(
      status: "In-Progress (Paused)",
    );
  }

  /// Stop & Reset
  void stopTimer(int index) {
    timers[index]?.cancel();
    timers.remove(index);

    TodoModel todo = todos[index];

    todos[index] = todo.copyWith(
      remainMin: todo.min,
      remainSec: todo.sec,
      status: "In-Progress",
    );
  }

  void setTodos(List<TodoModel> list) {
    todos.value = list;
    searchTodos.value = List.from(list);
  }

  void searchTodo(String query) {
    if (query.trim().isEmpty) {
      searchTodos.value = List.from(todos);
      return;
    }

    searchTodos.value = todos.where((todo) {
      return todo.title.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }
  @override
  void onClose() {
    for (final timer in timers.values) {
      timer.cancel();
    }
    timers.clear();
    super.onClose();
  }
}
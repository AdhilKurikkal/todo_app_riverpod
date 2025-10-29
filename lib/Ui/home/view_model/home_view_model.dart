import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/models/todo_model.dart';

final todoListProvider = NotifierProvider<HomeViewModel, List<Todo>>(
  HomeViewModel.new,
);

class HomeViewModel extends Notifier<List<Todo>> {
  @override
  List<Todo> build() {
    return [];
  }

  // add
  void addTodo(String title) {
    state = [...state, Todo(title: title)];
  }

  //toggle
  void toggleTodo(int index) {
    state = [
      for (int i = 0; i < state.length; i++)
        if (i == index)
          Todo(title: state[i].title, isDone: !state[i].isDone)
        else
          state[i],
    ];
  }

  //remove
  void removeTodo(int index) {
    state = [...state]..removeAt(index);
  }

  //get completed todos
  int get completedCount => state.where((t) => t.isDone).length;
}

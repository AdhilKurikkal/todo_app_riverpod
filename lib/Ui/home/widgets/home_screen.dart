import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_riverpod/Ui/home/view_model/home_view_model.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final TextEditingController controller = TextEditingController();

    final todoList = ref.watch(todoListProvider);
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemBuilder: (context, index) {
                final todo = todoList[index];
                return ListTile(
                  leading: Checkbox(
                    value: todo.isDone,
                    onChanged: (_) =>
                        ref.read(todoListProvider.notifier).toggleTodo(index),
                  ),
                  title: Text(todo.title),
                  trailing: IconButton(
                    onPressed: () =>
                        ref.read(todoListProvider.notifier).removeTodo(index),
                    icon: Icon(Icons.delete),
                  ),
                );
              },
              itemCount: todoList.length,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: "Add a todo",
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () => ref
                      .read(todoListProvider.notifier)
                      .addTodo(controller.text),
                  child: Icon(Icons.send),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

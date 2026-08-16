// 4. Build a StatefulWidget-based to-do list app where each item can be added, marked complete (using setState), and removed, ensuring proper use of didUpdateWidget when the list is passed from a parent widget.
import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: TodoListParent()));

class TodoListParent extends StatefulWidget {
  const TodoListParent({super.key});

  @override
  State<TodoListParent> createState() => _TodoListParentState();
}

class _TodoListParentState extends State<TodoListParent> {
  final List<String> _tasks = [];
  final TextEditingController _controller = TextEditingController();

  void _addTask() {
    if (_controller.text.isNotEmpty) {
      setState(() {
        _tasks.add(_controller.text);
        _controller.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('To-Do List')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(child: TextField(controller: _controller, decoration: const InputDecoration(hintText: 'Enter task'))),
                IconButton(icon: const Icon(Icons.add), onPressed: _addTask),
              ],
            ),
          ),
          Expanded(child: TodoListView(tasks: List.from(_tasks))),
        ],
      ),
    );
  }
}

class TodoListView extends StatefulWidget {
  final List<String> tasks;
  const TodoListView({super.key, required this.tasks});

  @override
  State<TodoListView> createState() => _TodoListViewState();
}

class _TodoListViewState extends State<TodoListView> {
  late List<String> _currentTasks;

  @override
  void initState() {
    super.initState();
    _currentTasks = widget.tasks;
  }

  @override
  void didUpdateWidget(covariant TodoListView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.tasks != widget.tasks) {
      _currentTasks = widget.tasks;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _currentTasks.length,
      itemBuilder: (context, index) {
        return ListTile(
          title: Text(_currentTasks[index]),
          trailing: IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () => setState(() => _currentTasks.removeAt(index)),
          ),
        );
      },
    );
  }
}

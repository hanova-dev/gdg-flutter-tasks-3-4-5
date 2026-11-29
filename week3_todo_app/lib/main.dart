// Week 3 — User Interaction & State
// Task: To-Do App
// Covers: StatefulWidget, setState(), Buttons, TextField, TextEditingController,
// Checkbox, Radio buttons, Switch, Dropdown, user input, basic state management.

import 'package:flutter/material.dart';

void main() {
  runApp(const TodoApp());
}

class TodoApp extends StatefulWidget {
  const TodoApp({super.key});

  @override
  State<TodoApp> createState() => _TodoAppState();
}

class _TodoAppState extends State<TodoApp> {
  bool _darkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'To-Do App',
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      darkTheme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.dark,
        useMaterial3: true,
      ),
      themeMode: _darkMode ? ThemeMode.dark : ThemeMode.light,
      home: TodoHomePage(
        darkMode: _darkMode,
        onDarkModeChanged: (value) => setState(() => _darkMode = value),
      ),
    );
  }
}

// Simple model class for one task
class Task {
  String title;
  String priority;
  bool isDone;

  Task({required this.title, required this.priority, this.isDone = false});
}

enum TaskFilter { all, active, completed }

class TodoHomePage extends StatefulWidget {
  final bool darkMode;
  final ValueChanged<bool> onDarkModeChanged;

  const TodoHomePage({
    super.key,
    required this.darkMode,
    required this.onDarkModeChanged,
  });

  @override
  State<TodoHomePage> createState() => _TodoHomePageState();
}

class _TodoHomePageState extends State<TodoHomePage> {
  // Data is stored temporarily in a List
  final List<Task> _tasks = [
    Task(title: 'Revise setState()', priority: 'High'),
    Task(title: 'Complete GDG Week 3 task', priority: 'Medium', isDone: true),
    Task(title: 'Push code to GitHub', priority: 'Low'),
  ];

  final TextEditingController _taskController = TextEditingController();
  final List<String> _priorities = ['High', 'Medium', 'Low'];
  String _selectedPriority = 'Medium';
  TaskFilter _filter = TaskFilter.all;

  @override
  void dispose() {
    _taskController.dispose();
    super.dispose();
  }

  void _addTask() {
    final text = _taskController.text.trim();
    if (text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please write a task first')),
      );
      return;
    }
    setState(() {
      _tasks.add(Task(title: text, priority: _selectedPriority));
      _taskController.clear();
    });
  }

  void _toggleTask(Task task, bool? value) {
    setState(() => task.isDone = value ?? false);
  }

  void _deleteTask(Task task) {
    setState(() => _tasks.remove(task));
  }

  void _clearCompleted() {
    final completedCount = _tasks.where((t) => t.isDone).length;
    setState(() => _tasks.removeWhere((t) => t.isDone));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$completedCount completed task(s) cleared')),
    );
  }

  List<Task> get _visibleTasks {
    switch (_filter) {
      case TaskFilter.active:
        return _tasks.where((t) => !t.isDone).toList();
      case TaskFilter.completed:
        return _tasks.where((t) => t.isDone).toList();
      case TaskFilter.all:
        return _tasks;
    }
  }

  Color _priorityColor(String priority) {
    switch (priority) {
      case 'High':
        return Colors.red;
      case 'Medium':
        return Colors.orange;
      default:
        return Colors.green;
    }
  }

  @override
  Widget build(BuildContext context) {
    final remaining = _tasks.where((t) => !t.isDone).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My To-Do List'),
        actions: [
          const Icon(Icons.dark_mode_outlined),
          // Switch: toggles dark mode
          Switch(value: widget.darkMode, onChanged: widget.onDarkModeChanged),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // TextField + Dropdown + Add button
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _taskController,
                    decoration: const InputDecoration(
                      labelText: 'New task',
                      hintText: 'e.g. Buy groceries',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _addTask(),
                  ),
                ),
                const SizedBox(width: 8),
                DropdownButton<String>(
                  value: _selectedPriority,
                  items: _priorities
                      .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                      .toList(),
                  onChanged: (value) =>
                      setState(() => _selectedPriority = value!),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ElevatedButton.icon(
              onPressed: _addTask,
              icon: const Icon(Icons.add),
              label: const Text('Add Task'),
            ),
            const SizedBox(height: 8),

            // Radio buttons: filter tasks
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: TaskFilter.values.map((f) {
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Radio<TaskFilter>(
                      value: f,
                      groupValue: _filter,
                      onChanged: (value) => setState(() => _filter = value!),
                    ),
                    Text(f.name[0].toUpperCase() + f.name.substring(1)),
                  ],
                );
              }).toList(),
            ),
            Text(
              '$remaining task(s) remaining  •  ${_tasks.length} total',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const Divider(),

            // Display tasks
            Expanded(
              child: _visibleTasks.isEmpty
                  ? const Center(child: Text('No tasks here 🎉'))
                  : ListView.builder(
                      itemCount: _visibleTasks.length,
                      itemBuilder: (context, index) {
                        final task = _visibleTasks[index];
                        return Card(
                          child: ListTile(
                            leading: Checkbox(
                              value: task.isDone,
                              onChanged: (value) => _toggleTask(task, value),
                            ),
                            title: Text(
                              task.title,
                              style: TextStyle(
                                decoration: task.isDone
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                                color: task.isDone ? Colors.grey : null,
                              ),
                            ),
                            subtitle: Text(
                              'Priority: ${task.priority}',
                              style: TextStyle(
                                color: _priorityColor(task.priority),
                              ),
                            ),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete_outline),
                              color: Colors.red,
                              tooltip: 'Delete task',
                              onPressed: () => _deleteTask(task),
                            ),
                          ),
                        );
                      },
                    ),
            ),
            OutlinedButton.icon(
              onPressed: _tasks.any((t) => t.isDone) ? _clearCompleted : null,
              icon: const Icon(Icons.clear_all),
              label: const Text('Clear Completed'),
            ),
          ],
        ),
      ),
    );
  }
}

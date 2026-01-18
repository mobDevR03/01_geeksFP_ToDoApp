// ignore_for_file: file_names
import 'Task.dart';
import 'AddPage.dart';
import 'package:flutter/material.dart';

class StartPage extends StatefulWidget {
  final String title;

  const StartPage({super.key, required this.title});

  @override
  State<StartPage> createState() => _StartPageState();
}

class _StartPageState extends State<StartPage> {
  final List<Task> _tasks = [];

  Future<void> navigateToAddPage() async {
    final result = await Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => AddPage()));

    if (result == null || result.trim().isEmpty) return;

    setState(() {
      _tasks.add(
        Task(
          title: result,
          id: DateTime.now().millisecondsSinceEpoch.toString(),
        ),
      );
    });
  }

  Future<void> openEditPage(Task task) async {
    final String? result = await Navigator.of(context).push<String>(
      MaterialPageRoute(builder: (_) => AddPage(initialText: task.title)),
    );

    if (result == null) return;

    if (result == '__delete__') {
      setState(() {
        _tasks.removeWhere((t) => t.id == task.id);
      });
      return;
    }

    final newTitle = result.trim();
    if (newTitle.isEmpty) return;

    setState(() {
      final index = _tasks.indexWhere((t) => t.id == task.id);
      if (index == -1) return;

      _tasks[index] = Task(title: newTitle, id: task.id, isDone: task.isDone);
    });
  }

  void toggleTask(Task task, bool? value) {
    setState(() {
      task.isDone = value ?? false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),

      body: _tasks.isEmpty
          ? const Center(child: Text('No tasks yet :('))
          : ListView.builder(
              itemCount: _tasks.length,
              itemBuilder: (context, index) {
                final task = _tasks[index];

                return Dismissible(
                  key: ValueKey(task.id),
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (_) {
                    setState(() => _tasks.removeAt(index));
                  },

                  child: ListTile(
                    onTap: () => openEditPage(task),
                    title: Text(
                      task.title,
                      style: TextStyle(
                        decoration: task.isDone
                            ? TextDecoration.lineThrough
                            : null,
                        color: task.isDone ? Colors.grey : null,
                      ),
                    ),
                    trailing: Checkbox(
                      value: task.isDone,
                      onChanged: (v) => toggleTask(task, v),
                    ),
                  ),
                );
              },
            ),

      floatingActionButton: FloatingActionButton(
        onPressed: () => navigateToAddPage(),
        child: const Icon(Icons.add),
      ),
    );
  }

  @override
  void deactivate() {
    super.deactivate();
  }

  @override
  void dispose() {
    super.dispose();
  }
}

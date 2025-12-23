import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/todo_provider.dart';
import '../providers/auth_provider.dart';

class TodosScreen extends StatefulWidget {
  const TodosScreen({super.key});
  @override
  State<TodosScreen> createState() => _TodosScreenState();
}

class _TodosScreenState extends State<TodosScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<TodoProvider>().load());
  }

  @override
  Widget build(BuildContext context) {
    final todos = context.watch<TodoProvider>();
    final auth = context.read<AuthProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Todos'),
        actions: [
          IconButton(
            onPressed: () {
              auth.logout();
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: todos.loading
          ? const Center(child: CircularProgressIndicator())
          : todos.todos.isEmpty
          ? const Center(child: Text('No todos yet. Add some!'))
          : ListView.builder(
              itemCount: todos.todos.length,
              itemBuilder: (_, i) {
                final t = todos.todos[i];
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(t.title),
                  leading: Checkbox(
                    value: t.completed,
                    onChanged: (v) => todos.toggle(t.id, v ?? false),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => todos.remove(t.id),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final title = await showDialog<String>(
            context: context,
            builder: (_) => const _AddDialog(),
          );
          if (title != null && title.trim().isNotEmpty) {
            await todos.add(title.trim());
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _AddDialog extends StatefulWidget {
  const _AddDialog();
  @override
  State<_AddDialog> createState() => _AddDialogState();
}

class _AddDialogState extends State<_AddDialog> {
  final ctrl = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('New todo'),
      content: TextField(
        controller: ctrl,
        decoration: const InputDecoration(hintText: 'Title'),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, ctrl.text),
          child: const Text('Add'),
        ),
      ],
    );
  }
}

import 'package:flutter/foundation.dart';
import '../models/todo.dart';
import '../services/api_service.dart';

class TodoProvider extends ChangeNotifier {
  final ApiService api;
  final String Function() tokenProvider;
  List<Todo> _todos = [];
  List<Todo> get todos => _todos;
  bool loading = false;

  TodoProvider({required this.api, required this.tokenProvider});

  Future<void> load() async {
    loading = true;
    notifyListeners();
    final t = tokenProvider();
    _todos = await api.fetchTodos(t);
    loading = false;
    notifyListeners();
  }

  Future<void> add(String title) async {
    loading = true;
    notifyListeners();
    final t = tokenProvider();
    final created = await api.createTodo(t, title);
    _todos.insert(0, created);
    loading = false;
    notifyListeners();
  }

  Future<void> toggle(String id, bool completed) async {
    final t = tokenProvider();
    await api.updateTodo(t, id, completed: completed);
    final i = _todos.indexWhere((e) => e.id == id);
    if (i != -1) {
      _todos[i] = Todo(id: id, title: _todos[i].title, completed: completed);
    }
    notifyListeners();
  }

  Future<void> remove(String id) async {
    loading = true;
    notifyListeners();
    final t = tokenProvider();
    await api.deleteTodo(t, id);
    _todos.removeWhere((e) => e.id == id);
    loading = false;
    notifyListeners();
  }
}

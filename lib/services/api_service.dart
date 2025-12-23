import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/todo.dart';

class ApiService {
  final String baseUrl;

  ApiService(this.baseUrl);

  Map<String, String> _headers([String? token]) => {
    'Content-Type': 'application/json',
    if (token != null) 'Authorization': 'Bearer $token',
  };

  Future<String> login(String email, String password) async {
    final res = await http.post(
      Uri.parse('$baseUrl/login'),
      headers: _headers(),
      body: jsonEncode({'email': email, 'password': password}),
    );
    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      return data['token'] as String;
    }
    print(res.body);
    throw Exception('Login failed (${res.statusCode})');
  }

  Future<void> register(String email, String password) async {
    final res = await http.post(
      Uri.parse('$baseUrl/register'),
      headers: _headers(),
      body: jsonEncode({'email': email, 'password': password}),
    );
    print(res.body);
    if (res.statusCode >= 200 && res.statusCode < 300) return;
    throw Exception('Register failed (${res.statusCode})');
  }

  Future<List<Todo>> fetchTodos(String token) async {
    final res = await http.get(
      Uri.parse('$baseUrl/todos'),
      headers: _headers(token),
    );
    if (res.statusCode == 200) {
      final list = jsonDecode(res.body)['data'] as List<dynamic>;
      return list.map((e) => Todo.fromJson(e as Map<String, dynamic>)).toList();
    }
    throw Exception('Fetch todos failed (${res.statusCode})');
  }

  Future<Todo> createTodo(String token, String title) async {
    final res = await http.post(
      Uri.parse('$baseUrl/todos'),
      headers: _headers(token),
      body: jsonEncode({'title': title}),
    );
    if (res.statusCode == 201 || res.statusCode == 200) {
      final data = jsonDecode(res.body) as Map<String, dynamic>;
      return Todo.fromJson(data);
    }
    throw Exception('Create todo failed (${res.statusCode})');
  }

  Future<void> updateTodo(
    String token,
    String id, {
    String? title,
    bool? completed,
  }) async {
    final res = await http.put(
      Uri.parse('$baseUrl/todos/$id'),
      headers: _headers(token),
      body: jsonEncode({'title': title, 'completed': completed}),
    );
    if (res.statusCode == 200) return;
    throw Exception('Update todo failed (${res.statusCode})');
  }

  Future<void> deleteTodo(String token, String id) async {
    final res = await http.delete(
      Uri.parse('$baseUrl/todos/$id'),
      headers: _headers(token),
    );
    if (res.statusCode == 200) return;
    throw Exception('Delete todo failed (${res.statusCode})');
  }
}

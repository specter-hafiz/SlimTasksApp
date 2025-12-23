class Todo {
  final String id;
  final String title;
  final bool completed;

  Todo({required this.id, required this.title, required this.completed});

  factory Todo.fromJson(Map<String, dynamic> j) => Todo(
    id: j['id'] as String? ?? j['_id'] as String? ?? '',
    title: j['title'] as String? ?? '',
    completed: (j['completed'] as bool?) ?? false,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'completed': completed,
  };
}

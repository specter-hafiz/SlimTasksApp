import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/auth_provider.dart';
import 'providers/todo_provider.dart';
import 'services/api_service.dart';
import 'screens/login_screen.dart';
import 'screens/todos_screen.dart';

void main() {
  const baseUrl =
      'http://172.20.10.2:8080'; // change to your hosted URL in prod
  final api = ApiService(baseUrl);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider(api)),
        ChangeNotifierProvider(
          create: (ctx) => TodoProvider(
            api: api,
            tokenProvider: () => ctx.read<AuthProvider>().token ?? '',
          ),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    final loggedIn = context.watch<AuthProvider>().isLoggedIn;
    return MaterialApp(
      title: 'SlimTasks',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      home: loggedIn ? const TodosScreen() : const LoginScreen(),
    );
  }
}

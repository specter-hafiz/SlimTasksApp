import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  bool loading = false;
  String? error;

  @override
  Widget build(BuildContext context) {
    final auth = context.read<AuthProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: emailCtrl,
              decoration: const InputDecoration(labelText: 'Email'),
              keyboardType: TextInputType.emailAddress,
            ),
            TextField(
              controller: passCtrl,
              decoration: const InputDecoration(labelText: 'Password'),
              obscureText: true,
              keyboardType: TextInputType.visiblePassword,
            ),
            const SizedBox(height: 12),
            if (error != null)
              Text(error!, style: const TextStyle(color: Colors.red)),
            FilledButton(
              onPressed: auth.loading
                  ? null
                  : () async {
                      try {
                        await auth.login(
                          emailCtrl.text.trim(),
                          passCtrl.text.trim(),
                        );
                      } catch (e) {
                        setState(() {
                          error = 'Login failed';
                        });
                      }
                    },
              child: auth.loading
                  ? const CircularProgressIndicator()
                  : const Text('Login'),
            ),
            TextButton(
              onPressed: auth.loading
                  ? null
                  : () async {
                      try {
                        await auth.register(
                          emailCtrl.text.trim(),
                          passCtrl.text.trim(),
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Registered. Now login.'),
                          ),
                        );
                      } catch (_) {
                        setState(() {
                          error = 'Register failed';
                        });
                      }
                    },
              child: const Text('Register'),
            ),
          ],
        ),
      ),
    );
  }
}

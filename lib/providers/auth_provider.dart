import 'package:flutter/foundation.dart';
import '../services/api_service.dart';

class AuthProvider extends ChangeNotifier {
  final ApiService api;
  String? _token;
  String? get token => _token;
  bool get isLoggedIn => _token != null;
  bool loading = false;
  AuthProvider(this.api);

  Future<void> login(String email, String password) async {
    loading = true;
    notifyListeners();
    _token = await api.login(email, password);
    loading = false;
    notifyListeners();
  }

  Future<void> register(String email, String password) async {
    loading = true;
    notifyListeners();
    await api.register(email, password);
    loading = false;
    notifyListeners();
  }

  void logout() {
    loading = false;
    notifyListeners();
    _token = null;
    loading = false;
    notifyListeners();
  }
}

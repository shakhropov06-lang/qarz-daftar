import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'api_service.dart';

class AuthService extends ChangeNotifier {
  bool _isAuthenticated = false;
  Map<String, dynamic>? _user;
  String? _token;

  bool get isAuthenticated => _isAuthenticated;
  Map<String, dynamic>? get user => _user;

  AuthService() {
    _loadAuth();
  }

  Future<void> _loadAuth() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString('token');
    final userData = prefs.getString('user');
    
    if (_token != null && userData != null) {
      _isAuthenticated = true;
      // Parse user data from JSON string
    }
    notifyListeners();
  }

  Future<bool> login(String phone, String password) async {
    try {
      final api = ApiService();
      final response = await api.login(phone, password);

      _token = response['token'];
      _user = response['user'];
      _isAuthenticated = true;

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', _token!);
      await prefs.setString('user', response['user'].toString());

      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('Login xatosi: $e');
      return false;
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    await prefs.remove('user');

    _token = null;
    _user = null;
    _isAuthenticated = false;

    notifyListeners();
  }
}

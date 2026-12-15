import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static const String baseUrl = 'http://10.83.52.176:3000/api'; // Backend server
  final Dio _dio = Dio();

  ApiService() {
    _dio.options.baseUrl = baseUrl;
    _dio.options.connectTimeout = const Duration(seconds: 10);
    _dio.options.receiveTimeout = const Duration(seconds: 10);

    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        final prefs = await SharedPreferences.getInstance();
        final token = prefs.getString('token');
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        return handler.next(options);
      },
    ));
  }

  // Auth
  Future<Map<String, dynamic>> login(String phone, String password) async {
    final response = await _dio.post('/auth/login', data: {
      'phone': phone,
      'password': password,
    });
    return response.data;
  }

  // Customers
  Future<List<dynamic>> getCustomers() async {
    final response = await _dio.get('/customers');
    return response.data['data'];
  }

  Future<List<dynamic>> searchCustomers(String query) async {
    final response = await _dio.get('/customers/search', queryParameters: {
      'q': query,
    });
    return response.data;
  }

  // Debts
  Future<Map<String, dynamic>> createDebt(Map<String, dynamic> debt) async {
    final response = await _dio.post('/debts', data: debt);
    return response.data;
  }

  Future<List<dynamic>> getPendingDebts() async {
    final response = await _dio.get('/debts/pending');
    return response.data;
  }

  Future<void> confirmDebts(List<String> debtIds) async {
    await _dio.post('/debts/confirm', data: {'debtIds': debtIds});
  }

  // Payments
  Future<Map<String, dynamic>> createPayment(Map<String, dynamic> payment) async {
    final response = await _dio.post('/payments', data: payment);
    return response.data;
  }

  // Voice
  Future<Map<String, dynamic>> parseVoice(String text) async {
    final response = await _dio.post('/voice/parse', data: {'text': text});
    return response.data;
  }

  // Reports
  Future<Map<String, dynamic>> getDashboard() async {
    final response = await _dio.get('/reports/dashboard');
    return response.data;
  }
}

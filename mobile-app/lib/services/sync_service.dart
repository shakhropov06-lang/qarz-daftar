import 'package:flutter/foundation.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'database_service.dart';
import 'api_service.dart';

// OFFLINE SINXRONIZATSIYA
class SyncService extends ChangeNotifier {
  bool _isSyncing = false;
  bool _isOnline = true;
  int _unsyncedCount = 0;

  bool get isSyncing => _isSyncing;
  bool get isOnline => _isOnline;
  int get unsyncedCount => _unsyncedCount;

  SyncService() {
    _initConnectivity();
    _checkUnsyncedData();
  }

  Future<void> _initConnectivity() async {
    // Internet holatini kuzatish
    Connectivity().onConnectivityChanged.listen((result) async {
      _isOnline = result != ConnectivityResult.none;
      notifyListeners();

      if (_isOnline) {
        await syncAll();
      }
    });
  }

  Future<void> _checkUnsyncedData() async {
    final db = DatabaseService.instance;
    final debts = await db.getUnsyncedDebts();
    final payments = await db.getUnsyncedPayments();
    _unsyncedCount = debts.length + payments.length;
    notifyListeners();
  }

  // Barcha sinxronlanmagan ma'lumotlarni serverga yuborish
  Future<void> syncAll() async {
    if (_isSyncing) return;

    _isSyncing = true;
    notifyListeners();

    try {
      final db = DatabaseService.instance;
      final api = ApiService();

      // 1. Qarzlarni sinxronlash
      final unsyncedDebts = await db.getUnsyncedDebts();
      for (var debt in unsyncedDebts) {
        try {
          await api.createDebt(debt);
          await db.markDebtSynced(debt['id']);
        } catch (e) {
          debugPrint('Qarzni sinxronlashda xato: $e');
        }
      }

      // 2. To'lovlarni sinxronlash
      final unsyncedPayments = await db.getUnsyncedPayments();
      for (var payment in unsyncedPayments) {
        try {
          await api.createPayment(payment);
          await db.markPaymentSynced(payment['id']);
        } catch (e) {
          debugPrint('To\'lovni sinxronlashda xato: $e');
        }
      }

      await _checkUnsyncedData();
    } finally {
      _isSyncing = false;
      notifyListeners();
    }
  }

  // Mijozlarni serverdan yuklab olish
  Future<void> syncCustomers() async {
    try {
      final api = ApiService();
      final customers = await api.getCustomers();

      final db = DatabaseService.instance;
      for (var customer in customers) {
        await db.insertCustomer(customer);
      }
    } catch (e) {
      debugPrint('Mijozlarni sinxronlashda xato: $e');
    }
  }
}

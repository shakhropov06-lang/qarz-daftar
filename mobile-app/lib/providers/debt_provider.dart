import 'package:flutter/foundation.dart';
import 'package:qarz_daftar/services/database_service.dart';
import 'package:qarz_daftar/models/customer.dart';
import 'package:qarz_daftar/models/debt.dart';

class DebtProvider with ChangeNotifier {
  final DatabaseService _databaseService;
  List<Customer> _customers = [];
  List<Debt> _debts = [];
  bool _isLoading = false;

  DebtProvider(this._databaseService) {
    loadData();
  }

  List<Customer> get customers => _customers;
  List<Debt> get debts => _debts;
  bool get isLoading => _isLoading;

  Future<void> loadData() async {
    _isLoading = true;
    notifyListeners();

    try {
      final customersData = await _databaseService.getCustomers();
      _customers = customersData.map((data) => Customer.fromMap(data)).toList();

      final debtsData = await _databaseService.getDebts();
      _debts = debtsData.map((data) => Debt.fromMap(data)).toList();
    } catch (e) {
      debugPrint('Error loading data: $e');
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> addCustomer(Customer customer) async {
    await _databaseService.insertCustomer(customer.toMap());
    await loadData();
  }

  Future<void> updateCustomer(Customer customer) async {
    await _databaseService.updateCustomer(customer.id, customer.toMap());
    await loadData();
  }

  Future<void> deleteCustomer(String id) async {
    await _databaseService.deleteCustomer(id);
    await loadData();
  }

  Future<void> addDebt(Debt debt) async {
    await _databaseService.insertDebt(debt.toMap());
    await loadData();
  }

  Future<void> updateDebt(Debt debt) async {
    await _databaseService.updateDebt(debt.id, debt.toMap());
    await loadData();
  }

  Future<void> deleteDebt(String id) async {
    await _databaseService.deleteDebt(id);
    await loadData();
  }

  List<Debt> getDebtsByCustomer(String customerId) {
    return _debts.where((debt) => debt.customerId == customerId).toList();
  }

  double getTotalDebt() {
    return _debts
        .where((debt) => debt.status != 'paid')
        .fold(0.0, (sum, debt) => sum + debt.amount);
  }
}

import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

// OFFLINE REJIM - Lokal database
class DatabaseService {
  static final DatabaseService instance = DatabaseService._init();
  static Database? _database;

  DatabaseService._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await initDatabase();
    return _database!;
  }

  Future<Database> initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'qarz_daftar.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    // Customers table
    await db.execute('''
      CREATE TABLE customers (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        nickname TEXT,
        phone TEXT NOT NULL,
        address TEXT,
        balance REAL DEFAULT 0,
        synced INTEGER DEFAULT 0
      )
    ''');

    // Debts table (offline queue)
    await db.execute('''
      CREATE TABLE debts (
        id TEXT PRIMARY KEY,
        customer_id TEXT NOT NULL,
        amount REAL NOT NULL,
        description TEXT,
        voice_text TEXT,
        status TEXT DEFAULT 'PENDING',
        created_at TEXT NOT NULL,
        synced INTEGER DEFAULT 0
      )
    ''');

    // Payments table (offline queue)
    await db.execute('''
      CREATE TABLE payments (
        id TEXT PRIMARY KEY,
        customer_id TEXT NOT NULL,
        amount REAL NOT NULL,
        type TEXT DEFAULT 'CASH',
        created_at TEXT NOT NULL,
        synced INTEGER DEFAULT 0
      )
    ''');
  }

  // Customer CRUD
  Future<int> insertCustomer(Map<String, dynamic> customer) async {
    final db = await database;
    return await db.insert('customers', customer);
  }

  Future<List<Map<String, dynamic>>> getAllCustomers() async {
    final db = await database;
    return await db.query('customers', orderBy: 'name ASC');
  }

  Future<List<Map<String, dynamic>>> searchCustomers(String query) async {
    final db = await database;
    return await db.query(
      'customers',
      where: 'name LIKE ? OR nickname LIKE ? OR phone LIKE ?',
      whereArgs: ['%$query%', '%$query%', '%$query%'],
    );
  }

  // Debt CRUD (offline queue)
  Future<int> insertDebt(Map<String, dynamic> debt) async {
    final db = await database;
    return await db.insert('debts', debt);
  }

  Future<List<Map<String, dynamic>>> getUnsyncedDebts() async {
    final db = await database;
    return await db.query('debts', where: 'synced = ?', whereArgs: [0]);
  }

  Future<int> markDebtSynced(String id) async {
    final db = await database;
    return await db.update(
      'debts',
      {'synced': 1},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Payment CRUD (offline queue)
  Future<int> insertPayment(Map<String, dynamic> payment) async {
    final db = await database;
    return await db.insert('payments', payment);
  }

  Future<List<Map<String, dynamic>>> getUnsyncedPayments() async {
    final db = await database;
    return await db.query('payments', where: 'synced = ?', whereArgs: [0]);
  }

  Future<int> markPaymentSynced(String id) async {
    final db = await database;
    return await db.update(
      'payments',
      {'synced': 1},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Clear all data
  Future<void> clearAllData() async {
    final db = await database;
    await db.delete('customers');
    await db.delete('debts');
    await db.delete('payments');
  }
}

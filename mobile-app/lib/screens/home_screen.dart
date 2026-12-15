import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/sync_service.dart';
import '../services/voice_service.dart';
import '../services/database_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final VoiceService _voiceService = VoiceService();
  List<Map<String, dynamic>> _customers = [];
  bool _isListening = false;

  @override
  void initState() {
    super.initState();
    _loadCustomers();
    _voiceService.initialize();
  }

  Future<void> _loadCustomers() async {
    final db = DatabaseService.instance;
    final customers = await db.getAllCustomers();
    setState(() => _customers = customers);
  }

  Future<void> _startVoiceInput() async {
    setState(() => _isListening = true);

    final result = await _voiceService.listenAndParse();

    setState(() => _isListening = false);

    if (result != null) {
      _showDebtConfirmDialog(result);
    }
  }

  void _showDebtConfirmDialog(Map<String, dynamic> data) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Qarzni tasdiqlang'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Mijoz: ${data['customer']?['name'] ?? 'Tanlanmagan'}'),
            Text('Summa: ${data['amount'] ?? 0} so\'m'),
            if (data['description'] != null)
              Text('Izoh: ${data['description']}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Bekor qilish'),
          ),
          ElevatedButton(
            onPressed: () async {
              // Qarzni saqlash
              final db = DatabaseService.instance;
              await db.insertDebt({
                'id': DateTime.now().toString(),
                'customer_id': data['customer']?['id'],
                'amount': data['amount'],
                'description': data['description'],
                'voice_text': data['originalText'],
                'status': 'PENDING',
                'created_at': DateTime.now().toIso8601String(),
                'synced': 0,
              });

              // Sinxronizatsiya
              final syncService = Provider.of<SyncService>(context, listen: false);
              await syncService.syncAll();

              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Qarz saqlandi')),
              );
            },
            child: Text('Saqlash'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Qarz Daftar'),
        actions: [
          Consumer<SyncService>(
            builder: (context, sync, _) {
              return Stack(
                children: [
                  IconButton(
                    icon: Icon(sync.isSyncing ? Icons.sync : Icons.cloud_done),
                    onPressed: sync.syncAll,
                  ),
                  if (sync.unsyncedCount > 0)
                    Positioned(
                      right: 8,
                      top: 8,
                      child: Container(
                        padding: EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          '${sync.unsyncedCount}',
                          style: TextStyle(color: Colors.white, fontSize: 10),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Statistika
          Container(
            padding: EdgeInsets.all(16),
            color: Colors.blue.shade50,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _StatCard('Mijozlar', _customers.length.toString()),
                _StatCard('Jami qarz', '0 so\'m'),
                _StatCard('Bugun', '0'),
              ],
            ),
          ),

          // Tezkor mijozlar
          Expanded(
            child: ListView.builder(
              itemCount: _customers.length,
              itemBuilder: (context, index) {
                final customer = _customers[index];
                return ListTile(
                  leading: CircleAvatar(
                    child: Text(customer['name'][0]),
                  ),
                  title: Text(customer['name']),
                  subtitle: Text(customer['phone']),
                  trailing: Text('${customer['balance'] ?? 0} so\'m'),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.large(
        onPressed: _isListening ? null : _startVoiceInput,
        child: _isListening
            ? CircularProgressIndicator(color: Colors.white)
            : Icon(Icons.mic, size: 40),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;

  const _StatCard(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        Text(label, style: TextStyle(color: Colors.grey)),
      ],
    );
  }
}

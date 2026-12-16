import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qarz_daftar/providers/debt_provider.dart';
import 'package:qarz_daftar/models/debt.dart';
import 'package:intl/intl.dart';

class DebtsScreen extends StatelessWidget {
  const DebtsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DebtProvider>();
    final formatter = NumberFormat('#,###');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Qarzlar'),
      ),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : provider.debts.isEmpty
              ? const Center(
                  child: Text('Qarzlar yo\'q.\nYangi qarz qo\'shing.'),
                )
              : ListView.builder(
                  itemCount: provider.debts.length,
                  itemBuilder: (context, index) {
                    final debt = provider.debts[index];
                    final customer = provider.customers.firstWhere(
                      (c) => c.id == debt.customerId,
                      orElse: () => provider.customers.first,
                    );

                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: debt.status == 'paid'
                              ? Colors.green
                              : debt.status == 'overdue'
                                  ? Colors.red
                                  : Theme.of(context).colorScheme.primary,
                          child: Icon(
                            debt.status == 'paid'
                                ? Icons.check
                                : Icons.account_balance_wallet,
                            color: Colors.white,
                          ),
                        ),
                        title: Text(customer.name),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(debt.description ?? 'Qarz'),
                            if (debt.dueDate != null)
                              Text(
                                'Muddat: ${DateFormat('dd.MM.yyyy').format(debt.dueDate!)}',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                          ],
                        ),
                        trailing: Text(
                          '${formatter.format(debt.amount)} ${debt.currency}',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: debt.status == 'paid'
                                ? Colors.green
                                : Theme.of(context).colorScheme.primary,
                          ),
                        ),
                        onTap: () {
                          if (debt.status != 'paid') {
                            _showPaymentDialog(context, debt);
                          }
                        },
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddDebtDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddDebtDialog(BuildContext context) {
    final provider = context.read<DebtProvider>();
    if (provider.customers.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Avval mijoz qo\'shing!')),
      );
      return;
    }

    final amountController = TextEditingController();
    final descriptionController = TextEditingController();
    var selectedCustomer = provider.customers.first;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Yangi qarz'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  value: selectedCustomer.id,
                  decoration: const InputDecoration(
                    labelText: 'Mijoz',
                    border: OutlineInputBorder(),
                  ),
                  items: provider.customers.map((customer) {
                    return DropdownMenuItem(
                      value: customer.id,
                      child: Text(customer.name),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedCustomer = provider.customers.firstWhere((c) => c.id == value);
                    });
                  },
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: amountController,
                  decoration: const InputDecoration(
                    labelText: 'Summa',
                    border: OutlineInputBorder(),
                    suffixText: 'UZS',
                  ),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: descriptionController,
                  decoration: const InputDecoration(
                    labelText: 'Izoh',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 2,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Bekor qilish'),
            ),
            FilledButton(
              onPressed: () {
                final amount = double.tryParse(amountController.text);
                if (amount != null && amount > 0) {
                  final debt = Debt(
                    customerId: selectedCustomer.id,
                    amount: amount,
                    description: descriptionController.text.isEmpty
                        ? null
                        : descriptionController.text,
                  );
                  provider.addDebt(debt);
                  Navigator.pop(context);
                }
              },
              child: const Text('Saqlash'),
            ),
          ],
        ),
      ),
    );
  }

  void _showPaymentDialog(BuildContext context, Debt debt) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('To\'lovni tasdiqlash'),
        content: Text('${debt.amount} ${debt.currency} to\'lov qilindi?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Yo\'q'),
          ),
          FilledButton(
            onPressed: () {
              final updatedDebt = debt.copyWith(status: 'paid');
              context.read<DebtProvider>().updateDebt(updatedDebt);
              Navigator.pop(context);
            },
            child: const Text('Ha'),
          ),
        ],
      ),
    );
  }
}

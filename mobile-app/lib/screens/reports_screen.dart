import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qarz_daftar/providers/debt_provider.dart';
import 'package:intl/intl.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DebtProvider>();
    final formatter = NumberFormat('#,###');

    final totalDebt = provider.debts
        .where((d) => d.status != 'paid')
        .fold(0.0, (sum, debt) => sum + debt.amount);

    final totalPaid = provider.debts
        .where((d) => d.status == 'paid')
        .fold(0.0, (sum, debt) => sum + debt.amount);

    final activeDebts = provider.debts.where((d) => d.status == 'active').length;
    final paidDebts = provider.debts.where((d) => d.status == 'paid').length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Hisobotlar'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Umumiy statistika',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const Divider(height: 24),
                  _buildStatRow(
                    context,
                    'Jami mijozlar:',
                    '${provider.customers.length}',
                  ),
                  _buildStatRow(
                    context,
                    'Aktiv qarzlar:',
                    '$activeDebts ta',
                  ),
                  _buildStatRow(
                    context,
                    'To\'langan qarzlar:',
                    '$paidDebts ta',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Moliyaviy hisobot',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const Divider(height: 24),
                  _buildStatRow(
                    context,
                    'Jami qarz:',
                    '${formatter.format(totalDebt)} UZS',
                    valueColor: Colors.red,
                  ),
                  _buildStatRow(
                    context,
                    'To\'langan:',
                    '${formatter.format(totalPaid)} UZS',
                    valueColor: Colors.green,
                  ),
                  _buildStatRow(
                    context,
                    'Jami:',
                    '${formatter.format(totalDebt + totalPaid)} UZS',
                    valueColor: Theme.of(context).colorScheme.primary,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Eng katta qarzlar',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const Divider(height: 24),
                  ...provider.debts
                      .where((d) => d.status != 'paid')
                      .take(5)
                      .map((debt) {
                    final customer = provider.customers.firstWhere(
                      (c) => c.id == debt.customerId,
                      orElse: () => provider.customers.first,
                    );
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(child: Text(customer.name)),
                          Text(
                            '${formatter.format(debt.amount)} ${debt.currency}',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatRow(
    BuildContext context,
    String label,
    String value, {
    Color? valueColor,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodyLarge),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: valueColor,
                ),
          ),
        ],
      ),
    );
  }
}

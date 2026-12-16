import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qarz_daftar/providers/debt_provider.dart';
import 'package:qarz_daftar/models/customer.dart';

class CustomersScreen extends StatelessWidget {
  const CustomersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DebtProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mijozlar'),
      ),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : provider.customers.isEmpty
              ? const Center(
                  child: Text('Mijozlar yo\'q.\nYangi mijoz qo\'shing.'),
                )
              : ListView.builder(
                  itemCount: provider.customers.length,
                  itemBuilder: (context, index) {
                    final customer = provider.customers[index];
                    final debts = provider.getDebtsByCustomer(customer.id);
                    final totalDebt = debts
                        .where((d) => d.status != 'paid')
                        .fold(0.0, (sum, debt) => sum + debt.amount);

                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: ListTile(
                        leading: CircleAvatar(
                          child: Text(customer.name[0].toUpperCase()),
                        ),
                        title: Text(customer.name),
                        subtitle: Text(customer.phone ?? 'Telefon yo\'q'),
                        trailing: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              '${totalDebt.toStringAsFixed(0)} UZS',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: totalDebt > 0
                                    ? Theme.of(context).colorScheme.error
                                    : Colors.green,
                              ),
                            ),
                            Text(
                              '${debts.length} ta qarz',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                        onTap: () {
                          _showCustomerDetails(context, customer);
                        },
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddCustomerDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddCustomerDialog(BuildContext context) {
    final nameController = TextEditingController();
    final phoneController = TextEditingController();
    final addressController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Yangi mijoz'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Ism',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: phoneController,
              decoration: const InputDecoration(
                labelText: 'Telefon',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: addressController,
              decoration: const InputDecoration(
                labelText: 'Manzil',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Bekor qilish'),
          ),
          FilledButton(
            onPressed: () {
              if (nameController.text.isNotEmpty) {
                final customer = Customer(
                  name: nameController.text,
                  phone: phoneController.text.isEmpty ? null : phoneController.text,
                  address: addressController.text.isEmpty ? null : addressController.text,
                );
                context.read<DebtProvider>().addCustomer(customer);
                Navigator.pop(context);
              }
            },
            child: const Text('Saqlash'),
          ),
        ],
      ),
    );
  }

  void _showCustomerDetails(BuildContext context, Customer customer) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(customer.name),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (customer.phone != null) ...[
              const Text('Telefon:', style: TextStyle(fontWeight: FontWeight.bold)),
              Text(customer.phone!),
              const SizedBox(height: 8),
            ],
            if (customer.address != null) ...[
              const Text('Manzil:', style: TextStyle(fontWeight: FontWeight.bold)),
              Text(customer.address!),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Yopish'),
          ),
        ],
      ),
    );
  }
}

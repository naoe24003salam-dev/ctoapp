import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../providers/bill_provider.dart';
import '../../providers/theme_provider.dart';
import '../../models/bill.dart';
import '../../utils/constants.dart';

class BillsScreen extends StatelessWidget {
  const BillsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bills & Reminders'),
      ),
      body: Consumer2<BillProvider, ThemeProvider>(
        builder: (context, billProvider, themeProvider, child) {
          final bills = billProvider.bills;

          if (bills.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.receipt_outlined, size: 80, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text('No bills added', style: TextStyle(fontSize: 18, color: Colors.grey[600])),
                  const SizedBox(height: 8),
                  Text('Add bills to track payments', style: TextStyle(color: Colors.grey[500])),
                ],
              ),
            );
          }

          final upcomingBills = billProvider.getUpcomingBills();
          final overdueBills = billProvider.getOverdueBills();

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              if (overdueBills.isNotEmpty) ...[
                Text(
                  'Overdue (${overdueBills.length})',
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.red),
                ),
                const SizedBox(height: 8),
                ...overdueBills.map((bill) => _buildBillCard(context, bill, themeProvider, true)),
                const SizedBox(height: 16),
              ],
              if (upcomingBills.isNotEmpty) ...[
                Text(
                  'Upcoming (${upcomingBills.length})',
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                ...upcomingBills.map((bill) => _buildBillCard(context, bill, themeProvider, false)),
              ],
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddBillDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildBillCard(BuildContext context, Bill bill, ThemeProvider themeProvider, bool isOverdue) {
    final currencySymbol = themeProvider.getCurrencySymbol();

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isOverdue
                ? Colors.red.withValues(alpha: 0.1)
                : Colors.blue.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            Icons.receipt,
            color: isOverdue ? Colors.red : Colors.blue,
          ),
        ),
        title: Text(bill.name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${bill.category} • ${bill.frequency}'),
            Text(
              'Due: ${DateFormat('MMM dd, yyyy').format(bill.dueDate)}',
              style: TextStyle(
                color: isOverdue ? Colors.red : null,
                fontWeight: isOverdue ? FontWeight.bold : null,
              ),
            ),
          ],
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '$currencySymbol${bill.amount.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            if (!bill.isPaid)
              TextButton(
                onPressed: () {
                  Provider.of<BillProvider>(context, listen: false).markAsPaid(bill.id!, true);
                },
                child: const Text('Mark Paid'),
              ),
          ],
        ),
      ),
    );
  }

  void _showAddBillDialog(BuildContext context) {
    final nameController = TextEditingController();
    final amountController = TextEditingController();
    DateTime dueDate = DateTime.now().add(const Duration(days: 7));
    String frequency = 'Monthly';
    String category = 'Bills & Utilities';

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Add Bill'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Bill Name'),
              ),
              TextField(
                controller: amountController,
                decoration: const InputDecoration(labelText: 'Amount'),
                keyboardType: TextInputType.number,
              ),
              DropdownButtonFormField<String>(
                value: frequency,
                decoration: const InputDecoration(labelText: 'Frequency'),
                items: AppConstants.frequencies.map((freq) {
                  return DropdownMenuItem(value: freq, child: Text(freq));
                }).toList(),
                onChanged: (value) {
                  frequency = value ?? 'Monthly';
                },
              ),
              DropdownButtonFormField<String>(
                value: category,
                decoration: const InputDecoration(labelText: 'Category'),
                items: CategoryData.getCategories('expense').map((cat) {
                  return DropdownMenuItem(value: cat, child: Text(cat));
                }).toList(),
                onChanged: (value) {
                  category = value ?? 'Bills & Utilities';
                },
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              if (nameController.text.isNotEmpty && amountController.text.isNotEmpty) {
                final bill = Bill(
                  name: nameController.text,
                  amount: double.parse(amountController.text),
                  dueDate: dueDate,
                  frequency: frequency,
                  category: category,
                );
                Provider.of<BillProvider>(context, listen: false).addBill(bill);
                Navigator.pop(dialogContext);
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}

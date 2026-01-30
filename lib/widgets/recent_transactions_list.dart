import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/transaction_provider.dart';
import '../providers/theme_provider.dart';
import '../utils/constants.dart';

class RecentTransactionsList extends StatelessWidget {
  final int? limit;

  const RecentTransactionsList({super.key, this.limit});

  @override
  Widget build(BuildContext context) {
    return Consumer2<TransactionProvider, ThemeProvider>(
      builder: (context, transactionProvider, themeProvider, child) {
        var transactions = transactionProvider.transactions;
        if (limit != null && transactions.length > limit!) {
          transactions = transactions.sublist(0, limit);
        }

        if (transactions.isEmpty) {
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(48),
              child: Column(
                children: [
                  Icon(
                    Icons.receipt_long_outlined,
                    size: 64,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No transactions yet',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Tap the + button to add your first transaction',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        return ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: transactions.length,
          separatorBuilder: (context, index) => const Divider(height: 1),
          itemBuilder: (context, index) {
            final transaction = transactions[index];
            final categoryInfo = CategoryData.getCategoryInfo(
              transaction.category,
              transaction.type,
            );
            final currencySymbol = themeProvider.getCurrencySymbol();

            return Card(
              margin: const EdgeInsets.symmetric(vertical: 4),
              child: ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: categoryInfo.color.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    categoryInfo.icon,
                    color: categoryInfo.color,
                  ),
                ),
                title: Text(
                  transaction.category,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (transaction.notes != null && transaction.notes!.isNotEmpty)
                      Text(
                        transaction.notes!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      ),
                    Text(
                      DateFormat('MMM dd, yyyy • hh:mm a').format(transaction.date),
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                  ],
                ),
                trailing: Text(
                  '${transaction.type == 'expense' ? '-' : '+'}$currencySymbol${transaction.amount.toStringAsFixed(2)}',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: transaction.type == 'expense'
                        ? Colors.red
                        : Colors.green,
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}

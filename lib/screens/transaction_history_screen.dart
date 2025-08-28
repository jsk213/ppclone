import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/transaction_provider.dart';

class TransactionHistoryScreen extends StatelessWidget {
  const TransactionHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final transactions = context.watch<TransactionProvider>().transactions;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Transaction History'),
        centerTitle: true,
      ),
      body: transactions.isEmpty
          ? const Center(
              child: Text('No transactions yet'),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: transactions.length,
              separatorBuilder: (_, __) => const Divider(height: 24),
              itemBuilder: (context, index) {
                final tx = transactions[index];
                final formattedAmount = NumberFormat.currency(
                  locale: 'en_US',
                  symbol: '\$',
                ).format(tx.amount.abs());

                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.grey.shade200,
                    child: Icon(tx.icon, color: Colors.black87),
                  ),
                  title: Text(tx.title),
                  subtitle: Text(
                    tx.subtitle.isNotEmpty ? tx.subtitle : 'Recent transaction',
                  ),
                  trailing: Text(
                    (tx.type == TransactionType.send ? '- ' : '+ ') + formattedAmount,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: tx.type == TransactionType.send ? Colors.red : Colors.blue,
                    ),
                  ),
                );
              },
            ),
    );
  }
}

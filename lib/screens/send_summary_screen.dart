import 'package:flutter/material.dart';
import '../utils/money_formatter.dart';

class SendSummaryScreen extends StatelessWidget {
  final String recipient;
  final double amount;

  const SendSummaryScreen({
    super.key,
    required this.recipient,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Résumé de l\'envoi'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Text(
              'Destinataire :',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Text(
              recipient,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 30),
            Text(
              'Montant :',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Text(
              formatCurrency(amount),
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text('Confirmer et envoyer'),
            )
          ],
        ),
      ),
    );
  }
}

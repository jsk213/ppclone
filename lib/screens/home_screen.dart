import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/money_formatter.dart';
import '../providers/balance_provider.dart';
import '../providers/transaction_provider.dart';
import 'send_request_screen.dart';
import 'top_up_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double balance = context.watch<BalanceProvider>().balance;
    final transactions = context.watch<TransactionProvider>().transactions;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Logo PayPal centré
            Center(
              child: Text(
                'PayPal',
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF003087),
                  fontFamily: 'SFProDisplay', // Remplacer si police officielle
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Solde actuel (box stylée)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'PayPal Balance',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black54,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    formatCurrency(balance),
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Message de bienvenue
            const Text(
              'Bienvenue, Jonathan',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 30),

            // Actions principales
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _HomeActionButton(
                  icon: Icons.send,
                  label: 'Envoyer',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const SendRequestScreen(),
                      ),
                    );
                  },
                ),
                _HomeActionButton(
                  icon: Icons.qr_code_scanner,
                  label: 'Scanner',
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text("Fonction scanner bientôt disponible")),
                    );
                  },
                ),
                _HomeActionButton(
                  icon: Icons.account_balance_wallet,
                  label: 'Recharger',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const TopUpScreen(),
                      ),
                    );
                  },
                ),
              ],
            ),

            const SizedBox(height: 40),

            // Activités récentes dynamiques ou mockées
            const Text(
              'Vos dernières activités',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),

            if (transactions.isNotEmpty)
              Column(
                children: transactions.take(3).map((tx) {
                  return _ActivityItem(
                    icon: tx.icon,
                    title: tx.title,
                    subtitle: tx.subtitle,
                    amount: tx.type == TransactionType.send
                        ? '- ${formatCurrency(tx.amount)}'
                        : '+ ${formatCurrency(tx.amount)}',
                    isDebit: tx.type == TransactionType.send,
                  );
                }).toList(),
              )
            else
              const Column(
                children: [
                  _ActivityItem(
                    icon: Icons.person,
                    title: '@mathis',
                    subtitle: 'Envoyé le 21 août',
                    amount: '- 24,00 €',
                    isDebit: true,
                  ),
                  _ActivityItem(
                    icon: Icons.shopping_cart,
                    title: 'Amazon',
                    subtitle: 'Payé le 20 août',
                    amount: '- 49,99 €',
                    isDebit: true,
                  ),
                  _ActivityItem(
                    icon: Icons.credit_card,
                    title: 'Recharge CB',
                    subtitle: 'Ajouté le 19 août',
                    amount: '+ 100,00 €',
                    isDebit: false,
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _HomeActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _HomeActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: Colors.blueAccent,
            child: Icon(icon, color: Colors.white),
          ),
          const SizedBox(height: 8),
          Text(label),
        ],
      ),
    );
  }
}

class _ActivityItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String amount;
  final bool isDebit;

  const _ActivityItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.isDebit,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 4),
      leading: CircleAvatar(
        backgroundColor: Colors.grey.shade200,
        child: Icon(icon, color: Colors.black87),
      ),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: Text(
        amount,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: isDebit ? Colors.red : Colors.green,
        ),
      ),
    );
  }
}

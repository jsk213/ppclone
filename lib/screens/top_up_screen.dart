import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/balance_provider.dart';
import '../providers/transaction_provider.dart';

class TopUpScreen extends StatefulWidget {
  const TopUpScreen({super.key});

  @override
  State<TopUpScreen> createState() => _TopUpScreenState();
}

class _TopUpScreenState extends State<TopUpScreen> {
  final TextEditingController _amountController = TextEditingController();
  String _selectedSource = 'cb';

  void _topUp() async {
    final double? amount =
        double.tryParse(_amountController.text.replaceAll(',', '.'));

    if (amount == null || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Montant invalide')),
      );
      return;
    }

    // Loading (2s)
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );
    await Future.delayed(const Duration(seconds: 2));
    Navigator.of(context).pop(); // ferme le loading

    // Mise à jour du solde
    final balanceProvider = context.read<BalanceProvider>();
    balanceProvider.increaseBalance(amount);

    // Ajoute une transaction de recharge
    final transactionProvider = context.read<TransactionProvider>();
    transactionProvider.addTransaction(
      TransactionModel(
        title: _selectedSource == 'cb' ? 'Recharge CB' : 'Virement bancaire',
        subtitle: 'Ajouté maintenant',
        amount: amount,
        type: TransactionType.receive,
        icon: Icons.credit_card,
      ),
    );

    // Retour à l’accueil
    Navigator.popUntil(context, (route) => route.isFirst);

    // Notification après retour Home
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('✅ Rechargement effectué'),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold( // ✅ Ajouté pour fournir le contexte Material
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(
                  'PayPal',
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF003087),
                    fontFamily: 'SFProDisplay',
                  ),
                ),
              ),
              const SizedBox(height: 24),

              const Text(
                'Recharger mon compte',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 24),

              TextField(
                controller: _amountController,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: 'Montant',
                  prefixText: '€ ',
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 24),

              const Text(
                'Source de paiement',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 8),

              Row(
                children: [
                  Radio<String>(
                    value: 'cb',
                    groupValue: _selectedSource,
                    onChanged: (value) => setState(() {
                      _selectedSource = value!;
                    }),
                  ),
                  const Text('Carte bancaire'),
                  const SizedBox(width: 20),
                  Radio<String>(
                    value: 'bank',
                    groupValue: _selectedSource,
                    onChanged: (value) => setState(() {
                      _selectedSource = value!;
                    }),
                  ),
                  const Text('Compte bancaire'),
                ],
              ),

              const SizedBox(height: 32),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _topUp,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: Colors.blueAccent,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text(
                    'Recharger maintenant',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

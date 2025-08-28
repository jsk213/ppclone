import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/balance_provider.dart';
import '../providers/transaction_provider.dart';

class SendAmountScreen extends StatefulWidget {
  final String recipient;

  const SendAmountScreen({super.key, required this.recipient});

  @override
  State<SendAmountScreen> createState() => _SendAmountScreenState();
}

class _SendAmountScreenState extends State<SendAmountScreen> {
  final TextEditingController _amountController = TextEditingController();
  String _selectedPayment = 'solde';

  void _sendPayment() async {
    final double? amount = double.tryParse(_amountController.text.replaceAll(',', '.'));

    if (amount == null || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Montant invalide')),
      );
      return;
    }

    final balanceProvider = context.read<BalanceProvider>();
    final transactionProvider = context.read<TransactionProvider>();

    if (_selectedPayment == 'solde') {
      if (balanceProvider.balance < amount) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Solde insuffisant')),
        );
        return;
      }
      balanceProvider.decreaseBalance(amount);
    }

    // Simuler un temps de traitement
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) {
        return const Center(
          child: CircularProgressIndicator(),
        );
      },
    );

    await Future.delayed(const Duration(seconds: 2));
    Navigator.of(context).pop(); // Ferme le loading

    // Ajoute la transaction
    transactionProvider.addTransaction(
      TransactionModel(
        title: widget.recipient,
        subtitle: 'Envoyé maintenant',
        amount: amount,
        type: TransactionType.send,
        icon: Icons.person,
      ),
    );

    // Retour à l’accueil
    Navigator.popUntil(context, (route) => route.isFirst);

    // Affiche la notification sur la page d’accueil
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(' Transaction envoyée'),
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

              Text(
                'Envoyer à : ${widget.recipient}',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),

              const SizedBox(height: 24),

              TextField(
                controller: _amountController,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: 'Montant',
                  prefixText: '€ ',
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 24),

              const Text(
                'Méthode de paiement',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 8),

              Row(
                children: [
                  Radio<String>(
                    value: 'solde',
                    groupValue: _selectedPayment,
                    onChanged: (value) {
                      setState(() {
                        _selectedPayment = value!;
                      });
                    },
                  ),
                  const Text('Solde PayPal'),
                  const SizedBox(width: 20),
                  Radio<String>(
                    value: 'cb',
                    groupValue: _selectedPayment,
                    onChanged: (value) {
                      setState(() {
                        _selectedPayment = value!;
                      });
                    },
                  ),
                  const Text('Carte bancaire'),
                ],
              ),

              const SizedBox(height: 32),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _sendPayment,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: Colors.blueAccent,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text(
                    'Envoyer maintenant',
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

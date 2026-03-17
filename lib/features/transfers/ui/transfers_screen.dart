import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme.dart';
import '../../../data/mock_data.dart';

class TransferLogic {
  static double calculateFee(double amount, bool isSameBank) {
    if (isSameBank) return 0.0;
    return amount * 0.01; // 1% inter-bank fee
  }

  static bool validateBalance(double amount, double balance, double fee) {
    return (amount + fee) <= balance;
  }
}

class TransfersScreen extends ConsumerStatefulWidget {
  const TransfersScreen({super.key});

  @override
  ConsumerState<TransfersScreen> createState() => _TransfersScreenState();
}

class _TransfersScreenState extends ConsumerState<TransfersScreen> {
  final _amountController = TextEditingController();
  final _recipientController = TextEditingController();
  bool _isSameBank = true;
  Account? _selectedAccount;

  @override
  Widget build(BuildContext context) {
    final accounts = ref.watch(mockDataProvider).getAccounts();
    _selectedAccount ??= accounts[0];

    return Scaffold(
      appBar: AppBar(title: const Text('Transfer Money', style: TextStyle(fontWeight: FontWeight.bold))),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('From Account', style: TextStyle(color: Colors.white54)),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: AppTheme.cardColor,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white10),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<Account>(
                  value: _selectedAccount,
                  isExpanded: true,
                  dropdownColor: AppTheme.cardColor,
                  items: accounts.map((acc) => DropdownMenuItem(
                    value: acc,
                    child: Text('${acc.name} (${acc.currency} ${acc.balance})'),
                  )).toList(),
                  onChanged: (val) => setState(() => _selectedAccount = val),
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text('Recipient Account / ID', style: TextStyle(color: Colors.white54)),
            const SizedBox(height: 12),
            TextField(
              controller: _recipientController,
              decoration: InputDecoration(
                hintText: 'Enter ID or account number',
                filled: true,
                fillColor: AppTheme.cardColor,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: 24),
            const Text('Amount', style: TextStyle(color: Colors.white54)),
            const SizedBox(height: 12),
            TextField(
              controller: _amountController,
              keyboardType: TextInputType.number,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              decoration: InputDecoration(
                prefixText: '${_selectedAccount?.currency} ',
                filled: true,
                fillColor: AppTheme.cardColor,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                const Text('Same Bank (DEF)'),
                const Spacer(),
                Switch(
                  value: _isSameBank,
                  onChanged: (val) => setState(() => _isSameBank = val),
                  activeColor: AppTheme.accentColor,
                ),
              ],
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: _handleTransfer,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryColor,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text('Confirm Transfer', style: TextStyle(fontSize: 18, color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleTransfer() {
    final amount = double.tryParse(_amountController.text) ?? 0;
    final fee = TransferLogic.calculateFee(amount, _isSameBank);
    
    if (TransferLogic.validateBalance(amount, _selectedAccount!.balance, fee)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Transfer Successful! Fee: ${_selectedAccount?.currency} $fee')),
      );
      context.pop();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Insufficient balance!')),
      );
    }
  }
}

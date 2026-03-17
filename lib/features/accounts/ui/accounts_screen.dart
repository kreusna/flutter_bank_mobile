import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme.dart';
import '../../../data/mock_data.dart';

class AccountsScreen extends ConsumerWidget {
  const AccountsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accounts = ref.watch(mockDataProvider).getAccounts();

    return Scaffold(
      appBar: AppBar(title: const Text('My Accounts', style: TextStyle(fontWeight: FontWeight.bold))),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: accounts.length,
        itemBuilder: (context, index) {
          final acc = accounts[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppTheme.cardColor,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(acc.name, style: const TextStyle(fontSize: 16, color: Colors.white70)),
                    const SizedBox(height: 4),
                    Text(acc.id.padLeft(8, '0'), style: const TextStyle(fontSize: 12, color: Colors.white38)),
                    const SizedBox(height: 12),
                    Text('${acc.currency} ${acc.balance.toStringAsFixed(2)}', 
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
                  ],
                ),
                const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.white24),
              ],
            ),
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme.dart';
import '../../../data/mock_data.dart';
import 'package:intl/intl.dart';

class BalanceVisibilityNotifier extends Notifier<bool> {
  @override
  bool build() => true;

  void toggle() => state = !state;
}

final balanceVisibilityProvider = NotifierProvider<BalanceVisibilityNotifier, bool>(BalanceVisibilityNotifier.new);

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mockData = ref.watch(mockDataProvider);
    final accounts = mockData.getAccounts();
    final transactions = mockData.getRecentTransactions();
    final isBalanceVisible = ref.watch(balanceVisibilityProvider);

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Good Morning,', style: Theme.of(context).textTheme.bodyMedium),
            Text(mockData.userName, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const CircleAvatar(
              backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=sophea'),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Total Balance Card
            GlassContainer(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Total Balance', style: Theme.of(context).textTheme.bodyMedium),
                      IconButton(
                        onPressed: () => ref.read(balanceVisibilityProvider.notifier).toggle(),
                        icon: Icon(isBalanceVisible ? Icons.visibility : Icons.visibility_off, color: Colors.white70),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    isBalanceVisible ? '\$${accounts[0].balance.toStringAsFixed(2)}' : '********',
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(letterSpacing: 1.2),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    isBalanceVisible ? '≈ KHR ${NumberFormat('#,###').format(accounts[1].balance)}' : '≈ KHR ********',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppTheme.accentColor),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Quick Actions
            const Text('Quick Actions', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                QuickActionItem(icon: Icons.send, label: 'Transfer'),
                QuickActionItem(icon: Icons.qr_code_scanner, label: 'Scan QR'),
                QuickActionItem(icon: Icons.receipt_long, label: 'Bills'),
                QuickActionItem(icon: Icons.phone_android, label: 'Top-up'),
              ],
            ),
            const SizedBox(height: 32),

            // Recent Transactions
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Recent Transactions', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                TextButton(onPressed: () {}, child: const Text('See All', style: TextStyle(color: AppTheme.accentColor))),
              ],
            ),
            const SizedBox(height: 8),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 5,
              separatorBuilder: (context, index) => const Divider(color: Colors.white10),
              itemBuilder: (context, index) {
                final tx = transactions[index];
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    backgroundColor: Colors.white10,
                    child: Icon(_getCategoryIcon(tx.category), color: Colors.white70),
                  ),
                  title: Text(tx.title, style: const TextStyle(fontWeight: FontWeight.w500)),
                  subtitle: Text(DateFormat('dd MMM, hh:mm a').format(tx.date), style: const TextStyle(fontSize: 12, color: Colors.white54)),
                  trailing: Text(
                    '${tx.isIncome ? '+' : ''}${tx.amount.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: tx.isIncome ? AppTheme.accentColor : Colors.white,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Salary': return Icons.work_outline;
      case 'Food & Drink': return Icons.restaurant;
      case 'Housing': return Icons.home_outlined;
      case 'Shopping': return Icons.shopping_bag_outlined;
      case 'Bills': return Icons.receipt_outlined;
      case 'Utilities': return Icons.electrical_services;
      default: return Icons.category_outlined;
    }
  }
}

class QuickActionItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const QuickActionItem({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.surfaceColor,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(icon, color: AppTheme.accentColor, size: 28),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}

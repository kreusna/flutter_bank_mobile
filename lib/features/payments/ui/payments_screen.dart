import 'package:flutter/material.dart';
import '../../../core/theme.dart';

class PaymentsScreen extends StatelessWidget {
  const PaymentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Payments', style: TextStyle(fontWeight: FontWeight.bold))),
      body: GridView.count(
        padding: const EdgeInsets.all(24),
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        children: [
          _buildPaymentCategory(context, Icons.receipt_long, 'Bills', Colors.orange),
          _buildPaymentCategory(context, Icons.phone_android, 'Mobile Top-up', Colors.blue),
          _buildPaymentCategory(context, Icons.movie, 'Entertainment', Colors.purple),
          _buildPaymentCategory(context, Icons.shopping_cart, 'E-Commerce', Colors.green),
          _buildPaymentCategory(context, Icons.school, 'Education', Colors.red),
          _buildPaymentCategory(context, Icons.volunteer_activism, 'Donation', Colors.pink),
        ],
      ),
    );
  }

  Widget _buildPaymentCategory(BuildContext context, IconData icon, String label, Color color) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white10),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {},
          borderRadius: BorderRadius.circular(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
                child: Icon(icon, color: color, size: 32),
              ),
              const SizedBox(height: 12),
              Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
            ],
          ),
        ),
      ),
    );
  }
}

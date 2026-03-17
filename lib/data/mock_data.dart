import 'package:flutter_riverpod/flutter_riverpod.dart';

class Account {
  final String id;
  final String name;
  final double balance;
  final String currency;
  final String type;

  Account({
    required this.id,
    required this.name,
    required this.balance,
    required this.currency,
    required this.type,
  });
}

class Transaction {
  final String id;
  final String title;
  final String category;
  final double amount;
  final DateTime date;
  final bool isIncome;

  Transaction({
    required this.id,
    required this.title,
    required this.category,
    required this.amount,
    required this.date,
    required this.isIncome,
  });
}

class BankCard {
  final String id;
  final String cardNumber;
  final String expiryDate;
  final String cardHolder;
  final String type; // Visa, Mastercard

  BankCard({
    required this.id,
    required this.cardNumber,
    required this.expiryDate,
    required this.cardHolder,
    required this.type,
  });
}

class MockDataService {
  final String userName = "Sophea";
  final String membershipTier = "Gold Member";
  final String profilePic = "https://i.pravatar.cc/150?u=sophea";

  List<Account> getAccounts() {
    return [
      Account(id: "1", name: "Savings Account", balance: 12540.50, currency: "USD", type: "Savings"),
      Account(id: "2", name: "Current Account", balance: 5000000.00, currency: "KHR", type: "Current"),
      Account(id: "3", name: "E-Wallet", balance: 450.75, currency: "USD", type: "Wallet"),
    ];
  }

  List<Transaction> getRecentTransactions() {
    return [
      Transaction(id: "t1", title: "Salary Deposit", category: "Salary", amount: 3500.0, date: DateTime.now().subtract(const Duration(days: 1)), isIncome: true),
      Transaction(id: "t2", title: "Starbucks Coffee", category: "Food & Drink", amount: -4.50, date: DateTime.now().subtract(const Duration(hours: 2)), isIncome: false),
      Transaction(id: "t3", title: "Monthly Rent", category: "Housing", amount: -800.0, date: DateTime.now().subtract(const Duration(days: 3)), isIncome: false),
      Transaction(id: "t4", title: "Grocery Store", category: "Shopping", amount: -120.30, date: DateTime.now().subtract(const Duration(days: 4)), isIncome: false),
      Transaction(id: "t5", title: "Refund from Amazon", category: "Refund", amount: 45.0, date: DateTime.now().subtract(const Duration(days: 5)), isIncome: true),
      Transaction(id: "t6", title: "Internet Bill", category: "Bills", amount: -35.0, date: DateTime.now().subtract(const Duration(days: 6)), isIncome: false),
      Transaction(id: "t7", title: "Mobile Top-up", category: "Utilities", amount: -10.0, date: DateTime.now().subtract(const Duration(days: 7)), isIncome: false),
      Transaction(id: "t8", title: "Freelance Work", category: "Salary", amount: 500.0, date: DateTime.now().subtract(const Duration(days: 8)), isIncome: true),
      Transaction(id: "t9", title: "Netflix Subscription", category: "Entertainment", amount: -15.99, date: DateTime.now().subtract(const Duration(days: 9)), isIncome: false),
      Transaction(id: "t10", title: "Gym Membership", category: "Health", amount: -50.0, date: DateTime.now().subtract(const Duration(days: 10)), isIncome: false),
    ];
  }

  List<BankCard> getCards() {
    return [
      BankCard(id: "c1", cardNumber: "**** **** **** 1234", expiryDate: "12/28", cardHolder: "SOPHEA", type: "Visa"),
      BankCard(id: "c2", cardNumber: "**** **** **** 5678", expiryDate: "05/27", cardHolder: "SOPHEA", type: "Mastercard"),
    ];
  }
}

final mockDataProvider = Provider((ref) => MockDataService());

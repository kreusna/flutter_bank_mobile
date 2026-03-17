import 'package:flutter_test/flutter_test.dart';
import 'package:bank_mobile/features/transfers/ui/transfers_screen.dart';

void main() {
  group('TransferLogic Tests', () {
    test('Same bank transfer should have 0 fee', () {
      final fee = TransferLogic.calculateFee(100.0, true);
      expect(fee, 0.0);
    });

    test('Inter-bank transfer should have 1% fee', () {
      final fee = TransferLogic.calculateFee(100.0, false);
      expect(fee, 1.0);
    });

    test('validateBalance should return true if balance is sufficient', () {
      final isValid = TransferLogic.validateBalance(100.0, 150.0, 1.0);
      expect(isValid, true);
    });

    test('validateBalance should return false if balance is insufficient', () {
      final isValid = TransferLogic.validateBalance(100.0, 100.0, 1.0);
      expect(isValid, false);
    });
  });
}

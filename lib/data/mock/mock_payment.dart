import '../models/payment_method.dart';

class MockPayment {
  MockPayment._();

  static const List<PaymentMethod> methods = [
    PaymentMethod(
      id: 'pm1',
      type: PaymentType.cash,
      label: 'Cash',
      isDefault: false,
    ),
    PaymentMethod(
      id: 'pm2',
      type: PaymentType.visa,
      label: 'Visa',
      lastFourDigits: '4242',
      isDefault: true,
    ),
    PaymentMethod(
      id: 'pm3',
      type: PaymentType.mastercard,
      label: 'Mastercard',
      lastFourDigits: '8888',
    ),
    PaymentMethod(
      id: 'pm4',
      type: PaymentType.googlePay,
      label: 'Google Pay',
    ),
  ];

  static PaymentMethod get defaultMethod =>
      methods.firstWhere((m) => m.isDefault);
}

enum PaymentType { cash, visa, mastercard, googlePay, applePay }

class PaymentMethod {
  final String id;
  final PaymentType type;
  final String label;
  final String? lastFourDigits;
  final bool isDefault;

  const PaymentMethod({
    required this.id,
    required this.type,
    required this.label,
    this.lastFourDigits,
    this.isDefault = false,
  });
}

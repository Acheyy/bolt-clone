import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/bolt_colors.dart';
import '../../../data/mock/mock_payment.dart';
import '../../../data/models/payment_method.dart';
import '../../../shared/providers/ride_provider.dart';

class PaymentSelector extends StatelessWidget {
  const PaymentSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RideProvider>();
    final method = provider.paymentMethod;

    return GestureDetector(
      onTap: () => _showPaymentPicker(context),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: BoltColors.surfaceVariant,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              _iconForType(method.type),
              size: 18,
              color: _colorForType(method.type),
            ),
            const SizedBox(width: 8),
            Text(
              method.lastFourDigits != null
                  ? '${method.label} ••${method.lastFourDigits}'
                  : method.label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: BoltColors.textPrimary,
                  ),
            ),
            const SizedBox(width: 4),
            const Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 18,
              color: BoltColors.textSecondary,
            ),
          ],
        ),
      ),
    );
  }

  IconData _iconForType(PaymentType type) {
    switch (type) {
      case PaymentType.cash:
        return Icons.money_rounded;
      case PaymentType.visa:
        return Icons.credit_card_rounded;
      case PaymentType.mastercard:
        return Icons.credit_card_rounded;
      case PaymentType.googlePay:
        return Icons.wallet_rounded;
      case PaymentType.applePay:
        return Icons.apple_rounded;
    }
  }

  Color _colorForType(PaymentType type) {
    switch (type) {
      case PaymentType.cash:
        return BoltColors.cashGreen;
      case PaymentType.visa:
        return BoltColors.cardBlue;
      case PaymentType.mastercard:
        return Colors.deepOrange;
      case PaymentType.googlePay:
        return BoltColors.textPrimary;
      case PaymentType.applePay:
        return BoltColors.textPrimary;
    }
  }

  void _showPaymentPicker(BuildContext context) {
    final provider = context.read<RideProvider>();

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: BoltColors.divider,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Payment method',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            ...MockPayment.methods.map((m) => ListTile(
                  leading: Icon(
                    _iconForType(m.type),
                    color: _colorForType(m.type),
                  ),
                  title: Text(m.lastFourDigits != null
                      ? '${m.label} ••${m.lastFourDigits}'
                      : m.label),
                  trailing: provider.paymentMethod.id == m.id
                      ? const Icon(Icons.check_rounded,
                          color: BoltColors.primary)
                      : null,
                  onTap: () {
                    provider.setPaymentMethod(m);
                    Navigator.pop(context);
                  },
                )),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

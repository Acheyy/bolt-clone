import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/bolt_colors.dart';
import '../../data/mock/mock_payment.dart';
import '../../data/models/payment_method.dart';

class PaymentMethodsScreen extends StatefulWidget {
  const PaymentMethodsScreen({super.key});

  @override
  State<PaymentMethodsScreen> createState() => _PaymentMethodsScreenState();
}

class _PaymentMethodsScreenState extends State<PaymentMethodsScreen> {
  late List<PaymentMethod> _methods;

  @override
  void initState() {
    super.initState();
    _methods = List.from(MockPayment.methods);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: BoltColors.background,
      appBar: AppBar(
        title: const Text('Payment'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
            child: Text(
              'Payment methods',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _methods.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final method = _methods[index];
                return _PaymentCard(method: method);
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: SafeArea(
              top: false,
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => _showAddPaymentSheet(context),
                  icon: const Icon(Icons.add_rounded, size: 20),
                  label: const Text('Add payment method'),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showAddPaymentSheet(BuildContext context) {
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
              'Add payment method',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.credit_card_rounded,
                  color: BoltColors.cardBlue),
              title: const Text('Credit or debit card'),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.wallet_rounded,
                  color: BoltColors.textPrimary),
              title: const Text('Google Pay'),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.account_balance_rounded,
                  color: BoltColors.textSecondary),
              title: const Text('Bank transfer'),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => Navigator.pop(context),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _PaymentCard extends StatelessWidget {
  final PaymentMethod method;

  const _PaymentCard({required this.method});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: BoltColors.surface,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: _bgColor(method.type),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              _icon(method.type),
              color: _iconColor(method.type),
              size: 22,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  method.lastFourDigits != null
                      ? '${method.label} ••••${method.lastFourDigits}'
                      : method.label,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                if (method.isDefault)
                  Padding(
                    padding: const EdgeInsets.only(top: 3),
                    child: Text(
                      'Default',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: BoltColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ),
              ],
            ),
          ),
          if (method.isDefault)
            const Icon(Icons.check_circle_rounded,
                color: BoltColors.primary, size: 20),
        ],
      ),
    );
  }

  IconData _icon(PaymentType type) {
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

  Color _iconColor(PaymentType type) {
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

  Color _bgColor(PaymentType type) {
    switch (type) {
      case PaymentType.cash:
        return BoltColors.cashGreen.withValues(alpha: 0.1);
      case PaymentType.visa:
        return BoltColors.cardBlue.withValues(alpha: 0.1);
      case PaymentType.mastercard:
        return Colors.deepOrange.withValues(alpha: 0.1);
      case PaymentType.googlePay:
        return BoltColors.surfaceVariant;
      case PaymentType.applePay:
        return BoltColors.surfaceVariant;
    }
  }
}

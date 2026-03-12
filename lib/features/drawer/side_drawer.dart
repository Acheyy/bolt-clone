import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/bolt_colors.dart';
import '../../data/mock/mock_user.dart';
import '../../shared/widgets/rating_stars.dart';

class SideDrawer extends StatelessWidget {
  const SideDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final user = MockUser.profile;

    return Drawer(
      backgroundColor: BoltColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(right: Radius.circular(0)),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 32,
                    backgroundColor: BoltColors.primary.withValues(alpha: 0.15),
                    child: Text(
                      user.initials,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: BoltColors.primary,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    user.fullName,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      RatingStars(rating: user.rating),
                      const SizedBox(width: 8),
                      Text(
                        '·',
                        style: TextStyle(
                          color: BoltColors.textTertiary,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        user.phone,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            const SizedBox(height: 8),
            _DrawerItem(
              icon: Icons.history_rounded,
              label: 'Rides',
              onTap: () {
                Navigator.pop(context);
                context.push('/ride-history');
              },
            ),
            _DrawerItem(
              icon: Icons.payment_rounded,
              label: 'Payment',
              onTap: () {
                Navigator.pop(context);
                context.push('/payment');
              },
            ),
            _DrawerItem(
              icon: Icons.local_offer_rounded,
              label: 'Promotions',
              onTap: () {
                Navigator.pop(context);
                context.push('/promotions');
              },
            ),
            _DrawerItem(
              icon: Icons.work_rounded,
              label: 'Work Profile',
              onTap: () {},
              trailing: _Badge(label: 'NEW'),
            ),
            _DrawerItem(
              icon: Icons.card_giftcard_rounded,
              label: 'Free Rides',
              onTap: () {},
            ),
            _DrawerItem(
              icon: Icons.settings_rounded,
              label: 'Settings',
              onTap: () {
                Navigator.pop(context);
                context.push('/settings');
              },
            ),
            _DrawerItem(
              icon: Icons.support_agent_rounded,
              label: 'Support',
              onTap: () {},
            ),
            const Spacer(),
            const Divider(height: 1),
            _DrawerItem(
              icon: Icons.directions_car_rounded,
              label: 'Drive with Bolt',
              onTap: () {},
              textColor: BoltColors.primary,
              iconColor: BoltColors.primary,
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Widget? trailing;
  final Color? textColor;
  final Color? iconColor;

  const _DrawerItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.trailing,
    this.textColor,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(
        icon,
        color: iconColor ?? BoltColors.textSecondary,
        size: 22,
      ),
      title: Text(
        label,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w500,
              color: textColor ?? BoltColors.textPrimary,
            ),
      ),
      trailing: trailing,
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      dense: true,
      visualDensity: const VisualDensity(vertical: -1),
    );
  }
}

class _Badge extends StatelessWidget {
  final String label;

  const _Badge({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: BoltColors.primary,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 10,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

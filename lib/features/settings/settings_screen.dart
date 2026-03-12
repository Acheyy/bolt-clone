import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/bolt_colors.dart';
import '../../data/mock/mock_user.dart';
import '../../data/mock/mock_places.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _pushNotifications = true;
  bool _emailNotifications = false;
  bool _promoNotifications = true;

  @override
  Widget build(BuildContext context) {
    final user = MockUser.profile;

    return Scaffold(
      backgroundColor: BoltColors.background,
      appBar: AppBar(
        title: const Text('Settings'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile section
            Container(
              color: BoltColors.surface,
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Stack(
                    children: [
                      CircleAvatar(
                        radius: 36,
                        backgroundColor:
                            BoltColors.primary.withValues(alpha: 0.15),
                        child: Text(
                          user.initials,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                            color: BoltColors.primary,
                          ),
                        ),
                      ),
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: BoltColors.primary,
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: BoltColors.surface, width: 2),
                          ),
                          child: const Icon(Icons.camera_alt_rounded,
                              color: Colors.white, size: 14),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 18),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user.fullName,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          user.email,
                          style:
                              Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.edit_rounded,
                        color: BoltColors.textSecondary, size: 20),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),

            // Personal Information
            _SectionTitle(title: 'Personal information'),
            Container(
              color: BoltColors.surface,
              child: Column(
                children: [
                  _InfoTile(
                    icon: Icons.person_outline_rounded,
                    label: 'Full name',
                    value: user.fullName,
                  ),
                  const Divider(height: 1, indent: 56),
                  _InfoTile(
                    icon: Icons.phone_outlined,
                    label: 'Phone number',
                    value: user.phone,
                  ),
                  const Divider(height: 1, indent: 56),
                  _InfoTile(
                    icon: Icons.email_outlined,
                    label: 'Email',
                    value: user.email,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),

            // Saved places
            _SectionTitle(title: 'Saved places'),
            Container(
              color: BoltColors.surface,
              child: Column(
                children: [
                  _InfoTile(
                    icon: Icons.home_outlined,
                    label: 'Home',
                    value: MockPlaces.home.address,
                    trailing: const Icon(Icons.chevron_right_rounded,
                        color: BoltColors.textTertiary),
                  ),
                  const Divider(height: 1, indent: 56),
                  _InfoTile(
                    icon: Icons.work_outline_rounded,
                    label: 'Work',
                    value: MockPlaces.work.address,
                    trailing: const Icon(Icons.chevron_right_rounded,
                        color: BoltColors.textTertiary),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),

            // Notifications
            _SectionTitle(title: 'Notifications'),
            Container(
              color: BoltColors.surface,
              child: Column(
                children: [
                  _SwitchTile(
                    icon: Icons.notifications_outlined,
                    label: 'Push notifications',
                    value: _pushNotifications,
                    onChanged: (v) =>
                        setState(() => _pushNotifications = v),
                  ),
                  const Divider(height: 1, indent: 56),
                  _SwitchTile(
                    icon: Icons.email_outlined,
                    label: 'Email notifications',
                    value: _emailNotifications,
                    onChanged: (v) =>
                        setState(() => _emailNotifications = v),
                  ),
                  const Divider(height: 1, indent: 56),
                  _SwitchTile(
                    icon: Icons.local_offer_outlined,
                    label: 'Promo notifications',
                    value: _promoNotifications,
                    onChanged: (v) =>
                        setState(() => _promoNotifications = v),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),

            // Other
            _SectionTitle(title: 'Other'),
            Container(
              color: BoltColors.surface,
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.language_rounded,
                        color: BoltColors.textSecondary, size: 22),
                    title: const Text('Language'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'English',
                          style:
                              Theme.of(context).textTheme.bodySmall,
                        ),
                        const SizedBox(width: 4),
                        const Icon(Icons.chevron_right_rounded,
                            color: BoltColors.textTertiary),
                      ],
                    ),
                    onTap: () {},
                  ),
                  const Divider(height: 1, indent: 56),
                  ListTile(
                    leading: const Icon(Icons.info_outline_rounded,
                        color: BoltColors.textSecondary, size: 22),
                    title: const Text('About'),
                    trailing: const Icon(Icons.chevron_right_rounded,
                        color: BoltColors.textTertiary),
                    onTap: () {},
                  ),
                  const Divider(height: 1, indent: 56),
                  ListTile(
                    leading: const Icon(Icons.description_outlined,
                        color: BoltColors.textSecondary, size: 22),
                    title: const Text('Legal'),
                    trailing: const Icon(Icons.chevron_right_rounded,
                        color: BoltColors.textTertiary),
                    onTap: () {},
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),

            // Sign out
            Container(
              color: BoltColors.surface,
              child: ListTile(
                leading: const Icon(Icons.logout_rounded,
                    color: BoltColors.error, size: 22),
                title: Text(
                  'Sign out',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: BoltColors.error,
                        fontWeight: FontWeight.w500,
                      ),
                ),
                onTap: () => context.go('/home'),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Text(
        title.toUpperCase(),
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
              letterSpacing: 0.8,
              fontWeight: FontWeight.w700,
              color: BoltColors.textTertiary,
            ),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Widget? trailing;

  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: BoltColors.textSecondary, size: 22),
      title: Text(label, style: Theme.of(context).textTheme.bodySmall),
      subtitle: Text(
        value,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
            ),
      ),
      trailing: trailing,
      onTap: () {},
    );
  }
}

class _SwitchTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _SwitchTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: BoltColors.textSecondary, size: 22),
      title: Text(label),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: BoltColors.primary,
      ),
    );
  }
}

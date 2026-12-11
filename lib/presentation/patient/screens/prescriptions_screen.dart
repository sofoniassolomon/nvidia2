import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';

class PrescriptionsScreen extends ConsumerWidget {
  const PrescriptionsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Prescriptions'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {},
          ),
        ],
      ),
      body: DefaultTabController(
        length: 3,
        child: Column(
          children: [
            TabBar(
              tabs: const [
                Tab(text: 'Active'),
                Tab(text: 'History'),
                Tab(text: 'Pharmacy'),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _EmptyStateCard(
                    icon: Icons.medication_outlined,
                    title: 'No active prescriptions',
                    subtitle: 'Your active prescriptions will appear here',
                    actionLabel: 'View History',
                    onAction: () {},
                  ),
                  _EmptyStateCard(
                    icon: Icons.history_outlined,
                    title: 'No prescription history',
                    subtitle: 'Completed prescriptions will appear here',
                    actionLabel: '',
                    onAction: () {},
                  ),
                  _EmptyStateCard(
                    icon: Icons.local_pharmacy_outlined,
                    title: 'No pharmacy requests',
                    subtitle: 'Send prescriptions to pharmacies for fulfillment',
                    actionLabel: '',
                    onAction: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyStateCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String actionLabel;
  final VoidCallback onAction;

  const _EmptyStateCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.actionLabel,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 64, color: colors.onBackground.withOpacity(0.3)),
            const SizedBox(height: 16),
            Text(
              title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onBackground.withOpacity(0.6),
              ),
              textAlign: TextAlign.center,
            ),
            if (actionLabel.isNotEmpty) ...[
              const SizedBox(height: 20),
              OutlinedButton(
                onPressed: onAction,
                child: Text(actionLabel),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
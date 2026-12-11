import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';

class DoctorConsultationScreen extends ConsumerWidget {
  final String appointmentId;

  const DoctorConsultationScreen({super.key, required this.appointmentId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Consultation')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.construction_outlined, size: 64, color: colors.onBackground.withOpacity(0.3)),
            const SizedBox(height: 16),
            Text('Consultation', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Text('Coming soon...', style: theme.textTheme.bodyMedium?.copyWith(color: colors.onBackground.withOpacity(0.6))),
          ],
        ),
      ),
    );
  }
}
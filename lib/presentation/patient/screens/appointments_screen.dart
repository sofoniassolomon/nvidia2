import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';

class AppointmentsScreen extends ConsumerWidget {
  const AppointmentsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Appointments'),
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
                Tab(text: 'Upcoming'),
                Tab(text: 'Past'),
                Tab(text: 'Cancelled'),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _AppointmentList(
                    appointments: [
                      _MockAppointment(
                        id: '1',
                        doctorName: 'Dr. Hanna Alemu',
                        specialty: 'Cardiology',
                        dateTime: DateTime.now().add(const Duration(days: 2)),
                        type: 'Video',
                        status: 'scheduled',
                      ),
                      _MockAppointment(
                        id: '2',
                        doctorName: 'Dr. Samuel Tekle',
                        specialty: 'Dermatology',
                        dateTime: DateTime.now().add(const Duration(days: 5)),
                        type: 'Chat',
                        status: 'scheduled',
                      ),
                    ],
                  ),
                  _AppointmentList(
                    appointments: [
                      _MockAppointment(
                        id: '3',
                        doctorName: 'Dr. Meron Bekele',
                        specialty: 'Pediatrics',
                        dateTime: DateTime.now().subtract(const Duration(days: 10)),
                        type: 'Video',
                        status: 'completed',
                      ),
                    ],
                  ),
                  _AppointmentList(
                    appointments: [],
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

class _AppointmentList extends StatelessWidget {
  final List<_MockAppointment> appointments;

  const _AppointmentList({required this.appointments});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    if (appointments.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.calendar_month_outlined, size: 64, color: colors.onBackground.withOpacity(0.3)),
            const SizedBox(height: 16),
            Text(
              'No appointments',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Book a consultation to get started',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onBackground.withOpacity(0.6),
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: appointments.length,
      itemBuilder: (context, index) {
        final appt = appointments[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                appt.type == 'Video' ? Icons.videocam : Icons.chat,
                color: colors.onPrimaryContainer,
              ),
            ),
            title: Text(
              appt.doctorName,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(appt.specialty),
                const SizedBox(height: 4),
                Text(
                  '${_formatDate(appt.dateTime)} at ${_formatTime(appt.dateTime)}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.onBackground.withOpacity(0.7),
                  ),
                ),
              ],
            ),
            trailing: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: _getStatusColor(appt.status).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    appt.status.toUpperCase(),
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: _getStatusColor(appt.status),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  appt.type,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colors.onBackground.withOpacity(0.6),
                  ),
                ),
              ],
            ),
            onTap: () {},
          ),
        );
      },
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'scheduled':
        return AppColors.statusLow;
      case 'in_progress':
        return AppColors.statusHigh;
      case 'completed':
        return AppColors.statusNormal;
      case 'cancelled':
        return AppColors.statusCritical;
      default:
        return AppColors.emberLight['outline']!;
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  String _formatTime(DateTime date) {
    return '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }
}

class _MockAppointment {
  final String id;
  final String doctorName;
  final String specialty;
  final DateTime dateTime;
  final String type;
  final String status;

  _MockAppointment({
    required this.id,
    required this.doctorName,
    required this.specialty,
    required this.dateTime,
    required this.type,
    required this.status,
  });
}
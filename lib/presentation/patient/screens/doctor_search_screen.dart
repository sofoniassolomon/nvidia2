import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';

class DoctorSearchScreen extends ConsumerWidget {
  const DoctorSearchScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Find a Doctor'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search by name, specialty...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.mic_outlined),
                  onPressed: () {},
                ),
              ),
            ),
          ),
          // Filter Chips
          SizedBox(
            height: 50,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                FilterChip(
                  label: const Text('All Specialties'),
                  selected: true,
                  onSelected: (value) {},
                ),
                const SizedBox(width: 8),
                FilterChip(
                  label: const Text('Cardiology'),
                  onSelected: (value) {},
                ),
                const SizedBox(width: 8),
                FilterChip(
                  label: const Text('Dermatology'),
                  onSelected: (value) {},
                ),
                const SizedBox(width: 8),
                FilterChip(
                  label: const Text('Pediatrics'),
                  onSelected: (value) {},
                ),
                const SizedBox(width: 8),
                FilterChip(
                  label: const Text('Orthopedics'),
                  onSelected: (value) {},
                ),
                const SizedBox(width: 8),
                FilterChip(
                  label: const Text('Neurology'),
                  onSelected: (value) {},
                ),
              ],
            ),
          ),
          // Results
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _DoctorCard(
                  name: 'Dr. Hanna Alemu',
                  specialty: 'Cardiology',
                  subSpecialty: 'Interventional Cardiology',
                  rating: 4.9,
                  reviewCount: 124,
                  consultationFee: 500,
                  languages: ['English', 'Amharic'],
                  availableNow: true,
                  avatarUrl: null,
                  onTap: () {},
                ),
                _DoctorCard(
                  name: 'Dr. Samuel Tekle',
                  specialty: 'Dermatology',
                  subSpecialty: 'Cosmetic Dermatology',
                  rating: 4.8,
                  reviewCount: 89,
                  consultationFee: 400,
                  languages: ['English', 'Afan Oromo'],
                  availableNow: false,
                  avatarUrl: null,
                  onTap: () {},
                ),
                _DoctorCard(
                  name: 'Dr. Meron Bekele',
                  specialty: 'Pediatrics',
                  subSpecialty: 'Neonatology',
                  rating: 4.9,
                  reviewCount: 156,
                  consultationFee: 450,
                  languages: ['English', 'Amharic', 'Tigrinya'],
                  availableNow: true,
                  avatarUrl: null,
                  onTap: () {},
                ),
                _DoctorCard(
                  name: 'Dr. Selam Haile',
                  specialty: 'Orthopedics',
                  subSpecialty: 'Sports Medicine',
                  rating: 4.7,
                  reviewCount: 67,
                  consultationFee: 550,
                  languages: ['English'],
                  availableNow: false,
                  avatarUrl: null,
                  onTap: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DoctorCard extends StatelessWidget {
  final String name;
  final String specialty;
  final String subSpecialty;
  final double rating;
  final int reviewCount;
  final double consultationFee;
  final List<String> languages;
  final bool availableNow;
  final String? avatarUrl;
  final VoidCallback onTap;

  const _DoctorCard({
    required this.name,
    required this.specialty,
    required this.subSpecialty,
    required this.rating,
    required this.reviewCount,
    required this.consultationFee,
    required this.languages,
    required this.availableNow,
    this.avatarUrl,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              CircleAvatar(
                radius: 32,
                backgroundColor: colors.primaryContainer,
                backgroundImage: avatarUrl != null ? NetworkImage(avatarUrl!) : null,
                child: avatarUrl == null
                    ? Text(
                        name.split(' ').map((n) => n[0]).take(2).join(),
                        style: theme.textTheme.titleLarge?.copyWith(
                          color: colors.onPrimaryContainer,
                          fontWeight: FontWeight.w600,
                        ),
                      )
                    : null,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            name,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        if (availableNow)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.onlineIndicator.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 6,
                                  height: 6,
                                  decoration: const BoxDecoration(
                                    color: AppColors.onlineIndicator,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  'Available Now',
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: AppColors.onlineIndicator,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      specialty,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.primary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    if (subSpecialty.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        subSpecialty,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onBackground.withOpacity(0.6),
                        ),
                      ),
                    ],
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.star, size: 16, color: AppColors.statusHigh),
                        const SizedBox(width: 4),
                        Text(
                          rating.toString(),
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '($reviewCount reviews)',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.onBackground.withOpacity(0.6),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Wrap(
                      spacing: 4,
                      children: languages.map((lang) {
                        return Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: colors.surfaceVariant,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            lang,
                            style: theme.textTheme.labelSmall,
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'ETB $consultationFee',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: colors.primary,
                    ),
                  ),
                  Text(
                    '/consultation',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onBackground.withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
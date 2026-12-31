import 'package:flutter/material.dart';
import 'causes_screen.dart';

class AwarenessScreen extends StatelessWidget {
  const AwarenessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        // Hero card: What is a Heatwave?
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF03045E), Color(0xFF0077B6), Color(0xFF00B4D8)],
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.thermostat_rounded, color: Colors.white, size: 28),
                  SizedBox(width: 10),
                  Text(
                    'What Is a Heatwave?',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
              Text(
                'A heatwave is a prolonged period of abnormally hot weather—often combined with high humidity—that lasts for two or more consecutive days and pushes temperatures well above seasonal averages.',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),

        // Why Heatwaves Happen
        Text(
          'Why Heatwaves Happen',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        const _InfoCard(
          icon: Icons.air_rounded,
          title: 'Trapped High-Pressure Air',
          description:
              'Strong high-pressure systems act like a dome, trapping warm air near the ground and blocking cooling winds and rain.',
        ),
        const SizedBox(height: 10),
        const _InfoCard(
          icon: Icons.location_city_rounded,
          title: 'Urban Heat Island Effect',
          description:
              'Concrete, asphalt, and dense buildings absorb heat during the day and release it slowly at night, keeping cities hotter.',
        ),

        const SizedBox(height: 24),

        // How Heatwaves Affect People
        Text(
          'How Heatwaves Affect People',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        const _InfoCard(
          icon: Icons.water_drop_outlined,
          title: 'Dehydration & Heat Exhaustion',
          description:
              'Rapid sweating depletes water and essential salts, causing dizziness, fatigue, muscle cramps, and nausea.',
        ),
        const SizedBox(height: 10),
        const _InfoCard(
          icon: Icons.favorite_border_rounded,
          title: 'Cardiovascular & Organ Strain',
          description:
              'The heart works harder to pump blood to the skin for cooling, which can trigger heat stroke if body temperature exceeds 40°C.',
        ),
        const SizedBox(height: 10),
        const _InfoCard(
          icon: Icons.groups_rounded,
          title: 'Higher-Risk Groups',
          description:
              'Older adults, infants, outdoor workers, athletes, and people with heart, lung, or kidney conditions face the greatest risk.',
        ),
        const SizedBox(height: 20),
        FilledButton.icon(
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const CausesScreen(),
              ),
            );
          },
          icon: const Icon(Icons.arrow_forward_rounded),
          label: const Text('Explore Major Causes of Heatwaves'),
        ),
      ],
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _InfoCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              backgroundColor: theme.colorScheme.primaryContainer,
              foregroundColor: theme.colorScheme.onPrimaryContainer,
              child: Icon(icon),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                      height: 1.4,
                    ),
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

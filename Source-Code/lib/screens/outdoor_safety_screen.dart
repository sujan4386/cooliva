import 'package:flutter/material.dart';

class OutdoorSafetyScreen extends StatelessWidget {
  const OutdoorSafetyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Outdoor Safety Instructions',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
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
                    Icon(Icons.directions_walk_rounded,
                        color: Colors.white, size: 28),
                    SizedBox(width: 10),
                    Text(
                      'Stay Safe Outside',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Text(
                  'Timing your outdoor activities and taking regular cooling breaks drastically lowers your risk of heat exhaustion and heat stroke.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13.5,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'When to Avoid Direct Sunlight',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const _OutdoorCard(
            icon: Icons.wb_sunny_outlined,
            title: 'Peak Heat Window: 11:00 AM – 4:00 PM',
            description:
                'UV radiation and air temperatures peak during these hours. Stay indoors or in shaded areas whenever possible.',
          ),
          const SizedBox(height: 10),
          const _OutdoorCard(
            icon: Icons.schedule_rounded,
            title: 'Safer Hours: Before 10 AM or After 5 PM',
            description:
                'Plan commuting, errands, gardening, and exercise for early morning or late evening when the sun is lower.',
          ),
          const SizedBox(height: 20),
          Text(
            'How to Stay Safe Outside',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const _OutdoorCard(
            icon: Icons.park_outlined,
            title: 'Take Frequent Shade Breaks',
            description:
                'Rest in the shade or an air-conditioned space for at least 10 minutes every 30–45 minutes of outdoor activity.',
          ),
          const SizedBox(height: 10),
          const _OutdoorCard(
            icon: Icons.speed_rounded,
            title: 'Pace Yourself',
            description:
                'Slow down strenuous work or workouts. High heat puts extra strain on your heart and lungs.',
          ),
          const SizedBox(height: 10),
          const _OutdoorCard(
            icon: Icons.group_outlined,
            title: 'Use the Buddy System',
            description:
                'Work or exercise with a partner so you can watch each other for early signs of heat stress.',
          ),
          const SizedBox(height: 10),
          const _OutdoorCard(
            icon: Icons.warning_amber_rounded,
            title: 'Stop at the First Warning Sign',
            description:
                'If you feel dizzy, nauseous, or unusually weak, stop immediately, move to shade, and sip cool water.',
          ),
        ],
      ),
    );
  }
}

class _OutdoorCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _OutdoorCard({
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

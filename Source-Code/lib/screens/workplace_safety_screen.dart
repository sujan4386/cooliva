import 'package:flutter/material.dart';

class WorkplaceSafetyScreen extends StatelessWidget {
  const WorkplaceSafetyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Workplace Safety',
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
                    Icon(Icons.engineering_rounded,
                        color: Colors.white, size: 28),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Outdoor Worker Safety',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Text(
                  'Construction, delivery, agriculture, and utility teams face high heat-stress risk. Follow these workplace precautions.',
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
          _WorkCard(
            icon: Icons.water_drop_rounded,
            title: 'Hydration & Shaded Rest Breaks',
            color: theme.colorScheme.primary,
            items: const [
              'Keep cool drinking water stations close to every work zone.',
              'Drink 250 ml of water every 20 minutes—do not wait for thirst.',
              'Take mandatory 10–15 minute rest breaks in shade or AC every hour.',
            ],
          ),
          const SizedBox(height: 12),
          _WorkCard(
            icon: Icons.schedule_rounded,
            title: 'Scheduling & Acclimatization',
            color: theme.colorScheme.primary,
            items: const [
              'Shift heavy physical labor to early morning (before 10 AM) or late afternoon.',
              'Gradually build heat tolerance for new or returning workers over 7–14 days.',
              'Rotate workers on high-heat tasks to reduce continuous exposure.',
            ],
          ),
          const SizedBox(height: 12),
          _WorkCard(
            icon: Icons.health_and_safety_rounded,
            title: 'Protective Gear & Buddy System',
            color: theme.colorScheme.primary,
            items: const [
              'Wear breathable, light-colored high-visibility clothing and UV eyewear.',
              'Use wide-brimmed hard-hat sunshades and cooling neck wraps.',
              'Pair workers using a buddy system to spot dizziness or confusion early.',
            ],
          ),
        ],
      ),
    );
  }
}

class _WorkCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;
  final List<String> items;

  const _WorkCard({
    required this.icon,
    required this.title,
    required this.color,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: theme.colorScheme.primaryContainer,
                  foregroundColor: theme.colorScheme.onPrimaryContainer,
                  child: Icon(icon),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.check_circle_outline_rounded,
                        size: 18, color: color),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        item,
                        style: theme.textTheme.bodySmall?.copyWith(height: 1.4),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class HydrationGuideScreen extends StatefulWidget {
  const HydrationGuideScreen({super.key});

  @override
  State<HydrationGuideScreen> createState() => _HydrationGuideScreenState();
}

class _HydrationGuideScreenState extends State<HydrationGuideScreen> {
  int _waterMl = 1250;
  static const int _goalMl = 3000;

  void _addWater(int amount) {
    setState(() {
      _waterMl = (_waterMl + amount).clamp(0, 6000);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final progress = (_waterMl / _goalMl).clamp(0.0, 1.0);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Hydration Guide',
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
                    Icon(Icons.water_drop_rounded, color: Colors.white, size: 28),
                    SizedBox(width: 10),
                    Text(
                      'Why Water Matters',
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
                  'In hot weather, your body cools itself by sweating. Drinking enough water replaces lost fluids, keeps blood flowing to your skin, and prevents heat exhaustion.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13.5,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),

          // Interactive Water Tracker
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Today\'s Hydration',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '$_waterMl / $_goalMl ml',
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  LinearProgressIndicator(
                    value: progress,
                    minHeight: 10,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      OutlinedButton.icon(
                        onPressed: () => _addWater(-250),
                        icon: const Icon(Icons.remove_rounded),
                        label: const Text('250 ml'),
                      ),
                      const SizedBox(width: 10),
                      FilledButton.icon(
                        onPressed: () => _addWater(250),
                        icon: const Icon(Icons.add_rounded),
                        label: const Text('Add 250 ml'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 18),
          _GuideCard(
            icon: Icons.schedule_rounded,
            title: 'How Much & When to Drink',
            points: const [
              'Aim for 2.5 to 3.5 liters per day during extreme heat.',
              'Sip 150–250 ml every 20–30 minutes rather than waiting until you feel thirsty.',
              'Drink extra water before and after any outdoor activity.',
            ],
          ),
          const SizedBox(height: 12),
          _GuideCard(
            icon: Icons.warning_amber_rounded,
            title: 'Signs of Dehydration',
            points: const [
              'Dry mouth, chapped lips, or feeling unusually tired.',
              'Dark yellow urine (pale straw color means good hydration).',
              'Dizziness, headache, or muscle cramps.',
            ],
          ),
        ],
      ),
    );
  }
}

class _GuideCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final List<String> points;

  const _GuideCard({
    required this.icon,
    required this.title,
    required this.points,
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
                Icon(icon, color: theme.colorScheme.primary),
                const SizedBox(width: 10),
                Text(
                  title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ...points.map(
              (p) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('• ', style: TextStyle(color: theme.colorScheme.primary)),
                    Expanded(
                      child: Text(
                        p,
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

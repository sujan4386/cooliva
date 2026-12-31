import 'package:flutter/material.dart';

class HomeCoolingScreen extends StatelessWidget {
  const HomeCoolingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Home Cooling Guide',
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
                    Icon(Icons.home_rounded, color: Colors.white, size: 28),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Natural Home Cooling',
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
                  'Simple, low-energy ways to keep your home cooler without overusing air conditioning.',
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
          _CoolingCard(
            icon: Icons.curtains_closed_rounded,
            title: '1. Block Sunlight Early',
            color: theme.colorScheme.primary,
            items: const [
              'Close blinds, curtains, or shutters on sun-facing windows before 10:00 AM.',
              'Use light-colored or reflective curtains to bounce heat back outside.',
            ],
          ),
          const SizedBox(height: 12),
          _CoolingCard(
            icon: Icons.air_rounded,
            title: '2. Cross-Ventilation & Night Air',
            color: theme.colorScheme.primary,
            items: const [
              'Open opposite windows late at night and early morning to flush out trapped heat.',
              'Place a shallow bowl of ice in front of a table fan for an instant cool breeze.',
            ],
          ),
          const SizedBox(height: 12),
          _CoolingCard(
            icon: Icons.power_off_rounded,
            title: '3. Cut Indoor Heat Sources',
            color: theme.colorScheme.primary,
            items: const [
              'Cook during cooler hours or use a microwave instead of a hot oven.',
              'Turn off or unplug unused electronics and switch to cool-running LED bulbs.',
            ],
          ),
          const SizedBox(height: 12),
          _CoolingCard(
            icon: Icons.eco_rounded,
            title: '4. Natural Moisture & Shade',
            color: theme.colorScheme.primary,
            items: const [
              'Keep indoor plants near sunny windows to absorb heat and add natural humidity.',
              'Swap heavy bedding for breathable cotton sheets.',
            ],
          ),
        ],
      ),
    );
  }
}

class _CoolingCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;
  final List<String> items;

  const _CoolingCard({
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

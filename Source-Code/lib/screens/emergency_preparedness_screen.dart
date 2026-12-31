import 'package:flutter/material.dart';

class EmergencyPreparednessScreen extends StatelessWidget {
  const EmergencyPreparednessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Emergency Preparedness',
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
                    Icon(Icons.backpack_rounded, color: Colors.white, size: 28),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Heatwave Emergency Kit',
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
                  'Power outages and extreme heat often happen together. Keep these essential items and precautions ready.',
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
            'Essential Items to Keep Ready',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const _PrepCard(
            icon: Icons.inventory_2_outlined,
            title: 'Emergency Supplies',
            items: [
              'Bottled drinking water (at least 3 liters per person per day).',
              'Oral rehydration salts (ORS) or electrolyte packets.',
              'Battery-powered portable fan and a fully charged power bank.',
              'Instant cold packs, cooling towels, and unscented wet wipes.',
              'Basic first-aid kit, digital thermometer, and regular medications.',
              'Written list of local emergency numbers and family contacts.',
            ],
          ),

          const SizedBox(height: 18),
          Text(
            'Preparedness Precautions',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const _PrepCard(
            icon: Icons.shield_outlined,
            title: 'Before & During a Heatwave',
            items: [
              'Know the nearest public cooling centers (libraries, malls, community halls).',
              'Store heat-sensitive medicines in a cool, dry place below 25°C.',
              'Freeze water bottles in advance to use as ice packs during power cuts.',
              'Set up a daily check-in plan with elderly relatives and neighbors.',
            ],
          ),
        ],
      ),
    );
  }
}

class _PrepCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final List<String> items;

  const _PrepCard({
    required this.icon,
    required this.title,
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
                Text(
                  title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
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
                        size: 18, color: theme.colorScheme.primary),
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

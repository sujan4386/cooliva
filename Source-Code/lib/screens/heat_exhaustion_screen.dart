import 'package:flutter/material.dart';

class HeatExhaustionScreen extends StatelessWidget {
  const HeatExhaustionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Heat Exhaustion',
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
                    Icon(Icons.healing_rounded, color: Colors.white, size: 28),
                    SizedBox(width: 10),
                    Text(
                      'Heat Exhaustion Guide',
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
                  'Heat exhaustion happens when the body loses too much water and salt through heavy sweating. Quick cooling prevents it from becoming life-threatening heat stroke.',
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
            'Symptoms',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const _SectionCard(
            icon: Icons.water_drop_outlined,
            title: 'Physical Symptoms',
            items: [
              'Heavy sweating with cool, pale, or clammy skin.',
              'Dizziness, lightheadedness, or sudden fatigue.',
              'Nausea, headache, or painful muscle cramps.',
              'Fast, weak pulse.',
            ],
          ),

          const SizedBox(height: 16),
          Text(
            'Warning Signs (Call Emergency)',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.error,
            ),
          ),
          const SizedBox(height: 10),
          _SectionCard(
            icon: Icons.emergency_rounded,
            title: 'When to Seek Immediate Medical Help',
            accentColor: theme.colorScheme.error,
            items: const [
              'Person becomes confused, slurs speech, or faints.',
              'Vomiting prevents keeping fluids down.',
              'Symptoms worsen or last longer than 30 minutes.',
              'Body temperature rises above 40°C (104°F) — possible heat stroke.',
            ],
          ),

          const SizedBox(height: 16),
          Text(
            'Immediate Safety Actions',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const _ActionStep(
            step: '1',
            title: 'Move to a Cool Place',
            description: 'Get into shade or an air-conditioned room immediately.',
          ),
          const SizedBox(height: 8),
          const _ActionStep(
            step: '2',
            title: 'Loosen Clothing & Cool the Skin',
            description:
                'Loosen tight clothes and apply cool, wet cloths to the neck, armpits, and forehead.',
          ),
          const SizedBox(height: 8),
          const _ActionStep(
            step: '3',
            title: 'Sip Cool Water Slowly',
            description:
                'Drink small sips of cool water or an electrolyte drink if fully alert.',
          ),
          const SizedBox(height: 8),
          const _ActionStep(
            step: '4',
            title: 'Rest & Monitor',
            description:
                'Lie down with legs slightly elevated and stay with the person until they recover.',
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final List<String> items;
  final Color? accentColor;

  const _SectionCard({
    required this.icon,
    required this.title,
    required this.items,
    this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = accentColor ?? theme.colorScheme.primary;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color),
                const SizedBox(width: 10),
                Text(
                  title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ...items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('• ', style: TextStyle(color: color)),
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

class _ActionStep extends StatelessWidget {
  final String step;
  final String title;
  final String description;

  const _ActionStep({
    required this.step,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 14,
              backgroundColor: theme.colorScheme.primary,
              foregroundColor: Colors.white,
              child: Text(
                step,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 12),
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

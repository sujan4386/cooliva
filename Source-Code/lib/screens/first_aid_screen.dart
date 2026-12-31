import 'package:flutter/material.dart';

class FirstAidScreen extends StatelessWidget {
  const FirstAidScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'First Aid Guide',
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
                    Icon(Icons.medical_services_rounded,
                        color: Colors.white, size: 28),
                    SizedBox(width: 10),
                    Text(
                      'Heat-Related First Aid',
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
                  'Follow these simple step-by-step instructions to help someone experiencing heat cramps, heat exhaustion, or heat stroke.',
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
          _FirstAidSection(
            title: '1. Heat Cramps',
            subtitle: 'Painful muscle spasms after heavy sweating',
            accentColor: theme.colorScheme.primary,
            steps: const [
              'Stop all physical activity and move to a cool, shaded place.',
              'Sip cool water or an electrolyte drink.',
              'Gently stretch and massage the cramped muscle.',
              'Rest for several hours before resuming activity.',
            ],
          ),
          const SizedBox(height: 14),
          _FirstAidSection(
            title: '2. Heat Exhaustion',
            subtitle: 'Heavy sweating, dizziness, nausea, cool clammy skin',
            accentColor: theme.colorScheme.primary,
            steps: const [
              'Move the person to shade or an air-conditioned room.',
              'Loosen or remove excess clothing.',
              'Apply cool, wet cloths to the neck, armpits, and forehead.',
              'Give small sips of cool water if they are fully alert.',
              'Lie them down with legs slightly raised and monitor closely.',
            ],
          ),
          const SizedBox(height: 14),
          _FirstAidSection(
            title: '3. Heat Stroke (Emergency)',
            subtitle: 'Temp >40°C (104°F), confusion, hot/dry skin, fainting',
            accentColor: theme.colorScheme.error,
            steps: const [
              'Call emergency medical services immediately.',
              'Move the person to a cool place and remove outer clothing.',
              'Cool rapidly with ice packs on the neck, armpits, and groin, or spray with cool water.',
              'Do NOT give fluids if the person is confused, drowsy, or unconscious.',
            ],
          ),
        ],
      ),
    );
  }
}

class _FirstAidSection extends StatelessWidget {
  final String title;
  final String subtitle;
  final Color accentColor;
  final List<String> steps;

  const _FirstAidSection({
    required this.title,
    required this.subtitle,
    required this.accentColor,
    required this.steps,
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
            Text(
              title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: accentColor,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 12),
            ...List.generate(steps.length, (i) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 11,
                      backgroundColor: accentColor,
                      foregroundColor: Colors.white,
                      child: Text(
                        '${i + 1}',
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        steps[i],
                        style: theme.textTheme.bodySmall?.copyWith(height: 1.4),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

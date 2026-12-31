import 'package:flutter/material.dart';

class HeatStrokeScreen extends StatelessWidget {
  const HeatStrokeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Heat Stroke Awareness',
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
                colors: [Color(0xFF9B1C1C), Color(0xFFB91C1C), Color(0xFF0077B6)],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.emergency_rounded, color: Colors.white, size: 28),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Heat Stroke Is a Medical Emergency',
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
                  'Heat stroke occurs when the body\'s temperature control fails and core temperature rises above 40°C (104°F). Call emergency services immediately.',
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
            'Serious Symptoms',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.error,
            ),
          ),
          const SizedBox(height: 10),
          _EmergencyCard(
            icon: Icons.thermostat_rounded,
            title: 'Critical Warning Signs',
            color: theme.colorScheme.error,
            items: const [
              'Body temperature above 40°C (104°F).',
              'Confusion, slurred speech, agitation, or seizures.',
              'Hot, dry, or flushed skin (sweating may stop).',
              'Rapid, strong heartbeat and throbbing headache.',
              'Fainting or loss of consciousness.',
            ],
          ),

          const SizedBox(height: 16),
          Text(
            'Why Emergency Medical Help Is Critical',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          _EmergencyCard(
            icon: Icons.local_hospital_rounded,
            title: 'Life-Threatening Organ Risk',
            color: theme.colorScheme.primary,
            items: const [
              'Without rapid medical treatment, heat stroke can cause permanent damage to the brain, heart, kidneys, and muscles.',
              'Every minute of delay increases the risk of severe complications.',
            ],
          ),

          const SizedBox(height: 16),
          Text(
            'While Waiting for Emergency Help',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const _StepTile(
            step: '1',
            title: 'Call Emergency Services Immediately',
            description: 'Dial your local emergency number before anything else.',
          ),
          const SizedBox(height: 8),
          const _StepTile(
            step: '2',
            title: 'Cool Rapidly',
            description:
                'Move the person to shade or AC. Apply ice packs or cold wet towels to the neck, armpits, and groin.',
          ),
          const SizedBox(height: 8),
          const _StepTile(
            step: '3',
            title: 'Do NOT Give Fluids',
            description:
                'Never give water or drinks to someone who is confused, drowsy, or unconscious.',
          ),
        ],
      ),
    );
  }
}

class _EmergencyCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;
  final List<String> items;

  const _EmergencyCard({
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

class _StepTile extends StatelessWidget {
  final String step;
  final String title;
  final String description;

  const _StepTile({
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
              backgroundColor: theme.colorScheme.error,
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

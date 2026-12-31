import 'package:flutter/material.dart';

class ClothingSunScreen extends StatelessWidget {
  const ClothingSunScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Clothing & Sun Protection',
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
                    Icon(Icons.wb_sunny_rounded, color: Colors.white, size: 28),
                    SizedBox(width: 10),
                    Text(
                      'Dress Smart, Block UV',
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
                  'Choosing breathable fabrics and blocking direct UV rays keeps your skin cooler and prevents sunburn and heat stress.',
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
            'Suitable Clothing',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const _MethodCard(
            icon: Icons.palette_outlined,
            title: 'Light-Colored Fabrics',
            description:
                'White, pastel, and light-toned clothes reflect sunlight rather than absorbing heat like dark colors.',
          ),
          const SizedBox(height: 10),
          const _MethodCard(
            icon: Icons.air_rounded,
            title: 'Loose & Breathable Weaves',
            description:
                'Natural cotton, linen, or moisture-wicking athletic fabrics allow air to circulate and sweat to evaporate.',
          ),
          const SizedBox(height: 10),
          const _MethodCard(
            icon: Icons.do_not_disturb_on_outlined,
            title: 'What to Avoid',
            description:
                'Avoid tight-fitting, heavy, or non-breathable synthetic garments that trap heat and moisture against the skin.',
          ),
          const SizedBox(height: 20),
          Text(
            'Sun Protection Methods',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          const _MethodCard(
            icon: Icons.health_and_safety_outlined,
            title: 'Broad-Spectrum Sunscreen (SPF 30+)',
            description:
                'Apply generously 20 minutes before going outdoors and reapply every 2 hours or after sweating.',
          ),
          const SizedBox(height: 10),
          const _MethodCard(
            icon: Icons.face_retouching_natural_rounded,
            title: 'Wide-Brimmed Hat',
            description:
                'A hat with a 7–10 cm brim shields your face, ears, and the back of your neck from direct sun.',
          ),
          const SizedBox(height: 10),
          const _MethodCard(
            icon: Icons.visibility_outlined,
            title: 'UV400 Sunglasses',
            description:
                'Protects your eyes from intense UV radiation and reduces glare during peak daylight hours.',
          ),
          const SizedBox(height: 10),
          const _MethodCard(
            icon: Icons.beach_access_rounded,
            title: 'UV Umbrella & Shade',
            description:
                'Carry a reflective or dark-lined UV umbrella when walking in open areas without tree cover.',
          ),
        ],
      ),
    );
  }
}

class _MethodCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _MethodCard({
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

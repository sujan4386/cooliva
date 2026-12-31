import 'package:flutter/material.dart';

class CausesScreen extends StatelessWidget {
  const CausesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Major Causes of Heatwaves',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF03045E), Color(0xFF0077B6)],
              ),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Text(
              'Heatwaves happen when weather patterns and human-made environments trap excess heat near the Earth\'s surface.',
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                height: 1.45,
              ),
            ),
          ),
          const SizedBox(height: 18),
          _CauseCard(
            title: '1. High-Pressure Heat Dome',
            description:
                'A strong high-pressure system acts like a lid in the atmosphere, pushing warm air downward and blocking cool winds and rain clouds.',
            painter: _HeatDomePainter(theme.colorScheme.primary),
          ),
          const SizedBox(height: 14),
          _CauseCard(
            title: '2. Urban Heat Island Effect',
            description:
                'Dark roads, concrete buildings, and lack of shade absorb sunlight all day and release heat slowly at night, making cities much hotter.',
            painter: _UrbanHeatPainter(theme.colorScheme.primary),
          ),
          const SizedBox(height: 14),
          _CauseCard(
            title: '3. Global Warming & Climate Change',
            description:
                'Higher average global temperatures raise the baseline, turning normal summer days into extreme, longer-lasting heatwaves.',
            painter: _ClimateChangePainter(theme.colorScheme.primary),
          ),
          const SizedBox(height: 14),
          _CauseCard(
            title: '4. Deforestation & Dry Soil',
            description:
                'Fewer trees mean less shade and less moisture evaporating into the air, which removes nature\'s built-in cooling system.',
            painter: _DrySoilPainter(theme.colorScheme.primary),
          ),
        ],
      ),
    );
  }
}

class _CauseCard extends StatelessWidget {
  final String title;
  final String description;
  final CustomPainter painter;

  const _CauseCard({
    required this.title,
    required this.description,
    required this.painter,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 84,
              height: 84,
              decoration: BoxDecoration(
                color: theme.colorScheme.primaryContainer.withValues(alpha: 0.45),
                borderRadius: BorderRadius.circular(14),
              ),
              child: CustomPaint(painter: painter),
            ),
            const SizedBox(width: 16),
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
                  const SizedBox(height: 6),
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

class _HeatDomePainter extends CustomPainter {
  final Color color;
  _HeatDomePainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.6
      ..strokeCap = StrokeCap.round;

    // Dome arc
    final rect = Rect.fromLTWH(10, 18, size.width - 20, size.height - 24);
    canvas.drawArc(rect, 3.14, 3.14, false, paint);
    // Ground line
    canvas.drawLine(
      Offset(10, size.height - 18),
      Offset(size.width - 10, size.height - 18),
      paint,
    );
    // Downward heat arrows
    for (final x in [size.width * 0.35, size.width * 0.5, size.width * 0.65]) {
      canvas.drawLine(Offset(x, 34), Offset(x, 54), paint);
      canvas.drawLine(Offset(x - 4, 50), Offset(x, 54), paint);
      canvas.drawLine(Offset(x + 4, 50), Offset(x, 54), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _UrbanHeatPainter extends CustomPainter {
  final Color color;
  _UrbanHeatPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4;

    // Buildings
    canvas.drawRect(const Rect.fromLTWH(14, 36, 16, 32), paint);
    canvas.drawRect(const Rect.fromLTWH(34, 24, 18, 44), paint);
    canvas.drawRect(const Rect.fromLTWH(56, 40, 14, 28), paint);
    // Sun rays
    canvas.drawCircle(const Offset(22, 18), 6, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ClimateChangePainter extends CustomPainter {
  final Color color;
  _ClimateChangePainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;

    // Thermometer stem & bulb
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(36, 14, 12, 40),
        const Radius.circular(6),
      ),
      paint,
    );
    canvas.drawCircle(const Offset(42, 60), 9, paint);
    // Rising arrow
    canvas.drawLine(const Offset(60, 56), const Offset(60, 22), paint);
    canvas.drawLine(const Offset(55, 28), const Offset(60, 22), paint);
    canvas.drawLine(const Offset(65, 28), const Offset(60, 22), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _DrySoilPainter extends CustomPainter {
  final Color color;
  _DrySoilPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;

    // Dry cracked ground
    canvas.drawLine(const Offset(12, 60), const Offset(72, 60), paint);
    canvas.drawLine(const Offset(26, 60), const Offset(32, 68), paint);
    canvas.drawLine(const Offset(54, 60), const Offset(48, 68), paint);
    // Bare tree trunk & branches
    canvas.drawLine(const Offset(42, 60), const Offset(42, 30), paint);
    canvas.drawLine(const Offset(42, 42), const Offset(30, 30), paint);
    canvas.drawLine(const Offset(42, 38), const Offset(54, 26), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SafetyChecklistScreen extends StatefulWidget {
  const SafetyChecklistScreen({super.key});

  @override
  State<SafetyChecklistScreen> createState() => _SafetyChecklistScreenState();
}

class _SafetyChecklistScreenState extends State<SafetyChecklistScreen> {
  static const String _prefsKey = 'cooliva_safety_checklist';

  final List<_ChecklistItem> _items = [
    _ChecklistItem(
      id: 'water',
      title: 'Pack & drink cool water regularly',
      subtitle: 'Keep a reusable water bottle with you all day.',
    ),
    _ChecklistItem(
      id: 'peak_sun',
      title: 'Avoid direct sun (11 AM – 4 PM)',
      subtitle: 'Schedule outdoor errands for early morning or evening.',
    ),
    _ChecklistItem(
      id: 'clothing',
      title: 'Wear loose, light-colored cotton clothes',
      subtitle: 'Helps reflect sunlight and lets sweat evaporate.',
    ),
    _ChecklistItem(
      id: 'sunscreen',
      title: 'Apply SPF 30+ sunscreen & wear a hat',
      subtitle: 'Reapply every 2 hours when outdoors.',
    ),
    _ChecklistItem(
      id: 'blinds',
      title: 'Close blinds & curtains on sunny windows',
      subtitle: 'Blocks indoor heat buildup during peak afternoon.',
    ),
    _ChecklistItem(
      id: 'car_check',
      title: 'Never leave children or pets in parked cars',
      subtitle: 'Always double-check the back seat before locking.',
    ),
    _ChecklistItem(
      id: 'neighbors',
      title: 'Check on elderly or vulnerable neighbors',
      subtitle: 'Ensure they have cool water and working fans/AC.',
    ),
    _ChecklistItem(
      id: 'emergency',
      title: 'Save local emergency numbers',
      subtitle: 'Be ready to act fast if heat stroke signs appear.',
    ),
  ];

  final Set<String> _completedIds = {};

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_prefsKey) ?? [];
    if (mounted) {
      setState(() {
        _completedIds.addAll(saved);
      });
    }
  }

  Future<void> _toggleItem(String id) async {
    setState(() {
      if (_completedIds.contains(id)) {
        _completedIds.remove(id);
      } else {
        _completedIds.add(id);
      }
    });
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_prefsKey, _completedIds.toList());
  }

  Future<void> _resetAll() async {
    setState(() => _completedIds.clear());
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_prefsKey);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final completed = _completedIds.length;
    final total = _items.length;
    final progress = total == 0 ? 0.0 : completed / total;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Safety Checklist',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: 'Reset Checklist',
            icon: const Icon(Icons.refresh_rounded),
            onPressed: _resetAll,
          ),
        ],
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Daily Heatwave Readiness',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '$completed / $total',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                LinearProgressIndicator(
                  value: progress,
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(8),
                  backgroundColor: Colors.white.withValues(alpha: 0.25),
                  valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          ..._items.map((item) {
            final isDone = _completedIds.contains(item.id);
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: CheckboxListTile(
                  value: isDone,
                  onChanged: (_) => _toggleItem(item.id),
                  controlAffinity: ListTileControlAffinity.leading,
                  title: Text(
                    item.title,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      decoration: isDone ? TextDecoration.lineThrough : null,
                      color: isDone ? theme.colorScheme.outline : null,
                    ),
                  ),
                  subtitle: Text(
                    item.subtitle,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _ChecklistItem {
  final String id;
  final String title;
  final String subtitle;

  const _ChecklistItem({
    required this.id,
    required this.title,
    required this.subtitle,
  });
}

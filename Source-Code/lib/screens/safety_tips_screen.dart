import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'clothing_sun_screen.dart';
import 'emergency_preparedness_screen.dart';
import 'first_aid_screen.dart';
import 'heat_exhaustion_screen.dart';
import 'heat_stroke_screen.dart';
import 'home_cooling_screen.dart';
import 'hydration_guide_screen.dart';
import 'outdoor_safety_screen.dart';
import 'safety_checklist_screen.dart';
import 'vulnerable_groups_screen.dart';
import 'workplace_safety_screen.dart';

class SafetyTipsScreen extends StatefulWidget {
  const SafetyTipsScreen({super.key});

  @override
  State<SafetyTipsScreen> createState() => _SafetyTipsScreenState();
}

class _SafetyTipsScreenState extends State<SafetyTipsScreen> {
  static const String _bookmarksKey = 'cooliva_bookmarked_tips';
  final Set<String> _bookmarkedIds = {};
  bool _showBookmarkedOnly = false;

  @override
  void initState() {
    super.initState();
    _loadBookmarks();
  }

  Future<void> _loadBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_bookmarksKey) ?? [];
    if (mounted) {
      setState(() => _bookmarkedIds.addAll(saved));
    }
  }

  Future<void> _toggleBookmark(String id) async {
    setState(() {
      if (_bookmarkedIds.contains(id)) {
        _bookmarkedIds.remove(id);
      } else {
        _bookmarkedIds.add(id);
      }
    });
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_bookmarksKey, _bookmarkedIds.toList());
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final sections = [
      (
        id: 'hydration',
        icon: Icons.water_drop_rounded,
        title: 'Hydration & Nutrition',
        tips: const [
          'Drink cool water every 20–30 minutes, even if you do not feel thirsty.',
          'Replenish electrolytes with oral rehydration salts or coconut water if sweating heavily.',
          'Avoid alcohol, excessive caffeine, and very sugary drinks that increase fluid loss.',
          'Eat light, water-rich foods like watermelon, cucumber, and citrus fruits.',
        ],
      ),
      (
        id: 'clothing',
        icon: Icons.checkroom_rounded,
        title: 'Clothing & Sun Protection',
        tips: const [
          'Wear loose-fitting, lightweight, light-colored cotton or linen clothing.',
          'Use a wide-brimmed hat and UV-blocking sunglasses when stepping outside.',
          'Apply broad-spectrum SPF 30+ sunscreen 20 minutes before sun exposure.',
        ],
      ),
      (
        id: 'indoor',
        icon: Icons.home_rounded,
        title: 'Indoor & Home Cooling',
        tips: const [
          'Keep curtains, blinds, or shades closed on sun-facing windows during the day.',
          'Take cool showers or place a damp cool cloth on your neck and wrists.',
          'Never leave children, older adults, or pets inside a parked vehicle—even for a minute.',
        ],
      ),
      (
        id: 'outdoor',
        icon: Icons.directions_walk_rounded,
        title: 'Outdoor & Activity Planning',
        tips: const [
          'Schedule strenuous outdoor work or exercise before 10:00 AM or after 5:00 PM.',
          'Take frequent rest breaks in shaded or air-conditioned areas.',
          'Check on elderly neighbors, infants, and anyone without reliable cooling.',
        ],
      ),
    ];

    final visibleSections = _showBookmarkedOnly
        ? sections.where((s) => _bookmarkedIds.contains(s.id)).toList()
        : sections;

    return ListView(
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
                  Icon(Icons.shield_rounded, color: Colors.white, size: 28),
                  SizedBox(width: 10),
                  Text(
                    'Extreme Heat Protection',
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
                'Follow these practical steps to protect yourself, your family, and your community during extreme heat.',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 13.5,
                  height: 1.45,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            FilterChip(
              label: Text('Saved Bookmarks (${_bookmarkedIds.length})'),
              selected: _showBookmarkedOnly,
              avatar: const Icon(Icons.bookmark_rounded, size: 18),
              onSelected: (val) => setState(() => _showBookmarkedOnly = val),
            ),
          ],
        ),
        const SizedBox(height: 14),
        if (visibleSections.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                'No bookmarked tips yet. Tap the bookmark icon on any safety tip card to save it here.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          )
        else
          ...visibleSections.map(
            (s) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: _TipSection(
                icon: s.icon,
                title: s.title,
                color: theme.colorScheme.primary,
                tips: s.tips,
                isBookmarked: _bookmarkedIds.contains(s.id),
                onToggleBookmark: () => _toggleBookmark(s.id),
              ),
            ),
          ),
        const SizedBox(height: 6),
        FilledButton.icon(
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const HydrationGuideScreen(),
              ),
            );
          },
          icon: const Icon(Icons.water_drop_rounded),
          label: const Text('Open Hydration Guide'),
        ),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const ClothingSunScreen(),
              ),
            );
          },
          icon: const Icon(Icons.wb_sunny_rounded),
          label: const Text('Clothing & Sun Protection Guide'),
        ),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const OutdoorSafetyScreen(),
              ),
            );
          },
          icon: const Icon(Icons.directions_walk_rounded),
          label: const Text('Outdoor Safety Instructions'),
        ),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const HeatExhaustionScreen(),
              ),
            );
          },
          icon: const Icon(Icons.healing_rounded),
          label: const Text('Heat Exhaustion First Aid'),
        ),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const HeatStrokeScreen(),
              ),
            );
          },
          icon: const Icon(Icons.emergency_rounded),
          label: const Text('Heat Stroke Emergency Guide'),
        ),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const FirstAidScreen(),
              ),
            );
          },
          icon: const Icon(Icons.medical_services_rounded),
          label: const Text('Step-by-Step First Aid Guide'),
        ),
        const SizedBox(height: 10),
        FilledButton.tonalIcon(
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const SafetyChecklistScreen(),
              ),
            );
          },
          icon: const Icon(Icons.checklist_rounded),
          label: const Text('Interactive Safety Checklist'),
        ),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const VulnerableGroupsScreen(),
              ),
            );
          },
          icon: const Icon(Icons.family_restroom_rounded),
          label: const Text('Children & Elderly Safety Guide'),
        ),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const WorkplaceSafetyScreen(),
              ),
            );
          },
          icon: const Icon(Icons.engineering_rounded),
          label: const Text('Outdoor Worker Safety'),
        ),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const HomeCoolingScreen(),
              ),
            );
          },
          icon: const Icon(Icons.home_rounded),
          label: const Text('Natural Home Cooling Guide'),
        ),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const EmergencyPreparednessScreen(),
              ),
            );
          },
          icon: const Icon(Icons.backpack_rounded),
          label: const Text('Emergency Preparedness Kit'),
        ),
      ],
    );
  }
}

class _TipSection extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;
  final List<String> tips;
  final bool isBookmarked;
  final VoidCallback onToggleBookmark;

  const _TipSection({
    required this.icon,
    required this.title,
    required this.color,
    required this.tips,
    required this.isBookmarked,
    required this.onToggleBookmark,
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
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: isBookmarked ? 'Remove Bookmark' : 'Save Bookmark',
                  icon: Icon(
                    isBookmarked
                        ? Icons.bookmark_rounded
                        : Icons.bookmark_border_rounded,
                    color: isBookmarked ? color : null,
                  ),
                  onPressed: onToggleBookmark,
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...tips.map(
              (tip) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.check_circle_outline_rounded,
                        size: 18, color: color),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        tip,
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

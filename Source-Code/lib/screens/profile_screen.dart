import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../providers/cooliva_provider.dart';

class ProfileScreen extends StatefulWidget {
  final CoolivaProvider provider;

  const ProfileScreen({super.key, required this.provider});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int _completedChecklist = 0;
  static const int _totalChecklist = 8;
  int? _quizScore;
  int _quizTotal = 6;
  List<String> _savedTips = [];

  static const Map<String, String> _tipLabels = {
    'hydration': 'Hydration & Nutrition',
    'clothing': 'Clothing & Sun Protection',
    'indoor': 'Indoor & Home Cooling',
    'outdoor': 'Outdoor & Activity Planning',
  };

  @override
  void initState() {
    super.initState();
    _loadProfileData();
  }

  Future<void> _loadProfileData() async {
    final prefs = await SharedPreferences.getInstance();
    final checklist = prefs.getStringList('cooliva_safety_checklist') ?? [];
    final bookmarks = prefs.getStringList('cooliva_bookmarked_tips') ?? [];
    final score = prefs.getInt('cooliva_quiz_score');
    final total = prefs.getInt('cooliva_quiz_total') ?? 6;

    if (mounted) {
      setState(() {
        _completedChecklist = checklist.length;
        _savedTips = bookmarks;
        _quizScore = score;
        _quizTotal = total;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return RefreshIndicator(
      onRefresh: _loadProfileData,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Profile Header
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
            child: const Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.person_rounded,
                    size: 34,
                    color: Color(0xFF0077B6),
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'COOLIVA Member',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Stay Cool • Stay Safe',
                        style: TextStyle(color: Colors.white70, fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          // Checklist & Quiz Score Summary
          Row(
            children: [
              Expanded(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.checklist_rounded,
                            color: theme.colorScheme.primary),
                        const SizedBox(height: 8),
                        Text(
                          '$_completedChecklist / $_totalChecklist',
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Checklist Done',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.emoji_events_rounded,
                            color: theme.colorScheme.primary),
                        const SizedBox(height: 8),
                        Text(
                          _quizScore == null
                              ? '—'
                              : '$_quizScore / $_quizTotal',
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Latest Quiz Score',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          // Saved Safety Tips
          Text(
            'Saved Safety Tips',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: _savedTips.isEmpty
                ? const ListTile(
                    leading: Icon(Icons.bookmark_border_rounded),
                    title: Text('No saved safety tips yet'),
                    subtitle: Text(
                      'Bookmark tips in the Safety tab to see them here.',
                    ),
                  )
                : Column(
                    children: _savedTips
                        .map(
                          (id) => ListTile(
                            leading: Icon(
                              Icons.bookmark_rounded,
                              color: theme.colorScheme.primary,
                            ),
                            title: Text(_tipLabels[id] ?? id),
                          ),
                        )
                        .toList(),
                  ),
          ),

          const SizedBox(height: 18),

          // App Preferences
          Text(
            'Preferences',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Dark Mode'),
                  secondary: const Icon(Icons.dark_mode_rounded),
                  value: widget.provider.isDarkMode,
                  onChanged: (val) => widget.provider.setDarkMode(val),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('Use Fahrenheit (°F)'),
                  secondary: const Icon(Icons.thermostat_auto_rounded),
                  value: widget.provider.useFahrenheit,
                  onChanged: (val) => widget.provider.setUseFahrenheit(val),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

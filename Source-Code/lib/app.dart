import 'package:flutter/material.dart';
import 'providers/cooliva_provider.dart';
import 'screens/awareness_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/quiz_screen.dart';
import 'screens/safety_tips_screen.dart';
import 'screens/schedule_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/zones_screen.dart';
import 'theme/app_theme.dart';

class CoolivaApp extends StatefulWidget {
  final CoolivaProvider? provider;

  const CoolivaApp({super.key, this.provider});

  @override
  State<CoolivaApp> createState() => _CoolivaAppState();
}

class _CoolivaAppState extends State<CoolivaApp> {
  late final CoolivaProvider _provider;
  int _selectedIndex = 0;
  bool _showSplash = true;

  @override
  void initState() {
    super.initState();
    _provider = widget.provider ?? CoolivaProvider();
    if (!_provider.isLoaded) {
      _provider.initialize();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _provider,
      builder: (context, _) {
        return MaterialApp(
          title: 'COOLIVA',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: _provider.isDarkMode ? ThemeMode.dark : ThemeMode.light,
          home: AnimatedSwitcher(
            duration: const Duration(milliseconds: 450),
            child: _showSplash
                ? SplashScreen(
                    onFinished: () {
                      if (mounted) {
                        setState(() => _showSplash = false);
                      }
                    },
                  )
                : _AdaptiveShell(
                    provider: _provider,
                    selectedIndex: _selectedIndex,
                    onDestinationSelected: (index) {
                      setState(() => _selectedIndex = index);
                    },
                  ),
          ),
        );
      },
    );
  }
}

class _AdaptiveShell extends StatelessWidget {
  final CoolivaProvider provider;
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;

  const _AdaptiveShell({
    required this.provider,
    required this.selectedIndex,
    required this.onDestinationSelected,
  });

  static const _destinations = [
    NavigationDestination(
      icon: Icon(Icons.home_outlined),
      selectedIcon: Icon(Icons.home_rounded),
      label: 'Home',
    ),
    NavigationDestination(
      icon: Icon(Icons.campaign_outlined),
      selectedIcon: Icon(Icons.campaign_rounded),
      label: 'Awareness',
    ),
    NavigationDestination(
      icon: Icon(Icons.health_and_safety_outlined),
      selectedIcon: Icon(Icons.health_and_safety_rounded),
      label: 'Safety',
    ),
    NavigationDestination(
      icon: Icon(Icons.quiz_outlined),
      selectedIcon: Icon(Icons.quiz_rounded),
      label: 'Quiz',
    ),
    NavigationDestination(
      icon: Icon(Icons.person_outline_rounded),
      selectedIcon: Icon(Icons.person_rounded),
      label: 'Profile',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final screens = [
      const HomeScreen(),
      const AwarenessScreen(),
      const SafetyTipsScreen(),
      const QuizScreen(),
      ProfileScreen(provider: provider),
    ];

    final titles = [
      'COOLIVA',
      'Awareness',
      'Safety',
      'Quiz',
      'Profile',
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= 720;

        return Scaffold(
          appBar: AppBar(
            title: Text(
              titles[selectedIndex],
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          body: Row(
            children: [
              if (isDesktop)
                NavigationRail(
                  selectedIndex: selectedIndex,
                  onDestinationSelected: onDestinationSelected,
                  labelType: NavigationRailLabelType.all,
                  destinations: _destinations
                      .map((d) => NavigationRailDestination(
                            icon: d.icon,
                            selectedIcon: d.selectedIcon,
                            label: Text(d.label),
                          ))
                      .toList(),
                ),
              if (isDesktop) const VerticalDivider(width: 1),
              Expanded(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1080),
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 220),
                      child: KeyedSubtree(
                        key: ValueKey<int>(selectedIndex),
                        child: screens[selectedIndex],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          bottomNavigationBar: isDesktop
              ? null
              : NavigationBar(
                  selectedIndex: selectedIndex,
                  onDestinationSelected: onDestinationSelected,
                  destinations: _destinations,
                ),
        );
      },
    );
  }
}

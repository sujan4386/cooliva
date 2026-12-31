import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../providers/cooliva_provider.dart';

class SettingsScreen extends StatelessWidget {
  final CoolivaProvider provider;

  const SettingsScreen({super.key, required this.provider});

  String get _platformLabel {
    if (kIsWeb) return 'Web';
    return switch (defaultTargetPlatform) {
      TargetPlatform.android => 'Android',
      TargetPlatform.iOS => 'iOS',
      TargetPlatform.windows => 'Windows',
      TargetPlatform.macOS => 'macOS',
      TargetPlatform.linux => 'Linux',
      TargetPlatform.fuchsia => 'Fuchsia',
    };
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Card(
          child: Column(
            children: [
              SwitchListTile(
                title: const Text('Dark Mode'),
                subtitle: const Text('Use dark Material 3 theme'),
                secondary: const Icon(Icons.dark_mode_rounded),
                value: provider.isDarkMode,
                onChanged: (val) => provider.setDarkMode(val),
              ),
              const Divider(height: 1),
              SwitchListTile(
                title: const Text('Use Fahrenheit (°F)'),
                subtitle: const Text('Display temperatures in °F instead of °C'),
                secondary: const Icon(Icons.thermostat_auto_rounded),
                value: provider.useFahrenheit,
                onChanged: (val) => provider.setUseFahrenheit(val),
              ),
              const Divider(height: 1),
              SwitchListTile(
                title: const Text('Global Eco Mode'),
                subtitle: const Text('Optimize active zones for lower energy draw'),
                secondary: const Icon(Icons.eco_rounded),
                value: provider.globalEcoMode,
                onChanged: (val) => provider.setGlobalEcoMode(val),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: ListTile(
            leading: const Icon(Icons.devices_rounded),
            title: const Text('COOLIVA Cross-Platform'),
            subtitle: Text(
              'Running on $_platformLabel • Single Dart/Flutter codebase (Android, iOS, Windows, macOS)',
            ),
          ),
        ),
      ],
    );
  }
}

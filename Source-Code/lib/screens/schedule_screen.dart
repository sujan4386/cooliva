import 'package:flutter/material.dart';
import '../providers/cooliva_provider.dart';

class ScheduleScreen extends StatelessWidget {
  final CoolivaProvider provider;

  const ScheduleScreen({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    final schedules = provider.schedules;
    return ListView.separated(
      padding: const EdgeInsets.all(20),
      itemCount: schedules.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final item = schedules[index];
        return Card(
          child: SwitchListTile(
            value: item.enabled,
            onChanged: (_) => provider.toggleSchedule(item.id),
            secondary: const Icon(Icons.schedule_rounded),
            title: Text(
              item.title,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              '${item.timeRange} • Target ${provider.formatTemp(item.targetTempC)} (${item.mode.name.toUpperCase()})',
            ),
          ),
        );
      },
    );
  }
}

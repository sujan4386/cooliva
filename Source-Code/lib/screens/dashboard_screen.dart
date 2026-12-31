import 'package:flutter/material.dart';
import '../models/cooling_zone.dart';
import '../providers/cooliva_provider.dart';

class DashboardScreen extends StatelessWidget {
  final CoolivaProvider provider;

  const DashboardScreen({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final zones = provider.zones;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        // Top summary banner
        Card(
          color: theme.colorScheme.primaryContainer,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.ac_unit_rounded,
                      color: theme.colorScheme.onPrimaryContainer,
                      size: 28,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      'COOLIVA Climate Overview',
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: theme.colorScheme.onPrimaryContainer,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 16,
                  runSpacing: 12,
                  children: [
                    _StatChip(
                      label: 'Avg Temp',
                      value: provider.formatTemp(provider.averageTempC),
                      icon: Icons.thermostat_rounded,
                    ),
                    _StatChip(
                      label: 'Active Zones',
                      value: '${provider.activeZoneCount} / ${zones.length}',
                      icon: Icons.sensors_rounded,
                    ),
                    _StatChip(
                      label: 'Power Draw',
                      value: '${provider.totalPowerWatts.toInt()} W',
                      icon: Icons.bolt_rounded,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Cooling Zones',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            FilterChip(
              label: const Text('Global Eco'),
              selected: provider.globalEcoMode,
              avatar: const Icon(Icons.eco_rounded, size: 18),
              onSelected: (val) => provider.setGlobalEcoMode(val),
            ),
          ],
        ),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, constraints) {
            final crossAxisCount = constraints.maxWidth > 900
                ? 3
                : constraints.maxWidth > 560
                    ? 2
                    : 1;
            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: zones.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                mainAxisExtent: 200,
              ),
              itemBuilder: (context, index) {
                final zone = zones[index];
                return _ZoneCard(zone: zone, provider: provider);
              },
            );
          },
        ),
      ],
    );
  }
}

class _StatChip extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _StatChip({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface.withValues(alpha: 0.75),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 20, color: theme.colorScheme.primary),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: theme.textTheme.labelSmall),
              Text(
                value,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ZoneCard extends StatelessWidget {
  final CoolingZone zone;
  final CoolivaProvider provider;

  const _ZoneCard({required this.zone, required this.provider});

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
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        zone.name,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        '${zone.roomType} • ${zone.humidity}% RH',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Switch(
                  value: zone.isOn,
                  onChanged: (_) => provider.toggleZonePower(zone.id),
                ),
              ],
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Target', style: theme.textTheme.labelSmall),
                    Text(
                      provider.formatTemp(zone.targetTempC),
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: zone.isOn
                            ? theme.colorScheme.primary
                            : theme.colorScheme.outline,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    IconButton.filledTonal(
                      icon: const Icon(Icons.remove_rounded),
                      onPressed: zone.isOn
                          ? () => provider.adjustTargetTemp(zone.id, -0.5)
                          : null,
                    ),
                    const SizedBox(width: 6),
                    IconButton.filledTonal(
                      icon: const Icon(Icons.add_rounded),
                      onPressed: zone.isOn
                          ? () => provider.adjustTargetTemp(zone.id, 0.5)
                          : null,
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              zone.isOn
                  ? 'Mode: ${zone.mode.name.toUpperCase()} • ${zone.powerWatts.toInt()} W'
                  : 'Standby',
              style: theme.textTheme.labelMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

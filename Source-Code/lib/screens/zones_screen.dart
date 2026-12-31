import 'package:flutter/material.dart';
import '../models/cooling_zone.dart';
import '../providers/cooliva_provider.dart';

class ZonesScreen extends StatelessWidget {
  final CoolivaProvider provider;

  const ZonesScreen({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    final zones = provider.zones;

    return Scaffold(
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: zones.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final zone = zones[index];
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${zone.name} (${zone.roomType})',
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                      ),
                      Switch(
                        value: zone.isOn,
                        onChanged: (_) => provider.toggleZonePower(zone.id),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete_outline_rounded),
                        tooltip: 'Remove Zone',
                        onPressed: () => provider.removeZone(zone.id),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: CoolingMode.values.map((mode) {
                      return ChoiceChip(
                        label: Text(mode.name.toUpperCase()),
                        selected: zone.mode == mode,
                        onSelected: zone.isOn
                            ? (_) => provider.setZoneMode(zone.id, mode)
                            : null,
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Text('Fan Speed: '),
                      const SizedBox(width: 8),
                      DropdownButton<FanSpeed>(
                        value: zone.fanSpeed,
                        onChanged: zone.isOn
                            ? (val) {
                                if (val != null) {
                                  provider.setZoneFanSpeed(zone.id, val);
                                }
                              }
                            : null,
                        items: FanSpeed.values
                            .map((f) => DropdownMenuItem(
                                  value: f,
                                  child: Text(f.name.toUpperCase()),
                                ))
                            .toList(),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddZoneDialog(context),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add Zone'),
      ),
    );
  }

  Future<void> _showAddZoneDialog(BuildContext context) async {
    final nameController = TextEditingController();
    final roomController = TextEditingController(text: 'Bedroom');

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Cooling Zone'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Zone Name'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: roomController,
              decoration: const InputDecoration(labelText: 'Room Type'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final name = nameController.text.trim();
              final room = roomController.text.trim();
              if (name.isNotEmpty) {
                provider.addZone(name, room.isEmpty ? 'General' : room);
                Navigator.pop(ctx);
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/foundation.dart';
import '../models/cooling_zone.dart';
import '../services/storage_service.dart';

class CoolivaProvider extends ChangeNotifier {
  final StorageService _storage;

  List<CoolingZone> _zones = [];
  List<CoolingSchedule> _schedules = [
    const CoolingSchedule(
      id: 'sch-1',
      title: 'Morning Breeze',
      timeRange: '06:30 – 09:00',
      targetTempC: 23.0,
      mode: CoolingMode.eco,
      enabled: true,
    ),
    const CoolingSchedule(
      id: 'sch-2',
      title: 'Workday Focus',
      timeRange: '09:00 – 17:30',
      targetTempC: 22.0,
      mode: CoolingMode.cool,
      enabled: true,
    ),
    const CoolingSchedule(
      id: 'sch-3',
      title: 'Night Sleep',
      timeRange: '22:30 – 06:30',
      targetTempC: 20.5,
      mode: CoolingMode.eco,
      enabled: false,
    ),
  ];

  bool _isDarkMode = false;
  bool _useFahrenheit = false;
  bool _globalEcoMode = false;
  bool _isLoaded = false;

  CoolivaProvider({StorageService? storage})
      : _storage = storage ?? StorageService();

  List<CoolingZone> get zones => List.unmodifiable(_zones);
  List<CoolingSchedule> get schedules => List.unmodifiable(_schedules);
  bool get isDarkMode => _isDarkMode;
  bool get useFahrenheit => _useFahrenheit;
  bool get globalEcoMode => _globalEcoMode;
  bool get isLoaded => _isLoaded;

  int get activeZoneCount => _zones.where((z) => z.isOn).length;

  double get totalPowerWatts =>
      _zones.where((z) => z.isOn).fold(0.0, (sum, z) => sum + z.powerWatts);

  double get averageTempC {
    if (_zones.isEmpty) return 22.0;
    final total = _zones.fold(0.0, (sum, z) => sum + z.currentTempC);
    return total / _zones.length;
  }

  String formatTemp(double tempC) {
    if (_useFahrenheit) {
      final f = (tempC * 9 / 5) + 32;
      return '${f.toStringAsFixed(1)}°F';
    }
    return '${tempC.toStringAsFixed(1)}°C';
  }

  Future<void> initialize() async {
    _zones = await _storage.loadZones();
    _isDarkMode = await _storage.loadDarkMode();
    _useFahrenheit = await _storage.loadUseFahrenheit();
    _globalEcoMode = await _storage.loadGlobalEco();
    _isLoaded = true;
    notifyListeners();
  }

  Future<void> toggleZonePower(String id) async {
    _zones = _zones.map((z) {
      if (z.id != id) return z;
      final nextOn = !z.isOn;
      return z.copyWith(
        isOn: nextOn,
        powerWatts: nextOn ? (z.mode == CoolingMode.eco ? 450 : 780) : 0,
      );
    }).toList();
    notifyListeners();
    await _storage.saveZones(_zones);
  }

  Future<void> adjustTargetTemp(String id, double deltaC) async {
    _zones = _zones.map((z) {
      if (z.id != id) return z;
      final next = (z.targetTempC + deltaC).clamp(16.0, 30.0);
      return z.copyWith(targetTempC: next);
    }).toList();
    notifyListeners();
    await _storage.saveZones(_zones);
  }

  Future<void> setZoneMode(String id, CoolingMode mode) async {
    _zones = _zones.map((z) {
      if (z.id != id) return z;
      final watts = !z.isOn
          ? 0.0
          : switch (mode) {
              CoolingMode.cool => 820.0,
              CoolingMode.eco => 450.0,
              CoolingMode.fan => 140.0,
              CoolingMode.auto => 600.0,
            };
      return z.copyWith(mode: mode, powerWatts: watts);
    }).toList();
    notifyListeners();
    await _storage.saveZones(_zones);
  }

  Future<void> setZoneFanSpeed(String id, FanSpeed speed) async {
    _zones = _zones.map((z) {
      if (z.id != id) return z;
      return z.copyWith(fanSpeed: speed);
    }).toList();
    notifyListeners();
    await _storage.saveZones(_zones);
  }

  Future<void> addZone(String name, String roomType) async {
    final newZone = CoolingZone(
      id: 'zone-${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      roomType: roomType,
      isOn: true,
      currentTempC: 24.0,
      targetTempC: 22.0,
      humidity: 47,
      mode: CoolingMode.cool,
      fanSpeed: FanSpeed.auto,
      powerWatts: 750,
    );
    _zones = [..._zones, newZone];
    notifyListeners();
    await _storage.saveZones(_zones);
  }

  Future<void> removeZone(String id) async {
    _zones = _zones.where((z) => z.id != id).toList();
    notifyListeners();
    await _storage.saveZones(_zones);
  }

  void toggleSchedule(String id) {
    _schedules = _schedules.map((s) {
      if (s.id != id) return s;
      return s.copyWith(enabled: !s.enabled);
    }).toList();
    notifyListeners();
  }

  Future<void> setDarkMode(bool value) async {
    _isDarkMode = value;
    notifyListeners();
    await _storage.saveDarkMode(value);
  }

  Future<void> setUseFahrenheit(bool value) async {
    _useFahrenheit = value;
    notifyListeners();
    await _storage.saveUseFahrenheit(value);
  }

  Future<void> setGlobalEcoMode(bool value) async {
    _globalEcoMode = value;
    if (value) {
      _zones = _zones
          .map((z) => z.isOn
              ? z.copyWith(mode: CoolingMode.eco, powerWatts: 450)
              : z)
          .toList();
      await _storage.saveZones(_zones);
    }
    notifyListeners();
    await _storage.saveGlobalEco(value);
  }
}

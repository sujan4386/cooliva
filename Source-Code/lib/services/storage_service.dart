import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/cooling_zone.dart';

class StorageService {
  static const String _zonesKey = 'cooliva_zones';
  static const String _darkModeKey = 'cooliva_dark_mode';
  static const String _useFahrenheitKey = 'cooliva_use_fahrenheit';
  static const String _globalEcoKey = 'cooliva_global_eco';

  Future<List<CoolingZone>> loadZones() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_zonesKey);
    if (raw == null || raw.isEmpty) {
      return _defaultZones();
    }
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((item) => CoolingZone.fromMap(item as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveZones(List<CoolingZone> zones) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(zones.map((z) => z.toMap()).toList());
    await prefs.setString(_zonesKey, encoded);
  }

  Future<bool> loadDarkMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_darkModeKey) ?? false;
  }

  Future<void> saveDarkMode(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_darkModeKey, value);
  }

  Future<bool> loadUseFahrenheit() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_useFahrenheitKey) ?? false;
  }

  Future<void> saveUseFahrenheit(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_useFahrenheitKey, value);
  }

  Future<bool> loadGlobalEco() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_globalEcoKey) ?? false;
  }

  Future<void> saveGlobalEco(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_globalEcoKey, value);
  }

  List<CoolingZone> _defaultZones() {
    return const [
      CoolingZone(
        id: 'zone-1',
        name: 'Living Room',
        roomType: 'Main Lounge',
        isOn: true,
        currentTempC: 23.5,
        targetTempC: 22.0,
        humidity: 48,
        mode: CoolingMode.cool,
        fanSpeed: FanSpeed.auto,
        powerWatts: 820,
      ),
      CoolingZone(
        id: 'zone-2',
        name: 'Master Bedroom',
        roomType: 'Bedroom',
        isOn: true,
        currentTempC: 21.0,
        targetTempC: 20.5,
        humidity: 45,
        mode: CoolingMode.eco,
        fanSpeed: FanSpeed.low,
        powerWatts: 460,
      ),
      CoolingZone(
        id: 'zone-3',
        name: 'Home Office',
        roomType: 'Workspace',
        isOn: false,
        currentTempC: 25.0,
        targetTempC: 23.0,
        humidity: 52,
        mode: CoolingMode.fan,
        fanSpeed: FanSpeed.medium,
        powerWatts: 0,
      ),
      CoolingZone(
        id: 'zone-4',
        name: 'Server Closet',
        roomType: 'Utility',
        isOn: true,
        currentTempC: 19.5,
        targetTempC: 19.0,
        humidity: 40,
        mode: CoolingMode.cool,
        fanSpeed: FanSpeed.high,
        powerWatts: 610,
      ),
    ];
  }
}

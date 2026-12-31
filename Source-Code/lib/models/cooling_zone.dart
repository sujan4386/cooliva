import 'dart:convert';

enum CoolingMode { cool, eco, fan, auto }

enum FanSpeed { low, medium, high, auto }

class CoolingZone {
  final String id;
  final String name;
  final String roomType;
  final bool isOn;
  final double currentTempC;
  final double targetTempC;
  final int humidity;
  final CoolingMode mode;
  final FanSpeed fanSpeed;
  final double powerWatts;

  const CoolingZone({
    required this.id,
    required this.name,
    required this.roomType,
    required this.isOn,
    required this.currentTempC,
    required this.targetTempC,
    required this.humidity,
    required this.mode,
    required this.fanSpeed,
    required this.powerWatts,
  });

  CoolingZone copyWith({
    String? id,
    String? name,
    String? roomType,
    bool? isOn,
    double? currentTempC,
    double? targetTempC,
    int? humidity,
    CoolingMode? mode,
    FanSpeed? fanSpeed,
    double? powerWatts,
  }) {
    return CoolingZone(
      id: id ?? this.id,
      name: name ?? this.name,
      roomType: roomType ?? this.roomType,
      isOn: isOn ?? this.isOn,
      currentTempC: currentTempC ?? this.currentTempC,
      targetTempC: targetTempC ?? this.targetTempC,
      humidity: humidity ?? this.humidity,
      mode: mode ?? this.mode,
      fanSpeed: fanSpeed ?? this.fanSpeed,
      powerWatts: powerWatts ?? this.powerWatts,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'roomType': roomType,
      'isOn': isOn,
      'currentTempC': currentTempC,
      'targetTempC': targetTempC,
      'humidity': humidity,
      'mode': mode.name,
      'fanSpeed': fanSpeed.name,
      'powerWatts': powerWatts,
    };
  }

  factory CoolingZone.fromMap(Map<String, dynamic> map) {
    return CoolingZone(
      id: map['id'] as String,
      name: map['name'] as String,
      roomType: map['roomType'] as String,
      isOn: map['isOn'] as bool,
      currentTempC: (map['currentTempC'] as num).toDouble(),
      targetTempC: (map['targetTempC'] as num).toDouble(),
      humidity: (map['humidity'] as num).toInt(),
      mode: CoolingMode.values.firstWhere(
        (m) => m.name == map['mode'],
        orElse: () => CoolingMode.cool,
      ),
      fanSpeed: FanSpeed.values.firstWhere(
        (f) => f.name == map['fanSpeed'],
        orElse: () => FanSpeed.auto,
      ),
      powerWatts: (map['powerWatts'] as num).toDouble(),
    );
  }

  String toJson() => jsonEncode(toMap());

  factory CoolingZone.fromJson(String source) =>
      CoolingZone.fromMap(jsonDecode(source) as Map<String, dynamic>);
}

class CoolingSchedule {
  final String id;
  final String title;
  final String timeRange;
  final double targetTempC;
  final CoolingMode mode;
  final bool enabled;

  const CoolingSchedule({
    required this.id,
    required this.title,
    required this.timeRange,
    required this.targetTempC,
    required this.mode,
    required this.enabled,
  });

  CoolingSchedule copyWith({
    String? id,
    String? title,
    String? timeRange,
    double? targetTempC,
    CoolingMode? mode,
    bool? enabled,
  }) {
    return CoolingSchedule(
      id: id ?? this.id,
      title: title ?? this.title,
      timeRange: timeRange ?? this.timeRange,
      targetTempC: targetTempC ?? this.targetTempC,
      mode: mode ?? this.mode,
      enabled: enabled ?? this.enabled,
    );
  }
}

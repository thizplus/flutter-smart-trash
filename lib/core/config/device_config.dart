class DeviceConfig {
  static final DeviceConfig _instance = DeviceConfig._internal();
  static DeviceConfig get instance => _instance;

  DeviceConfig._internal();

  String _deviceId = 'FLUTTER_APP_001';

  String get deviceId => _deviceId;
  set deviceId(String value) => _deviceId = value;

  double latitude = 13.756331;
  double longitude = 100.501762;

  int imageQuality = 85;
  int maxWidth = 1280;
  int maxHeight = 960;
}

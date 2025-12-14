class AppConstants {
  AppConstants._();

  static const String appName = 'Smart Trash';
  static const String appVersion = '1.0.0';

  static const Map<int, String> binLabels = {
    1: 'กระดาษแข็ง',
    2: 'แก้ว',
    3: 'โลหะ',
    4: 'กระดาษ',
    5: 'พลาสติก',
    6: 'ขยะทั่วไป',
  };

  static const Map<String, int> categoryToBin = {
    'cardboard': 1,
    'glass': 2,
    'metal': 3,
    'paper': 4,
    'plastic': 5,
    'trash': 6,
  };

  static const double confidenceThreshold = 0.7;
  static const double lowConfidenceThreshold = 0.5;
}

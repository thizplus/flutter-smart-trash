import 'api_config.dart';
import 'device_config.dart';

enum Environment { dev, staging, prod }

class AppConfig {
  static Environment _environment = Environment.dev;

  static void setEnvironment(Environment env) {
    _environment = env;
  }

  static Environment get environment => _environment;

  static bool get isDev => _environment == Environment.dev;
  static bool get isProd => _environment == Environment.prod;

  static ApiConfig get api => ApiConfig.fromEnvironment(_environment);
  static DeviceConfig get device => DeviceConfig.instance;
}

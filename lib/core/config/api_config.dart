import 'app_config.dart';

class ApiConfig {
  final String baseUrl;
  final int connectTimeout;
  final int receiveTimeout;
  final bool enableLogging;

  const ApiConfig({
    required this.baseUrl,
    this.connectTimeout = 30000,
    this.receiveTimeout = 30000,
    this.enableLogging = false,
  });

  factory ApiConfig.fromEnvironment(Environment env) {
    switch (env) {
      case Environment.dev:
        return const ApiConfig(
          baseUrl: 'http://192.168.1.24:8080',
          connectTimeout: 30000,
          receiveTimeout: 60000,
          enableLogging: true,
        );
      case Environment.staging:
        return const ApiConfig(
          baseUrl: 'https://staging-api.smarttrash.com',
          enableLogging: true,
        );
      case Environment.prod:
        return const ApiConfig(
          baseUrl: 'https://api.smarttrash.com',
          enableLogging: false,
        );
    }
  }
}

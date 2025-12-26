import 'environment.dart';

class _EnvConfig extends BaseEnvConfig {
  static const environment = 'Environment';
  static const apiBaseUrl = 'ApiBaseUrl';
  static const websocketUrl = 'WebsocketUrl';

  @override
  Map<String, dynamic> get devConfig => {
        environment: Environment.dev,
        apiBaseUrl: 'http://localhost:8080/api', // Update with your dev API URL
        websocketUrl: 'ws://localhost:8080/ws', // Update with your dev WebSocket URL
      };

  @override
  Map<String, dynamic> get prodConfig => {
        environment: Environment.prod,
        apiBaseUrl: 'https://api.fittr.com/api', // Update with your prod API URL
        websocketUrl: 'wss://api.fittr.com/ws', // Update with your prod WebSocket URL
      };

  @override
  Map<String, dynamic> get localConfig => {
        environment: Environment.local,
        apiBaseUrl: 'http://localhost:8080/api',
        websocketUrl: 'ws://localhost:8080/ws',
      };
}

class AppEnvironmentConfig extends BaseEnvironmentConfig {
  static final Map<String, dynamic> _config = {};

  @override
  void setEnvironment(Environment env) {
    switch (env) {
      case Environment.local:
        _config.addAll(_EnvConfig().localConfig);
        super.config.addAll(_EnvConfig().localConfig);
        break;
      case Environment.dev:
        _config.addAll(_EnvConfig().devConfig);
        super.config.addAll(_EnvConfig().devConfig);
        break;
      case Environment.prod:
        _config.addAll(_EnvConfig().prodConfig);
        super.config.addAll(_EnvConfig().prodConfig);
        break;
    }
    super.setEnvironment(env);
  }

  static Environment get env => _config[_EnvConfig.environment] as Environment;

  static String get apiBaseUrl => _config[_EnvConfig.apiBaseUrl] as String;

  static String get websocketUrl => _config[_EnvConfig.websocketUrl] as String;
}

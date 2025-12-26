enum Environment {
  local,
  dev,
  prod,
}

extension ParseEnvironmentName on Environment {
  String name() => toString().split('.').last;
}

abstract class BaseEnvConfig {
  static const environment = 'Environment';
  static const apiBaseUrl = 'ApiBaseUrl';
  static const websocketUrl = 'WebsocketUrl';

  Map<String, dynamic> devConfig = {
    environment: Environment.dev,
    apiBaseUrl: '',
    websocketUrl: '',
  };

  Map<String, dynamic> prodConfig = {
    environment: Environment.prod,
    apiBaseUrl: '',
    websocketUrl: '',
  };

  Map<String, dynamic> localConfig = {
    environment: Environment.local,
    apiBaseUrl: '',
    websocketUrl: '',
  };
}

abstract class BaseEnvironmentConfig {
  final Map<String, dynamic> config = {};

  static final Map<String, dynamic> _config = {};

  void setEnvironment(Environment env) {
    switch (env) {
      case Environment.dev:
        _config.addAll(config);
        break;
      case Environment.prod:
        _config.addAll(config);
        break;
      case Environment.local:
        _config.addAll(config);
        break;
    }
  }

  static Environment get env =>
      _config[BaseEnvConfig.environment] as Environment;

  static String get apiBaseUrl => _config[BaseEnvConfig.apiBaseUrl] as String;

  static String get websocketUrl =>
      _config[BaseEnvConfig.websocketUrl] as String;
}

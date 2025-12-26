import 'application.dart';
import 'core/config/app_environment.dart';
import 'core/config/environment.dart';

void main() {
  AppEnvironmentConfig().setEnvironment(Environment.prod);
  application();
}

enum Environment { dev, staging, prod }

class AppEnv {
  static Environment current = Environment.dev;
  static bool get isDev => current == Environment.dev;
}

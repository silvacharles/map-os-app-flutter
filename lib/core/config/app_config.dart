import 'package:flutter/foundation.dart';

abstract final class AppConfig {
  static const String appName = 'RootSys-OS';
  static const String appVersion = '3.2.1';
  static const String apiPrefix = '/api/v2';
  static const String legacyApiPrefix = '/api/v1';

  static const Duration requestTimeout = Duration(seconds: 20);
  static const int pageSize = 20;

  static const String projectUrl =
      'https://github.com/map-os/map-os-app-flutter';
  static const String appSiteUrl =
      'https://map-os.github.io/map-os-app-flutter';
  static const String playStoreUrl =
      'https://play.google.com/store/apps/details?id=br.com.charlessilva.mapos';
  static const String communityUrl =
      'https://chat.whatsapp.com/GVSg8tPQzXy0grfYpRfQps';
  static const String privacyUrl =
      'https://sistema.rootsys.com.br/rootsysmobile/politica-privacidade/';
  static const String termUrl =
      'https://sistema.rootsys.com.br/rootsysmobile/termo-uso/';

  static String normalizeBaseUrl(String input) {
    var url = input.trim();
    if (url.isEmpty) return url;
    if (!url.startsWith('http://') && !url.startsWith('https://')) {
      url = 'https://$url';
    }
    if (kIsWeb && url.startsWith('http://')) {
      url = url.replaceFirst('http://', 'https://');
    }
    while (url.endsWith('/')) {
      url = url.substring(0, url.length - 1);
    }
    for (final prefix in [apiPrefix, legacyApiPrefix, '/api/docs']) {
      if (url.endsWith(prefix)) {
        url = url.substring(0, url.length - prefix.length);
      }
    }
    return url;
  }
}

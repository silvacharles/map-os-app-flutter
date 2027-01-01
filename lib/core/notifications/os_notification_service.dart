import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../app/app.dart';
import '../../features/os/os_detail_page.dart';
import '../../l10n/app_localizations.dart';
import '../storage/session_store.dart';

class OsNotificationService {
  OsNotificationService(this._session);

  final SessionStore _session;
  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  AppLocalizations? _l10nCache;

  static const String _channelId = 'map_os';

  /// Inicializa o plugin, solicita permissão de notificação (Android 13+),
  /// cria o canal Android `map_os` e registra o callback de toque.
  Future<void> init() async {
    _l10nCache = await _carregarL10n();
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const settings = InitializationSettings(android: android);
    await _plugin.initialize(
      settings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );
    await _solicitacaoPermissaoAndroid();
    await _criarCanalAndroid();
  }

  /// Carrega as strings localizadas do locale do dispositivo, com fallback
  /// para português quando o locale não é suportado pelo app.
  Future<AppLocalizations> _carregarL10n() async {
    final locale = WidgetsBinding.instance.platformDispatcher.locale;
    try {
      return await AppLocalizations.delegate.load(locale);
    } catch (_) {
      return AppLocalizations.delegate.load(const Locale('pt', 'BR'));
    }
  }

  Future<AppLocalizations> _l10n() async {
    if (_l10nCache != null) return _l10nCache!;
    return _l10nCache = await _carregarL10n();
  }

  /// Solicita a permissão `POST_NOTIFICATIONS` em tempo de execução no Android 13+.
  /// Em versões mais antigas do Android a permissão é concedida na instalação,
  /// então esta chamada é uma operação sem efeito.
  Future<void> _solicitacaoPermissaoAndroid() async {
    final android =
        _plugin
            .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin
            >();
    if (android == null) return;
    try {
      await android.requestNotificationsPermission();
    } catch (_) {
      // Falha silenciosa: se o usuário negar, as notificações simplesmente não aparecem.
    }
  }

  Future<void> _criarCanalAndroid() async {
    final l = await _l10n();
    final android = AndroidNotificationChannel(
      _channelId,
      l.notificacaoCanalNome,
      description: l.notificacaoCanalDescricao,
      importance: Importance.defaultImportance,
      playSound: true,
    );
    await _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(android);
  }

  /// Callback quando o usuário toca na notificação. Abre a [OsDetailPage] da OS.
  void _onNotificationTapped(NotificationResponse details) {
    final osId = int.tryParse(details.payload ?? '');
    if (osId == null) return;
    final state = navigatorKey.currentState;
    if (state == null) return;
    state.push(MaterialPageRoute(builder: (_) => OsDetailPage(osId: osId)));
  }

  /// Notifica sobre uma OS recém-criada.
  Future<void> notificarNovaOs(int osId, String nomeCliente) async {
    if (!_session.notificacoesAtivadas) return;
    final l = await _l10n();
    await _exibir(
      id: osId,
      titulo: l.notificacaoNovaOsTitulo,
      corpo: l.notificacaoNovaOsCorpo(osId, nomeCliente),
      payload: osId.toString(),
    );
  }

  /// Notifica sobre mudança de status de uma OS.
  Future<void> notificarStatusAlterado(
    int osId,
    String novoStatus,
    String nomeCliente,
  ) async {
    if (!_session.notificacoesAtivadas) return;
    final l = await _l10n();
    await _exibir(
      id: osId + 100000, // evita colisão de id com a notificação de criação
      titulo: l.notificacaoStatusAlteradoTitulo,
      corpo: l.notificacaoStatusAlteradoCorpo(osId, novoStatus),
      payload: osId.toString(),
    );
  }

  Future<void> _exibir({
    required int id,
    required String titulo,
    required String corpo,
    required String payload,
  }) async {
    try {
      final l = await _l10n();
      final android = AndroidNotificationDetails(
        _channelId,
        l.notificacaoCanalNome,
        channelDescription: l.notificacaoCanalDescricao,
        importance: Importance.defaultImportance,
        priority: Priority.defaultPriority,
        playSound: true,
      );
      final details = NotificationDetails(android: android);
      await _plugin.show(id, titulo, corpo, details, payload: payload);
    } catch (_) {
      // Falha silenciosa: notificação não é crítica para o fluxo da OS.
    }
  }
}

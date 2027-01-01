import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../../data/repositories/os_repository.dart';
import '../storage/session_store.dart';
import 'os_notification_service.dart';

/// Polling periódico que consulta o servidor e dispara notificações locais
/// quando detecta uma OS nova ou uma mudança de status que não partiu deste app.
///
/// Funciona enquanto o app está em execução (foreground ou background mantido
/// pelo SO). Com o app totalmente fechado, apenas notificações push (Firebase)
/// conseguiriam despertar o dispositivo — fora do escopo da opção C.
class OsPollingService {
  OsPollingService(this._repo, this._notificacoes, this._session);

  final OsRepository _repo;
  final OsNotificationService _notificacoes;
  final SessionStore _session;

  static const String _kSnapshotKey = 'os_poll_snapshot';
  static const Duration _intervalo = Duration(minutes: 5);

  Timer? _timer;
  bool _iniciado = false;

  /// Inicia o polling periódico. Somente quando há sessão ativa.
  ///
  /// A primeira consulta apenas popula o snapshot (não notifica), para não
  /// disparar notificações de OSs que já existiam antes do polling ser ligado.
  Future<void> iniciar() async {
    if (_iniciado) return;
    _iniciado = true;
    await _tick();
    _timer = Timer.periodic(_intervalo, (_) => _tick());
  }

  /// Para o polling (ex.: ao deslogar).
  void parar() {
    _timer?.cancel();
    _timer = null;
    _iniciado = false;
  }

  Future<void> _tick() async {
    debugPrint('[OsPolling] _tick iniciado');
    if (!_session.hasSession) {
      debugPrint('[OsPolling] sem sessão ativa, pulando');
      return;
    }
    try {
      final lista = await _repo.list(page: 0);
      debugPrint('[OsPolling] consultou API: ${lista.length} OS(s) retornada(s)');
      final salvo = _carregarSnapshot();
      debugPrint('[OsPolling] snapshot salvo: ${salvo.length} entrada(s)');
      final atual = <String, String>{};
      final primeira = salvo.isEmpty;
      debugPrint('[OsPolling] primeira execução: $primeira');

      int novas = 0;
      int alteradas = 0;
      for (final os in lista) {
        atual[os.id.toString()] = os.status;
        if (primeira) continue;

        final antes = salvo[os.id.toString()];
        if (antes == null) {
          novas++;
          debugPrint('[OsPolling] OS NOVA detectada: id=${os.id}, cliente=${os.nomeCliente}');
          await _notificacoes.notificarNovaOs(os.id, os.nomeCliente);
        } else if (antes != os.status) {
          alteradas++;
          debugPrint('[OsPolling] STATUS ALTERADO: id=${os.id}, antes=$antes, depois=${os.status}');
          await _notificacoes.notificarStatusAlterado(os.id, os.status, os.nomeCliente);
        }
      }

      debugPrint('[OsPolling] resumo: $novas nova(s), $alteradas alterada(s)');
      await _salvarSnapshot(atual);
      debugPrint('[OsPolling] snapshot atualizado e salvo');
    } catch (e, st) {
      debugPrint('[OsPolling] ERRO no tick: $e');
      debugPrint('[OsPolling] stack: $st');
    }
  }

  Map<String, String> _carregarSnapshot() {
    try {
      final raw = _session.readCache(_kSnapshotKey);
      if (raw == null) return <String, String>{};
      final decoded = jsonDecode(raw);
      if (decoded is! Map) return <String, String>{};
      return decoded.map((k, v) => MapEntry(k.toString(), v.toString()));
    } catch (_) {
      return <String, String>{};
    }
  }

  Future<void> _salvarSnapshot(Map<String, String> atual) async {
    try {
      await _session.writeCache(_kSnapshotKey, jsonEncode(atual));
    } catch (_) {}
  }
}

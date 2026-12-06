import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../l10n/app_localizations.dart';
import '../config/app_config.dart';

/// Onde o MAP-OS do usuário roda. Define o protocolo usado.
enum ServerMode {
  /// Na internet (hospedagem/VPS) — sempre HTTPS.
  hosted,

  /// Na rede da empresa (IP local, XAMPP, etc.) — HTTP.
  local,
}

/// Resultado do teste de conexão com o servidor.
class ProbeResult {
  const ProbeResult._({
    required this.ok,
    required this.url,
    required this.title,
    required this.message,
    this.elapsed,
    this.tips = const [],
  });

  final bool ok;
  final String url;
  final String title;
  final String message;
  final Duration? elapsed;
  final List<String> tips;

  factory ProbeResult.success(String url, Duration elapsed, AppLocalizations l10n) => ProbeResult._(
        ok: true,
        url: url,
        title: l10n.probeConexaoOkTitulo,
        message: l10n.probeConexaoOkMsg(elapsed.inMilliseconds),
        elapsed: elapsed,
      );

  factory ProbeResult.fail(String url, String title, String message, [List<String> tips = const []]) =>
      ProbeResult._(ok: false, url: url, title: title, message: message, tips: tips);
}

/// Faz um POST em `/api/v2/auth/login` sem credenciais: um MAP-OS com a API v2
/// recusa com um erro RFC 9457 (`urn:mapos:erro:...`), o que confirma servidor e API.
abstract final class ServerProbe {
  static const Duration timeout = Duration(seconds: 12);

  /// Monta a URL base a partir do que o usuário digitou + o tipo de servidor.
  /// Qualquer protocolo digitado é descartado: quem manda é o [mode].
  static String buildUrl(String input, ServerMode mode) {
    var s = input.trim().replaceFirst(RegExp(r'^[a-zA-Z][a-zA-Z0-9+.-]*://'), '');
    s = _trimSlashes(s);
    if (s.endsWith(AppConfig.apiPrefix)) {
      s = _trimSlashes(s.substring(0, s.length - AppConfig.apiPrefix.length));
    }
    if (s.isEmpty) return '';
    return '${mode == ServerMode.local ? 'http' : 'https'}://$s';
  }

  /// Valida o formato antes de testar. Retorna a mensagem de erro ou null.
  static String? validate(String input, ServerMode mode, AppLocalizations l10n) {
    final url = buildUrl(input, mode);
    if (url.isEmpty) return l10n.probeInformeEndereco;
    final uri = Uri.tryParse(url);
    if (uri == null || uri.host.isEmpty || url.contains(' ')) {
      return l10n.probeEnderecoInvalido(mode == ServerMode.local ? '192.168.0.10/mapos' : 'minhaempresa.com.br/mapos');
    }
    return null;
  }

  /// Aviso para quem digita "localhost" no celular.
  static String? localhostWarning(String input, ServerMode mode, AppLocalizations l10n) {
    final host = Uri.tryParse(buildUrl(input, mode))?.host ?? '';
    if (host == 'localhost' || host.startsWith('127.')) {
      return l10n.probeLocalhostAviso;
    }
    return null;
  }

  static Future<ProbeResult> test(String baseUrl, {http.Client? client, required AppLocalizations l10n}) async {
    final c = client ?? http.Client();
    final local = baseUrl.startsWith('http://');
    final sw = Stopwatch()..start();
    try {
      final res = await _postLogin(c, '$baseUrl${AppConfig.apiPrefix}/auth/login');
      sw.stop();
      if (res.statusCode == 404 && !_ehApiV2(res) && await _temApiV1(c, baseUrl)) {
        return ProbeResult.fail(
          baseUrl,
          l10n.probeDesatualizadoTitulo,
          l10n.probeDesatualizadoMsg,
          [l10n.probeDesatualizadoDica],
        );
      }
      return _classify(baseUrl, res, sw.elapsed, l10n);
    } on TimeoutException {
      return ProbeResult.fail(
        baseUrl,
        l10n.probeNaoRespondeuTitulo,
        l10n.probeNaoRespondeuMsg(timeout.inSeconds),
        local ? _localTips(l10n) : _hostedTips(l10n),
      );
    } catch (e) {
      return _classifyError(baseUrl, e.toString(), local, l10n);
    } finally {
      if (client == null) c.close();
    }
  }

  static Future<http.Response> _postLogin(http.Client c, String url) => c
      .post(
        Uri.parse(url),
        headers: const {'Content-Type': 'application/json', 'Accept': 'application/json', 'App-Version': AppConfig.appVersion},
        body: jsonEncode(const <String, String>{}),
      )
      .timeout(timeout);

  static Map<String, dynamic>? _json(http.Response res) {
    try {
      final decoded = jsonDecode(utf8.decode(res.bodyBytes));
      return decoded is Map<String, dynamic> ? decoded : null;
    } catch (_) {
      return null;
    }
  }

  static bool _ehApiV2(http.Response res) => (_json(res)?['type'] ?? '').toString().startsWith('urn:mapos:erro');

  static Future<bool> _temApiV1(http.Client c, String baseUrl) async {
    try {
      final res = await _postLogin(c, '$baseUrl${AppConfig.legacyApiPrefix}/login');
      return _json(res)?.containsKey('status') ?? false;
    } catch (_) {
      return false;
    }
  }

  static ProbeResult _classify(String url, http.Response res, Duration elapsed, AppLocalizations l10n) {
    final code = res.statusCode;

    // Redirecionamento (POST não segue automaticamente).
    if (code >= 300 && code < 400) {
      final location = res.headers['location'] ?? '';
      if (url.startsWith('http://') && location.startsWith('https://')) {
        return ProbeResult.fail(
          url,
          l10n.probeUsaHttpsTitulo,
          l10n.probeUsaHttpsMsg,
          [l10n.probeUsaHttpsDica],
        );
      }
      return ProbeResult.fail(
        url,
        l10n.probeRedirecionouTitulo,
        location.isEmpty ? l10n.probeRedirecionouMsgVazio(code) : l10n.probeRedirecionouMsgPara(location),
        [l10n.probeRedirecionouDica],
      );
    }

    final body = _json(res);
    if (body != null && (body['type'] ?? '').toString().startsWith('urn:mapos:erro')) {
      switch (body['codigo']) {
        case 'chave_insegura':
          return ProbeResult.fail(url, l10n.probeSemChaveTitulo, l10n.probeSemChaveMsg, [l10n.probeSemChaveDica]);
        case 'banco_desatualizado':
          return ProbeResult.fail(url, l10n.probeBancoTitulo, l10n.probeBancoMsg, [l10n.probeBancoDica]);
      }
      return ProbeResult.success(url, elapsed, l10n);
    }

    if (code == 404) {
      return ProbeResult.fail(
        url,
        l10n.probeApiNaoEncontradaTitulo,
        l10n.probeApiNaoEncontradaMsg,
        [
          l10n.probeApiNaoEncontradaDica1,
          l10n.probeApiNaoEncontradaDica2,
          l10n.probeApiNaoEncontradaDica3,
        ],
      );
    }

    if (code >= 500) {
      return ProbeResult.fail(
        url,
        l10n.probeErroServidorTitulo(code),
        l10n.probeErroServidorMsg,
        [l10n.probeErroServidorDica],
      );
    }

    return ProbeResult.fail(
      url,
      l10n.probeNaoPareceMaposTitulo,
      l10n.probeNaoPareceMaposMsg(code),
      [
        l10n.probeNaoPareceMaposDica1,
        l10n.probeNaoPareceMaposDica2,
      ],
    );
  }

  static ProbeResult _classifyError(String url, String error, bool local, AppLocalizations l10n) {
    final e = error.toLowerCase();

    if (e.contains('handshake') || e.contains('certificate') || e.contains('wrong_version_number')) {
      return ProbeResult.fail(
        url,
        l10n.probeSslTitulo,
        l10n.probeSslMsg,
        [
          l10n.probeSslDica1,
          l10n.probeSslDica2,
        ],
      );
    }

    if (e.contains('failed host lookup') || e.contains('no address associated')) {
      return ProbeResult.fail(
        url,
        l10n.probeDominioNaoEncontradoTitulo,
        l10n.probeDominioNaoEncontradoMsg,
        [
          l10n.probeDominioDica1,
          l10n.probeDominioDica2,
        ],
      );
    }

    if (e.contains('connection refused')) {
      return ProbeResult.fail(
        url,
        l10n.probeRecusadaTitulo,
        l10n.probeRecusadaMsg,
        local
            ? [
                l10n.probeRecusadaDicaLocal1,
                l10n.probeRecusadaDicaLocal2,
                l10n.probeRecusadaDicaLocal3,
              ]
            : [l10n.probeRecusadaDicaHospedado],
      );
    }

    if (e.contains('xmlhttprequest') || e.contains('failed to fetch')) {
      return ProbeResult.fail(
        url,
        l10n.probeBloqueadoTitulo,
        l10n.probeBloqueadoMsg,
        [l10n.probeBloqueadoDica],
      );
    }

    return ProbeResult.fail(
      url,
      l10n.probeFalhaGenericaTitulo,
      l10n.probeFalhaGenericaMsg,
      local ? _localTips(l10n) : _hostedTips(l10n),
    );
  }

  static List<String> _localTips(AppLocalizations l10n) => [
        l10n.probeDicaLocal1,
        l10n.probeDicaLocal2,
        l10n.probeDicaLocal3,
      ];

  static List<String> _hostedTips(AppLocalizations l10n) => [
        l10n.probeDicaHospedado1,
        l10n.probeDicaHospedado2,
      ];

  static String _trimSlashes(String s) {
    var r = s;
    while (r.endsWith('/')) {
      r = r.substring(0, r.length - 1);
    }
    return r;
  }
}

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/widgets/ui.dart';
import '../../l10n/app_localizations.dart';

/// Tela que lista as bibliotecas de código aberto utilizadas pelo app e as
/// respectivas licenças de uso, aberta a partir da seção "Legal" do about_page.
class LicencasCodigoAbertoPage extends StatelessWidget {
  const LicencasCodigoAbertoPage({super.key});

  /// (nome, versão, licença, URL no pub.dev)
  static const List<(String, String, String, String)> _bibliotecas = [
    (
      'provider',
      '6.1.6',
      'MIT',
      'https://pub.dev/packages/provider',
    ),
    (
      'http',
      '1.7.0',
      'MIT',
      'https://pub.dev/packages/http',
    ),
    (
      'shared_preferences',
      '2.5.6',
      'MIT',
      'https://pub.dev/packages/shared_preferences',
    ),
    (
      'intl',
      '0.20.3',
      'BSD-3-Clause',
      'https://pub.dev/packages/intl',
    ),
    (
      'shimmer',
      '4.0.0',
      'MIT',
      'https://pub.dev/packages/shimmer',
    ),
    (
      'table_calendar',
      '3.3.0',
      'MIT',
      'https://pub.dev/packages/table_calendar',
    ),
    (
      'photo_view',
      '0.15.0',
      'MIT',
      'https://pub.dev/packages/photo_view',
    ),
    (
      'url_launcher',
      '6.3.3',
      'MIT',
      'https://pub.dev/packages/url_launcher',
    ),
    (
      'webview_flutter',
      '4.14.1',
      'BSD-3-Clause',
      'https://pub.dev/packages/webview_flutter',
    ),
    (
      'image_picker',
      '1.2.4',
      'BSD-3-Clause',
      'https://pub.dev/packages/image_picker',
    ),
    (
      'share_plus',
      '13.3.1',
      'MIT',
      'https://pub.dev/packages/share_plus',
    ),
    (
      'cupertino_icons',
      '2.0.0',
      'BSD-3-Clause',
      'https://pub.dev/packages/cupertino_icons',
    ),
    (
      'flutter_secure_storage',
      '11.2.0',
      'MIT',
      'https://pub.dev/packages/flutter_secure_storage',
    ),
    (
      'mobile_scanner',
      '7.5.1',
      'Apache-2.0',
      'https://pub.dev/packages/mobile_scanner',
    ),
    (
      'file_picker',
      '13.6.3',
      'MIT',
      'https://pub.dev/packages/file_picker',
    ),
    (
      'qr_flutter',
      '4.1.0',
      'MIT',
      'https://pub.dev/packages/qr_flutter',
    ),
  ];

  Future<void> _abrirUrl(BuildContext context, String url) async {
    final ok = await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.externalApplication,
    );
    if (!ok && context.mounted) {
      Toast.error(context, AppLocalizations.of(context).aboutErroAbrirLink);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.legalLicencaCodigoAberto)),
      body: ListView(
        padding: Gaps.pageOf(context),
        children: [
          ContentWidth(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(Gaps.lg),
                  decoration: BoxDecoration(
                    color: AppColors.brand.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(Gaps.radiusLg),
                    border: Border.all(
                      color: AppColors.brand.withValues(alpha: 0.25),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'RootSys Mobile — Código aberto',
                        style: context.text.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColors.brand,
                        ),
                      ),
                      const SizedBox(height: Gaps.sm),
                      Text(
                        'Este app é distribuído sob a licença MIT e utiliza as bibliotecas de '
                        'código aberto abaixo. Cada uma mantém sua própria licença de uso, '
                        'disponível no repositório do pacote.',
                        style: context.text.bodyMedium?.copyWith(
                          color: context.tokens.muted,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: Gaps.xl),
                SectionHeader(l10n.aboutBibliotecas),
                const SizedBox(height: Gaps.sm),
                for (final (nome, versao, licenca, url) in _bibliotecas)
                  Card(
                    child: ListTile(
                      leading: const IconBadge(
                        Icons.library_add_rounded,
                        color: AppColors.brand,
                        size: 36,
                      ),
                      title: Text(
                        nome,
                        style: context.text.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      subtitle: Text(
                        'v$versao · $licenca',
                        style: context.text.bodySmall?.copyWith(
                          color: context.tokens.muted,
                        ),
                      ),
                      trailing: const Icon(
                        Icons.open_in_new_rounded,
                        size: 18,
                      ),
                      onTap: () => _abrirUrl(context, url),
                    ),
                  ),
                const SizedBox(height: Gaps.xl),
                SectionHeader('SDK'),
                const SizedBox(height: Gaps.sm),
                Card(
                  child: Column(
                    children: [
                      ListTile(
                        leading: const IconBadge(
                          Icons.flutter_dash,
                          color: AppColors.brand,
                          size: 36,
                        ),
                        title: const Text('Flutter'),
                        subtitle: const Text('SDK do framework · BSD-3-Clause'),
                        trailing: const Icon(
                          Icons.open_in_new_rounded,
                          size: 18,
                        ),
                        onTap: () => _abrirUrl(
                          context,
                          'https://flutter.dev',
                        ),
                      ),
                      const Divider(indent: Gaps.lg, endIndent: Gaps.lg),
                      ListTile(
                        leading: const IconBadge(
                          Icons.code_rounded,
                          color: AppColors.accent,
                          size: 36,
                        ),
                        title: const Text('Dart'),
                        subtitle: const Text('Linguagem · BSD-3-Clause'),
                        trailing: const Icon(
                          Icons.open_in_new_rounded,
                          size: 18,
                        ),
                        onTap: () => _abrirUrl(
                          context,
                          'https://dart.dev',
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: Gaps.xl),
                SectionHeader('Licenças de uso'),
                const SizedBox(height: Gaps.sm),
                _LicencaTexto(
                  titulo: 'MIT',
                  texto:
                      'Permissão é concedida, gratuitamente, a qualquer pessoa que obtenha uma '
                      'cópia deste software e dos arquivos de documentação associados '
                      '("Software"), para negociar no Software sem restrições, incluindo '
                      'sem limitação os direitos de usar, copiar, modificar, mesclar, '
                      'publicar, distribuir, sublicenciar e/ou vender cópias do Software, '
                      'e permitir que as pessoas a quem o Software é fornecido o façam, '
                      'sujeito às seguintes condições: ... (texto completo no repositório '
                      'de cada pacote).',
                ),
                _LicencaTexto(
                  titulo: 'BSD-3-Clause',
                  texto:
                      'Redistribuição e uso em formas de código fonte e binário, com ou '
                      'sem modificação, são permitidos desde que sejam mantidos o aviso de '
                      'direitos autorais, esta lista de condições e a seguinte isenção de '
                      'responsabilidade. ... (texto completo no repositório de cada pacote).',
                ),
                _LicencaTexto(
                  titulo: 'Apache-2.0',
                  texto:
                      'Concede permissão para uso, reprodução e distribuição da obra e de '
                      'trabalhos derivados, sujeita a condições como aviso de direitos '
                      'autorais, estado de modificações e isenção de garantias e '
                      'responsabilidades. ... (texto completo no repositório de cada '
                      'pacote).',
                ),
                const SizedBox(height: Gaps.xl),
                Text(
                  'As versões listadas acima correspondem ao pubspec.lock do projeto. '
                  'O código-fonte do app está em github.com/map-os/map-os-app-flutter.',
                  style: context.text.bodySmall?.copyWith(
                    color: context.tokens.muted,
                    fontStyle: FontStyle.italic,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Linha de uma licença de uso, exibindo título e resumo do texto.
class _LicencaTexto extends StatelessWidget {
  const _LicencaTexto({required this.titulo, required this.texto});

  final String titulo;
  final String texto;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ListTile(
            dense: true,
            title: Text(
              titulo,
              style: context.text.bodyMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.brand,
              ),
            ),
            subtitle: Text(
              texto,
              style: context.text.bodySmall?.copyWith(
                color: context.tokens.muted,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

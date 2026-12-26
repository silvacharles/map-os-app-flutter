import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/config/app_config.dart';
import '../../core/widgets/ui.dart';
import '../../l10n/app_localizations.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  static List<(String, String, String)> _teamOf(AppLocalizations l10n) => [
    (
      'Felipe Santt',
      l10n.aboutDevMobile,
      'https://avatars.githubusercontent.com/u/33626716?v=4',
    ),
    (
      'Julio Lobo',
      l10n.aboutApiBackend,
      'https://avatars.githubusercontent.com/u/13459803?v=4',
    ),
    ('N4m3r', l10n.aboutColaborador, ''),
    (
      'Charles Silva',
      l10n.aboutColaborador,
      'https://avatars.githubusercontent.com/u/16735219?v=4',
    ),
  ];

  Future<void> _open(BuildContext context, String url) async {
    final ok = await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.externalApplication,
    );
    if (!ok && context.mounted)
      Toast.error(context, AppLocalizations.of(context).aboutErroAbrirLink);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.commonSobre)),
      body: ListView(
        padding: Gaps.pageOf(context),
        children: [
          ContentWidth(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(Gaps.xl),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.brand, AppColors.brandDeep],
                    ),
                    borderRadius: BorderRadius.circular(Gaps.radiusLg),
                  ),
                  child: Column(
                    children: [
                      Image.asset('assets/images/logo.png', height: 48),
                      const SizedBox(height: Gaps.lg),
                      Text(
                        l10n.aboutDescricao,
                        textAlign: TextAlign.center,
                        style: context.text.bodyMedium?.copyWith(
                          color: Colors.white.withValues(alpha: 0.8),
                        ),
                      ),
                      const SizedBox(height: Gaps.md),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: const Text(
                          'v${AppConfig.appVersion}',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SectionHeader(l10n.aboutEquipe),
                Card(
                  child: Column(
                    children: [
                      for (final (i, m) in _teamOf(l10n).indexed) ...[
                        if (i > 0)
                          const Divider(indent: Gaps.lg, endIndent: Gaps.lg),
                        ListTile(
                          leading: InitialsAvatar(m.$1, imageUrl: m.$3),
                          title: Text(m.$1),
                          subtitle: Text(m.$2),
                        ),
                      ],
                    ],
                  ),
                ),
                SectionHeader(l10n.aboutLinks),
                Card(
                  child: Column(
                    children: [
                      ListTile(
                        leading: const IconBadge(
                          Icons.favorite_rounded,
                          color: AppColors.accent,
                          size: 36,
                        ),
                        title: Text(l10n.settingsApoieProjeto),
                        subtitle: Text(l10n.settingsAjudeEvoluir),
                        trailing: const Icon(
                          Icons.open_in_new_rounded,
                          size: 18,
                        ),
                        onTap: () => _open(context, AppConfig.appSiteUrl),
                      ),
                      const Divider(indent: Gaps.lg, endIndent: Gaps.lg),
                      ListTile(
                        leading: const IconBadge(
                          Icons.code_rounded,
                          color: AppColors.brand,
                          size: 36,
                        ),
                        title: Text(l10n.settingsCodigoFonte),
                        subtitle: const Text(
                          'github.com/map-os/map-os-app-flutter',
                        ),
                        trailing: const Icon(
                          Icons.open_in_new_rounded,
                          size: 18,
                        ),
                        onTap: () => _open(context, AppConfig.projectUrl),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: Gaps.xl),
                Text(
                  l10n.aboutFeitoCom,
                  style: context.text.bodySmall,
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

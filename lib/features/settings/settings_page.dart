import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/app_state.dart';
import '../../core/config/app_config.dart';
import '../../core/storage/session_store.dart';
import '../../core/widgets/ui.dart';
import '../../data/repositories/cadastros_repository.dart';
import '../../l10n/app_localizations.dart';
import '../about/about_page.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = context.watch<ThemeState>();
    final auth = context.read<AuthState>();

    return Scaffold(
      appBar: AppBar(title: Text(l10n.commonConfiguracoes)),
      body: ListView(
        padding: Gaps.pageOf(context),
        children: [
          ContentWidth(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SectionHeader(l10n.settingsSecaoAparencia, padding: EdgeInsets.fromLTRB(4, Gaps.sm, 4, Gaps.sm)),
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(l10n.settingsTema, style: context.text.titleSmall),
                      const SizedBox(height: Gaps.md),
                      SegmentedButton<ThemeMode>(
                        showSelectedIcon: false,
                        segments: [
                          ButtonSegment(value: ThemeMode.system, icon: Icon(Icons.brightness_auto_outlined), label: Text(l10n.settingsTemaSistema)),
                          ButtonSegment(value: ThemeMode.light, icon: Icon(Icons.light_mode_outlined), label: Text(l10n.settingsTemaClaro)),
                          ButtonSegment(value: ThemeMode.dark, icon: Icon(Icons.dark_mode_outlined), label: Text(l10n.settingsTemaEscuro)),
                        ],
                        selected: {theme.mode},
                        onSelectionChanged: (s) {
                          theme.setMode(s.first);
                          if (auth.loggedIn && !auth.isCliente) {
                            final modo = switch (s.first) {
                              ThemeMode.light => 'claro',
                              ThemeMode.dark => 'escuro',
                              ThemeMode.system => 'sistema',
                            };
                            context.read<ContaRepository>().salvarTema(modo).catchError((_) {});
                          }
                        },
                      ),
                    ],
                  ),
                ),
                SectionHeader(l10n.settingsSecaoConexao),
                Card(
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.dns_outlined),
                        title: Text(l10n.commonServidor),
                        subtitle: Text(auth.serverUrl ?? l10n.settingsNaoConfigurado),
                      ),
                      const Divider(indent: Gaps.lg, endIndent: Gaps.lg),
                      ListTile(
                        leading: const Icon(Icons.cleaning_services_outlined),
                        title: Text(l10n.settingsLimparOffline),
                        subtitle: Text(l10n.settingsAvisoOffline),
                        onTap: () async {
                          await context.read<SessionStore>().clearCache();
                          if (context.mounted) Toast.success(context, l10n.settingsDadosOfflineRemovidos);
                        },
                      ),
                    ],
                  ),
                ),
                SectionHeader(l10n.settingsSecaoNotificacoes),
                Card(
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.notifications_outlined),
                        title: Text(l10n.settingsNotificacoes),
                        subtitle: Text(l10n.settingsNotificacoesDescricao),
                        trailing: Switch(
                          value: context.watch<SessionStore>().notificacoesAtivadas,
                          onChanged: (v) => context.read<SessionStore>().setNotificacoesAtivadas(v),
                        ),
                      ),
                    ],
                  ),
                ),
                SectionHeader(l10n.settingsSecaoConta),
                Card(
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.info_outline_rounded),
                        title: Text(l10n.settingsSobreApp),
                        trailing: const Icon(Icons.chevron_right_rounded),
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutPage())),
                      ),
                      const Divider(indent: Gaps.lg, endIndent: Gaps.lg),
                      ListTile(
                        leading: const Icon(Icons.logout_rounded, color: AppColors.danger),
                        title: Text(l10n.commonSair, style: const TextStyle(color: AppColors.danger)),
                        subtitle: Text(l10n.settingsTrocarServidor),
                        onTap: () async {
                          final ok = await confirmDialog(
                            context,
                            title: l10n.dialogSairDaConta,
                            message: l10n.settingsEntrarNovamente,
                            confirmLabel: l10n.commonSair,
                            destructive: true,
                          );
                          if (ok && context.mounted) await context.read<AuthState>().logout();
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: Gaps.xl),
                Text(l10n.settingsVersaoApp(AppConfig.appVersion), style: context.text.bodySmall, textAlign: TextAlign.center),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

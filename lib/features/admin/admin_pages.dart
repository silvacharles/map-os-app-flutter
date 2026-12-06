import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/app_state.dart';
import '../../core/widgets/ui.dart';
import '../../data/models/admin.dart';
import '../../data/models/conta.dart';
import '../../data/repositories/admin_repository.dart';
import '../../l10n/app_localizations.dart';
import 'configuracoes_pages.dart';
import 'emitente_page.dart';
import 'grupos_pages.dart';
import 'usuarios_pages.dart';

bool podeAdministrar(Permissions p) => ['cUsuario', 'cPermissao', 'cEmitente', 'cSistema', 'cAuditoria', 'cEmail'].any(p.can);

class AdminPage extends StatelessWidget {
  const AdminPage({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AuthState>().permissions;
    final l10n = AppLocalizations.of(context);
    final itens = [
      if (p.can('cUsuario')) (Icons.group_outlined, l10n.adminUsuarios, l10n.adminUsuariosDesc, () => const UsuariosPage()),
      if (p.can('cPermissao')) (Icons.admin_panel_settings_outlined, l10n.adminGrupos, l10n.adminGruposDesc, () => const GruposPage()),
      if (p.can('cEmitente')) (Icons.storefront_outlined, l10n.adminDadosEmpresa, l10n.adminDadosEmpresaDesc, () => const EmitentePage()),
      if (p.can('cSistema')) (Icons.settings_outlined, l10n.adminConfiguracoesSistema, l10n.adminConfigDesc, () => const ConfiguracoesDoSistemaPage()),
      if (p.can('cAuditoria')) (Icons.history_rounded, l10n.commonAuditoria, l10n.adminAuditoriaDesc, () => const _AuditoriaPage()),
      if (p.can('cEmail')) (Icons.outgoing_mail, l10n.emailFila, l10n.adminEmailFilaDesc, () => const _EmailsPage()),
      if (p.can('cSistema')) (Icons.info_outline_rounded, l10n.commonSistema, l10n.adminSistemaDesc, () => const _SistemaPage()),
    ];
    return Scaffold(
      appBar: AppBar(title: Text(l10n.adminTitulo)),
      body: ListView(
        padding: Gaps.pageOf(context),
        children: [
          ContentWidth(
            child: AppCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  for (final (i, (icone, titulo, subtitulo, pagina)) in itens.indexed) ...[
                    if (i > 0) const Divider(height: 1),
                    ListTile(
                      leading: Icon(icone),
                      title: Text(titulo),
                      subtitle: Text(subtitulo),
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => pagina())),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AuditoriaPage extends StatefulWidget {
  const _AuditoriaPage();

  @override
  State<_AuditoriaPage> createState() => _AuditoriaPageState();
}

class _AuditoriaPageState extends State<_AuditoriaPage> {
  late final PagedController<RegistroDeAuditoria> _ctrl = PagedController(
    pageSize: 20,
    fetch: (page, search) => context.read<AdminRepository>().auditoria(page: page, search: search),
  )..refresh();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Future<void> _limpar() async {
    final l10n = AppLocalizations.of(context);
    final ok = await confirmDialog(context, title: l10n.dialogLimparAuditoria, message: l10n.adminLimparAuditoriaMsg, confirmLabel: l10n.actionLimpar, destructive: true);
    if (!ok || !mounted) return;
    final apagados = await runWithProgress(context, () => context.read<AdminRepository>().limparAuditoria());
    if (apagados == null || !mounted) return;
    Toast.success(context, l10n.adminRegistrosApagados(apagados));
    _ctrl.refresh();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.commonAuditoria),
        actions: [IconButton(tooltip: l10n.adminLimparRegistros, icon: const Icon(Icons.delete_sweep_outlined), onPressed: _limpar)],
      ),
      body: PagedListView<RegistroDeAuditoria>(
        controller: _ctrl,
        header: Padding(
          padding: const EdgeInsets.fromLTRB(Gaps.lg, 0, Gaps.lg, Gaps.sm),
          child: ContentWidthScroll(child: SearchField(hint: l10n.adminBuscarAuditoria, onChanged: _ctrl.setSearch)),
        ),
        empty: (_) => EmptyView(icon: Icons.history_rounded, title: l10n.emptyNenhumRegistro),
        itemBuilder: (context, r) => AppCard(
          padding: const EdgeInsets.all(Gaps.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(r.acao),
              const SizedBox(height: Gaps.xs),
              Text([r.usuario.isEmpty ? l10n.commonSistema : r.usuario, Fmt.dateTime(r.dataHora), if (r.ip.isNotEmpty) r.ip].join(' · '), style: context.text.bodySmall),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmailsPage extends StatefulWidget {
  const _EmailsPage();

  @override
  State<_EmailsPage> createState() => _EmailsPageState();
}

class _EmailsPageState extends State<_EmailsPage> {
  String? _status;
  late final PagedController<EmailNaFila> _ctrl = PagedController(
    pageSize: 20,
    fetch: (page, _) => context.read<AdminRepository>().emails(page: page, status: _status),
  )..refresh();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Color _cor(String status) => switch (status) {
        'sent' => AppColors.success,
        'failed' => AppColors.danger,
        'sending' => AppColors.info,
        _ => AppColors.warning,
      };

  Future<void> _remover(EmailNaFila e) async {
    final l10n = AppLocalizations.of(context);
    final ok = await confirmDialog(context, title: l10n.dialogRemoverEmail, message: '${e.assunto.isEmpty ? l10n.commonSemAssunto : e.assunto}\n${l10n.adminEmailPara(e.para)}', confirmLabel: l10n.actionRemover, destructive: true);
    if (ok && mounted && await runAction(context, () => context.read<AdminRepository>().removerEmail(e.id), success: l10n.emailRemovido)) _ctrl.refresh();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.emailFila)),
        body: PagedListView<EmailNaFila>(
          controller: _ctrl,
          header: Padding(
            padding: const EdgeInsets.fromLTRB(Gaps.lg, 0, Gaps.lg, Gaps.sm),
            child: ContentWidthScroll(
              child: SizedBox(
                height: 40,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    for (final (valor, rotulo) in [(null, l10n.filtroTodos), ('pending', l10n.adminFilaPendente), ('sent', l10n.adminFilaEnviados), ('failed', l10n.adminFilaFalha)])
                      Padding(
                        padding: const EdgeInsets.only(right: Gaps.sm),
                        child: ChoiceChip(
                          label: Text(rotulo),
                          selected: _status == valor,
                          onSelected: (_) {
                            setState(() => _status = valor);
                            _ctrl.refresh();
                          },
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
          empty: (_) => EmptyView(icon: Icons.outgoing_mail, title: l10n.emptyNenhumEmail),
          itemBuilder: (context, e) => AppCard(
            padding: const EdgeInsets.fromLTRB(Gaps.lg, Gaps.md, Gaps.xs, Gaps.md),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(e.assunto.isEmpty ? l10n.commonSemAssunto : e.assunto, style: context.text.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                      Text(e.para, maxLines: 1, overflow: TextOverflow.ellipsis),
                      Text.rich(
                        TextSpan(children: [
                          TextSpan(text: e.situacao, style: TextStyle(color: _cor(e.status), fontWeight: FontWeight.w700)),
                          TextSpan(text: ' · ${Fmt.dateTime(e.dataHora)}'),
                        ]),
                        style: context.text.bodySmall,
                      ),
                    ],
                  ),
                ),
                IconButton(tooltip: l10n.actionRemover, icon: const Icon(Icons.delete_outline_rounded), onPressed: () => _remover(e)),
              ],
            ),
          ),
        ),
    );
  }
}

class _SistemaPage extends StatefulWidget {
  const _SistemaPage();

  @override
  State<_SistemaPage> createState() => _SistemaPageState();
}

class _SistemaPageState extends State<_SistemaPage> {
  late Future<InfoDoSistema> _info = context.read<AdminRepository>().sistema();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.commonSistema)),
      body: AsyncView<InfoDoSistema>(
          future: _info,
          onRetry: () => setState(() => _info = context.read<AdminRepository>().sistema()),
          builder: (context, s) => ListView(
            padding: Gaps.pageOf(context),
            children: [
              ContentWidth(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AppCard(
                      padding: const EdgeInsets.symmetric(horizontal: Gaps.lg, vertical: Gaps.xs),
                      child: Column(
                        children: [
                          InfoRow(icon: Icons.verified_outlined, label: l10n.settingsVersaoInstalada, value: s.versao),
                          InfoRow(icon: Icons.new_releases_outlined, label: l10n.settingsUltimaVersao, value: s.ultimaVersao ?? l10n.adminVersaoIndisponivel),
                          InfoRow(icon: Icons.storage_outlined, label: l10n.adminBancoDados, value: s.migracoesPendentes == 0 ? l10n.commonAtualizado : l10n.adminAtualizacoesPendentes(s.migracoesPendentes)),
                        ],
                      ),
                    ),
                    if (s.temAtualizacao || s.migracoesPendentes > 0) ...[
                      const SizedBox(height: Gaps.md),
                      AppCard(
                        padding: const EdgeInsets.all(Gaps.lg),
                        child: Row(
                          children: [
                            const Icon(Icons.system_update_alt_rounded, color: AppColors.info),
                            const SizedBox(width: Gaps.md),
                            Expanded(child: Text(l10n.adminAtualizacaoPainel, style: context.text.bodyMedium)),
                          ],
                        ),
                      ),
                    ],
                    if (s.problemas.isNotEmpty) ...[
                      SectionHeader(l10n.adminAvisosServidor),
                      AppCard(
                        padding: EdgeInsets.zero,
                        child: Column(
                          children: [
                            for (final p in s.problemas) ListTile(dense: true, leading: const Icon(Icons.warning_amber_rounded, color: AppColors.warning), title: Text(p)),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
    );
  }
}

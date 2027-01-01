import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../app/app_state.dart';
import '../../core/notifications/os_notification_service.dart';
import '../../core/utils/launchers.dart';
import '../../core/widgets/ui.dart';
import '../../data/models/ordem_servico.dart';
import '../../data/repositories/os_repository.dart';
import '../clientes/cliente_detail_page.dart';
import '../cobrancas/cobrancas_page.dart';
import '../../l10n/app_localizations.dart';
import 'os_form_page.dart';
import 'widgets/os_acoes.dart';
import 'widgets/os_anexos_tab.dart';
import 'widgets/os_dialogs.dart';
import 'widgets/os_items_tab.dart';
import 'widgets/os_notas_tab.dart';

class OsDetailPage extends StatefulWidget {
  const OsDetailPage({super.key, required this.osId});

  final int osId;

  @override
  State<OsDetailPage> createState() => _OsDetailPageState();
}

class _OsDetailPageState extends State<OsDetailPage> {
  OrdemServico? _os;
  Object? _error;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  Future<void> _reload() async {
    try {
      final os = await context.read<OsRepository>().get(widget.osId);
      if (mounted) {
        setState(() {
          _os = os;
          _error = null;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _error = e);
    }
  }

  Future<void> _changeStatus(OrdemServico os) async {
    final s = await showStatusSheet(context, os.status);
    if (s == null || s == os.status || !mounted) return;
    final ok = await runAction(
      context,
      () => context.read<OsRepository>().mudarStatus(os.id, s),
      success: AppLocalizations.of(context).osStatusAlterado(s),
    );
    if (ok) await _reload();
    if (ok && mounted) {
      await context.read<OsNotificationService>()
          .notificarStatusAlterado(os.id, s, os.nomeCliente);
    }
  }

  Future<void> _edit(OrdemServico os) async {
    final id = await Navigator.push<int>(context, MaterialPageRoute(builder: (_) => OsFormPage(os: os)));
    if (id != null) await _reload();
  }

  Future<void> _desconto(OrdemServico os) async {
    final r = await showDescontoSheet(context, subtotal: os.subtotal, descontoAtual: os.desconto, tipoAtual: os.tipoDesconto);
    if (r == null || !mounted) return;
    final ok = await runAction(
      context,
      () => context.read<OsRepository>().aplicarDesconto(os.id, desconto: r.$1, tipo: r.$2),
      success: AppLocalizations.of(context).osDescontoAplicado,
    );
    if (ok) await _reload();
  }

  Future<void> _acao(String acao, OrdemServico os) async {
    final repo = context.read<OsRepository>();
    switch (acao) {
      case 'pix':
        await showPixSheet(context, carregar: () => repo.pix(os.id), titulo: AppLocalizations.of(context).osPixTitulo(os.id));
      case 'email':
        await runAction(context, () => repo.enviarEmail(os.id), success: AppLocalizations.of(context).emailEnviadoNaFila);
      case 'faturar':
        final faturou = await showFaturarSheet(
          context,
          titulo: AppLocalizations.of(context).osFaturarTitulo(os.id),
          descricao: AppLocalizations.of(context).osFaturaDesc(os.id),
          total: os.total,
          faturar: (f) => repo.faturar(os.id, f),
          sucesso: AppLocalizations.of(context).osFaturadaMsg,
        );
        if (faturou) await _reload();
      case 'cobranca':
        if (await showGerarCobrancaSheet(context, origem: 'os', origemId: os.id) != null) await _reload();
      case 'delete':
        await _delete(os);
    }
  }

  Future<void> _delete(OrdemServico os) async {
    final ok = await confirmDialog(
      context,
      title: AppLocalizations.of(context).dialogExcluirOs(os.id),
      message: AppLocalizations.of(context).osExcluirMsg,
      confirmLabel: AppLocalizations.of(context).actionExcluir,
      destructive: true,
    );
    if (!ok || !mounted) return;
    final done = await runAction(context, () => context.read<OsRepository>().delete(os.id), success: AppLocalizations.of(context).osExcluida);
    if (done && mounted) Navigator.pop(context, true);
  }

  void _share(OrdemServico os) {
    final l10n = AppLocalizations.of(context);
    final b = StringBuffer()
      ..writeln(l10n.osShareTitulo(os.id))
      ..writeln(l10n.osShareStatus(os.status))
      ..writeln(l10n.osShareCliente(os.nomeCliente))
      ..writeln(l10n.osSharePeriodo(Fmt.date(os.dataInicial), Fmt.date(os.dataFinal)));
    final desc = Fmt.plain(os.descricaoProduto);
    if (desc.isNotEmpty) b.writeln(l10n.osShareEquipamento(desc));
    final def = Fmt.plain(os.defeito);
    if (def.isNotEmpty) b.writeln(l10n.osShareDefeito(def));
    if (os.produtos.isNotEmpty) {
      b.writeln('\n*${l10n.osShareProdutos}*');
      for (final p in os.produtos) {
        b.writeln(l10n.osShareItem(Fmt.number(p.quantidade), p.nome, Fmt.money(p.subTotal)));
      }
    }
    if (os.servicos.isNotEmpty) {
      b.writeln('\n*${l10n.osShareServicos}*');
      for (final s in os.servicos) {
        b.writeln(l10n.osShareItem(Fmt.number(s.quantidade), s.nome, Fmt.money(s.subTotal)));
      }
    }
    if (os.temDesconto) b.writeln(l10n.osShareDesconto(Fmt.money(os.valorDoDesconto)));
    b.writeln(l10n.osShareTotal(Fmt.money(os.total)));
    SharePlus.instance.share(ShareParams(text: b.toString(), subject: l10n.osNumeroOs(os.id)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final os = _os;
    final perms = context.watch<AuthState>().permissions;
    final canEdit = perms.canEdit('Os') && (os?.editavel ?? true);

    if (os == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.osNumeroOs(widget.osId))),
        body: _error != null ? ErrorView(error: _error!, onRetry: _reload) : const SkeletonList(count: 5),
      );
    }

    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.osNumeroOs(os.id)),
          actions: [
            IconButton(tooltip: l10n.actionCompartilhar, icon: const Icon(Icons.ios_share_rounded), onPressed: () => _share(os)),
            if (canEdit) IconButton(tooltip: l10n.actionEditar, icon: const Icon(Icons.edit_outlined), onPressed: () => _edit(os)),
            PopupMenuButton<String>(
              onSelected: (acao) => _acao(acao, os),
              itemBuilder: (_) => [
                PopupMenuItem(value: 'pix', child: ListTile(leading: const Icon(Icons.qr_code_2_rounded), title: Text(l10n.cobrancaCobrarPix), contentPadding: EdgeInsets.zero)),
                if (perms.canEdit('Os'))
                  PopupMenuItem(value: 'email', child: ListTile(leading: const Icon(Icons.mail_outline_rounded), title: Text(l10n.cobrancaEnviarEmail), contentPadding: EdgeInsets.zero)),
                if (canEdit && !os.faturado && os.status != 'Cancelado')
                  PopupMenuItem(value: 'faturar', child: ListTile(leading: const Icon(Icons.receipt_long_rounded), title: Text(l10n.vendaFaturar), contentPadding: EdgeInsets.zero)),
                if (os.cobrancaId == null && os.total > 0 && perms.canAdd('Cobranca'))
                  PopupMenuItem(value: 'cobranca', child: ListTile(leading: const Icon(Icons.request_quote_outlined), title: Text(l10n.cobrancaGerar), contentPadding: EdgeInsets.zero)),
                if (perms.canDelete('Os'))
                  PopupMenuItem(
                    value: 'delete',
                    child: ListTile(
                      leading: const Icon(Icons.delete_outline_rounded, color: AppColors.danger),
                      title: Text(l10n.osExcluirOsMenu),
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
              ],
            ),
          ],
        ),
        body: NestedScrollView(
          headerSliverBuilder: (context, _) => [
            SliverToBoxAdapter(
              child: ContentWidth(
                maxWidth: 900,
                child: _Header(
                  os: os,
                  canEdit: canEdit,
                  onStatus: () => _changeStatus(os),
                ),
              ),
            ),
            SliverPersistentHeader(
              pinned: true,
              delegate: _TabsDelegate(
                color: context.theme.scaffoldBackgroundColor,
                tabs: TabBar(
                  isScrollable: true,
                  tabs: [
                    Tab(text: l10n.osTabResumo),
                    Tab(text: l10n.osTabProdutos(os.produtos.length)),
                    Tab(text: l10n.osTabServicos(os.servicos.length)),
                    Tab(text: l10n.osAnexosContagem(os.anexos.length)),
                    Tab(text: l10n.osNotasContagem(os.anotacoes.length)),
                  ],
                ),
              ),
            ),
          ],
          body: TabBarView(
            children: [
              _wrap(_ResumoTab(os: os, canEdit: canEdit, onDesconto: () => _desconto(os))),
              _wrap(OsItemsTab(os: os, kind: OsItemKind.produto, canEdit: canEdit, onChanged: _reload)),
              _wrap(OsItemsTab(os: os, kind: OsItemKind.servico, canEdit: canEdit, onChanged: _reload)),
              _wrap(OsAnexosTab(os: os, canEdit: canEdit, onChanged: _reload)),
              _wrap(OsNotasTab(os: os, canEdit: canEdit, onChanged: _reload)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _wrap(Widget child) => RefreshIndicator(
        onRefresh: _reload,
        notificationPredicate: (n) => n.depth == 0,
        child: ContentWidth(maxWidth: 900, child: child),
      );
}

class _Header extends StatelessWidget {
  const _Header({required this.os, required this.canEdit, required this.onStatus});

  final OrdemServico os;
  final bool canEdit;
  final VoidCallback onStatus;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(Gaps.lg, Gaps.xs, Gaps.lg, Gaps.md),
      child: AppCard(
        padding: const EdgeInsets.all(Gaps.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                InkWell(
                  borderRadius: BorderRadius.circular(999),
                  onTap: canEdit ? onStatus : null,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      StatusChip(os.status),
                      if (canEdit) Icon(Icons.expand_more_rounded, size: 18, color: context.tokens.muted),
                    ],
                  ),
                ),
                const Spacer(),
                if (os.faturado) StatusChip(l10n.osStatusFaturado, dense: true),
              ],
            ),
            const SizedBox(height: Gaps.lg),
            InkWell(
              borderRadius: BorderRadius.circular(Gaps.radiusSm),
              onTap: os.clienteId > 0
                  ? () => Navigator.push(context, MaterialPageRoute(builder: (_) => ClienteDetailPage(clienteId: os.clienteId)))
                  : null,
              child: Row(
                children: [
                  InitialsAvatar(os.nomeCliente, size: 44),
                  const SizedBox(width: Gaps.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(os.nomeCliente, style: context.text.titleMedium, maxLines: 1, overflow: TextOverflow.ellipsis),
                        Text(os.phone.isEmpty ? l10n.osSemTelefone : os.phone, style: context.text.bodySmall),
                      ],
                    ),
                  ),
                  if (os.phone.isNotEmpty) ...[
                    IconButton.filledTonal(
                      tooltip: l10n.acaoLigar,
                      icon: const Icon(Icons.call_outlined, size: 20),
                      onPressed: () => Launch.phone(os.phone),
                    ),
                    const SizedBox(width: 4),
                    IconButton.filled(
                      tooltip: l10n.commonWhatsapp,
                      style: IconButton.styleFrom(backgroundColor: const Color(0xFF25D366), foregroundColor: Colors.white),
                      icon: const Icon(Icons.chat_rounded, size: 20),
                      onPressed: () => abrirWhatsAppDaOs(context, os),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: Gaps.lg),
            const Divider(),
            const SizedBox(height: Gaps.md),
            Row(
              children: [
                Expanded(child: _Meta(label: l10n.commonEntrada, value: Fmt.date(os.dataInicial))),
                Expanded(child: _Meta(label: l10n.commonPrevisao, value: Fmt.date(os.dataFinal))),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(l10n.vendaTotal, style: context.text.bodySmall),
                      const SizedBox(height: 2),
                      Text(Fmt.money(os.total), style: context.text.titleLarge?.copyWith(color: AppColors.accent)),
                    ],
                  ),
                ),
              ],
            ),
            if (os.responsavel.isNotEmpty) ...[
              const SizedBox(height: Gaps.md),
              Row(
                children: [
                  Icon(Icons.engineering_outlined, size: 16, color: context.tokens.muted),
                  const SizedBox(width: 6),
                  Text(l10n.osResponsavel(os.responsavel), style: context.text.bodySmall),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Meta extends StatelessWidget {
  const _Meta({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: context.text.bodySmall),
          const SizedBox(height: 2),
          Text(value, style: context.text.titleSmall),
        ],
      );
}

class _ResumoTab extends StatelessWidget {
  const _ResumoTab({required this.os, required this.canEdit, required this.onDesconto});

  final OrdemServico os;
  final bool canEdit;
  final VoidCallback onDesconto;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ListView(
      padding: Gaps.pageOf(context),
      children: [
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextBlock(title: l10n.commonEquipamento, text: os.descricaoProduto, icon: Icons.devices_other_outlined),
              const Padding(padding: EdgeInsets.symmetric(vertical: Gaps.lg), child: Divider()),
              TextBlock(title: l10n.osDefeitoRelatado, text: os.defeito, icon: Icons.report_problem_outlined),
              const Padding(padding: EdgeInsets.symmetric(vertical: Gaps.lg), child: Divider()),
              TextBlock(title: l10n.osLaudoTecnico, text: os.laudoTecnico, icon: Icons.fact_check_outlined),
              const Padding(padding: EdgeInsets.symmetric(vertical: Gaps.lg), child: Divider()),
              TextBlock(title: l10n.finObservacoes, text: os.observacoes, icon: Icons.notes_rounded),
              if (os.garantia.isNotEmpty) ...[
                const Padding(padding: EdgeInsets.symmetric(vertical: Gaps.lg), child: Divider()),
                TextBlock(
                  title: l10n.osGarantiaTitulo,
                  text: [
                    l10n.osGarantiaDias(os.garantia),
                    if (os.garantiaAte != null) l10n.osGarantiaAte(Fmt.date(os.garantiaAte)),
                    if (os.termoGarantia.isNotEmpty) l10n.osGarantiaTermo(os.termoGarantia),
                  ].join(' · '),
                  icon: Icons.verified_user_outlined,
                ),
              ],
            ],
          ),
        ),
        SectionHeader(l10n.osValores),
        AppCard(
          child: Column(
            children: [
              _line(context, l10n.vendaProdutos, Fmt.money(os.totalProdutos)),
              _line(context, l10n.produtoServicos, Fmt.money(os.totalServicos)),
              if (os.descontoItens > 0) _line(context, l10n.osDescontosItens, Fmt.money(os.descontoItens), color: AppColors.success),
              if (os.temDesconto)
                _line(
                  context,
                  os.tipoDesconto == 'porcento' ? l10n.osDescontoPorcento('${Fmt.number(os.desconto)}%') : l10n.vendaDesconto,
                  '- ${Fmt.money(os.valorDoDesconto)}',
                  color: AppColors.success,
                ),
              const Padding(padding: EdgeInsets.symmetric(vertical: Gaps.sm), child: Divider()),
              Row(
                children: [
                  Text(l10n.vendaTotal, style: context.text.titleMedium),
                  const Spacer(),
                  Text(Fmt.money(os.total), style: context.text.headlineSmall),
                ],
              ),
              if (canEdit && os.subtotal > 0) ...[
                const SizedBox(height: Gaps.lg),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: onDesconto,
                    icon: const Icon(Icons.local_offer_outlined),
                    label: Text(os.temDesconto ? l10n.osAlterarDesconto : l10n.osAplicarDesconto),
                  ),
                ),
              ],
            ],
          ),
        ),
        if (!os.editavel)
          Padding(
            padding: const EdgeInsets.only(top: Gaps.md),
            child: Text(l10n.osSomenteLeitura, style: context.text.bodySmall?.copyWith(color: context.tokens.muted)),
          ),
        if (os.historico.isNotEmpty) ...[
          SectionHeader(l10n.osHistoricoStatus),
          AppCard(
            child: Column(
              children: [
                for (final h in os.historico)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    leading: Icon(StatusColors.icon(h.novo), color: StatusColors.of(h.novo)),
                    title: Text(h.anterior.isEmpty ? h.novo : '${h.anterior} → ${h.novo}'),
                    subtitle: Text([Fmt.dateTime(h.dataHora), if (h.autor.isNotEmpty) h.autor].join(' · ')),
                  ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _line(BuildContext context, String label, String value, {Color? color}) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            Text(label, style: context.text.bodyMedium?.copyWith(color: context.tokens.muted)),
            const Spacer(),
            Text(value, style: context.text.bodyLarge?.copyWith(color: color, fontWeight: FontWeight.w600)),
          ],
        ),
      );
}

class _TabsDelegate extends SliverPersistentHeaderDelegate {
  _TabsDelegate({required this.tabs, required this.color});

  final TabBar tabs;
  final Color color;

  @override
  double get minExtent => tabs.preferredSize.height;
  @override
  double get maxExtent => tabs.preferredSize.height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) =>
      Container(color: color, child: tabs);

  @override
  bool shouldRebuild(covariant _TabsDelegate old) => old.tabs != tabs || old.color != color;
}

Future<void> abrirWhatsAppDaOs(BuildContext context, OrdemServico os) async {
  var telefone = os.phone;
  var texto = '';
  try {
    final r = await context.read<OsRepository>().whatsapp(os.id);
    telefone = r.telefone;
    texto = r.texto;
  } catch (_) {}
  await Launch.whatsapp(telefone, text: texto);
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../app/app_state.dart';
import '../../core/network/api_exception.dart';
import '../../core/utils/launchers.dart';
import '../../core/widgets/ui.dart';
import '../../data/models/cobranca.dart';
import '../../data/repositories/gestao_repository.dart';
import '../../data/repositories/os_repository.dart';
import '../../l10n/app_localizations.dart';

Future<int?> showGerarCobrancaSheet(BuildContext context, {required String origem, required int origemId}) => showModalBottomSheet<int>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      builder: (_) => _GerarCobranca(origem: origem, origemId: origemId),
    );

class _GerarCobranca extends StatefulWidget {
  const _GerarCobranca({required this.origem, required this.origemId});

  final String origem;
  final int origemId;

  @override
  State<_GerarCobranca> createState() => _GerarCobrancaState();
}

class _GerarCobrancaState extends State<_GerarCobranca> {
  late final Future<OpcoesDaOs> _opcoes = context.read<OsRepository>().opcoes();
  int? _escolhida;
  bool _gerando = false;

  Future<void> _gerar(OpcoesDaOs o) async {
    final c = o.cobrancas[_escolhida!];
    setState(() => _gerando = true);
    try {
      final cobranca = await context.read<CobrancasRepository>().gerar(origem: widget.origem, origemId: widget.origemId, gateway: c.gateway, forma: c.forma);
      if (!mounted) return;
      Toast.success(context, AppLocalizations.of(context).cobrancaGerada(cobranca.id));
      Navigator.pop(context, cobranca.id);
    } catch (e) {
      if (mounted) Toast.error(context, friendlyError(e));
    } finally {
      if (mounted) setState(() => _gerando = false);
    }
  }

  @override
  Widget build(BuildContext context) => SafeArea(
        child: FutureBuilder<OpcoesDaOs>(
          future: _opcoes,
          builder: (context, snap) {
            final o = snap.data;
            return Padding(
              padding: const EdgeInsets.fromLTRB(Gaps.xl, Gaps.lg, Gaps.xl, Gaps.xl),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(AppLocalizations.of(context).cobrancaGerarTitulo, style: context.text.titleLarge),
                  const SizedBox(height: Gaps.md),
                  if (snap.hasError)
                    Text(friendlyError(snap.error!))
                  else if (o == null)
                    const Center(child: CircularProgressIndicator())
                  else if (o.cobrancas.isEmpty)
                    Text(AppLocalizations.of(context).cobrancaSemGateway)
                  else ...[
                    RadioGroup<int>(
                      groupValue: _escolhida,
                      onChanged: (v) => setState(() => _escolhida = v),
                      child: Column(
                        children: [
                          for (final (i, c) in o.cobrancas.indexed) RadioListTile<int>(value: i, contentPadding: EdgeInsets.zero, title: Text(c.nome), subtitle: Text(c.gateway)),
                        ],
                      ),
                    ),
                    const SizedBox(height: Gaps.md),
                    LoadingButton(label: AppLocalizations.of(context).cobrancaGerar, icon: Icons.request_quote_outlined, loading: _gerando, onPressed: _escolhida == null ? null : () => _gerar(o)),
                  ],
                ],
              ),
            );
          },
        ),
      );
}

class CobrancasPage extends StatefulWidget {
  const CobrancasPage({super.key});

  @override
  State<CobrancasPage> createState() => _CobrancasPageState();
}

class _CobrancasPageState extends State<CobrancasPage> {
  String? _origem;
  late final PagedController<Cobranca> _ctrl = PagedController(
    fetch: (page, search) => context.read<CobrancasRepository>().list(page: page, search: search, origem: _origem),
  )..refresh();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Future<void> _acoes(Cobranca c) async {
    final perms = context.read<AuthState>().permissions;
    final repo = context.read<CobrancasRepository>();
    final acao = await showModalBottomSheet<String>(
      context: context,
      useSafeArea: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(title: Text(AppLocalizations.of(context).cobrancaTituloAcoes(c.id, c.origem)), subtitle: Text('${Fmt.money(c.valor)} · ${c.statusDescricao.isEmpty ? c.situacao : c.statusDescricao}')),
            const Divider(height: 1),
            if (c.link.isNotEmpty) ListTile(leading: const Icon(Icons.open_in_new_rounded), title: Text(AppLocalizations.of(context).cobrancaAbrirLink), onTap: () => Navigator.pop(context, 'abrir')),
            if (c.codigoDeBarras.isNotEmpty) ListTile(leading: const Icon(Icons.copy_rounded), title: Text(AppLocalizations.of(context).cobrancaCopiarCodigo), onTap: () => Navigator.pop(context, 'copiar')),
            if (perms.canEdit('Cobranca')) ...[
              ListTile(leading: const Icon(Icons.sync_rounded), title: Text(AppLocalizations.of(context).cobrancaConsultarStatus), onTap: () => Navigator.pop(context, 'atualizar')),
              if (!c.paga) ListTile(leading: const Icon(Icons.task_alt_rounded), title: Text(AppLocalizations.of(context).cobrancaConfirmarPagamento), onTap: () => Navigator.pop(context, 'confirmar-pagamento')),
              ListTile(leading: const Icon(Icons.mail_outline_rounded), title: Text(AppLocalizations.of(context).cobrancaEnviarEmail), onTap: () => Navigator.pop(context, 'email')),
              if (!c.paga) ListTile(leading: const Icon(Icons.block_rounded), title: Text(AppLocalizations.of(context).cobrancaCancelarGateway), onTap: () => Navigator.pop(context, 'cancelar')),
            ],
            if (perms.canDelete('Cobranca'))
              ListTile(
                leading: const Icon(Icons.delete_outline_rounded, color: AppColors.danger),
                title: Text(AppLocalizations.of(context).actionExcluir, style: const TextStyle(color: AppColors.danger)),
                onTap: () => Navigator.pop(context, 'excluir'),
              ),
          ],
        ),
      ),
    );
    if (acao == null || !mounted) return;
    switch (acao) {
      case 'abrir':
        await Launch.url(c.link);
      case 'copiar':
        await Clipboard.setData(ClipboardData(text: c.codigoDeBarras));
        if (mounted) Toast.success(context, AppLocalizations.of(context).toastCopiado);
      case 'email':
        await runAction(context, () => repo.enviarEmail(c.id), success: AppLocalizations.of(context).cobrancaEmailFila);
      case 'excluir':
        final ok = await confirmDialog(context, title: AppLocalizations.of(context).cobrancaExcluirTitulo(c.id), message: AppLocalizations.of(context).cobrancaExcluirMsg, confirmLabel: AppLocalizations.of(context).actionExcluir, destructive: true);
        if (ok && mounted && await runAction(context, () => repo.delete(c.id), success: AppLocalizations.of(context).cobrancaExcluida)) _ctrl.refresh();
      case 'cancelar':
        final ok = await confirmDialog(context, title: AppLocalizations.of(context).cobrancaCancelarTitulo(c.id), message: AppLocalizations.of(context).cobrancaCancelarMsg, confirmLabel: AppLocalizations.of(context).cobrancaCancelarAcao, destructive: true);
        if (ok && mounted && await runAction(context, () => repo.acao(c.id, acao), success: AppLocalizations.of(context).cobrancaCancelada)) _ctrl.refresh();
      default:
        if (await runAction(context, () => repo.acao(c.id, acao), success: acao == 'atualizar' ? AppLocalizations.of(context).cobrancaStatusAtualizado : AppLocalizations.of(context).cobrancaPagamentoConfirmado)) _ctrl.refresh();
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(AppLocalizations.of(context).cobrancaTitulo)),
        body: PagedListView<Cobranca>(
          controller: _ctrl,
          header: Padding(
            padding: const EdgeInsets.fromLTRB(Gaps.lg, 0, Gaps.lg, Gaps.sm),
            child: ContentWidthScroll(
              child: Column(
                children: [
                  SearchField(hint: AppLocalizations.of(context).cobrancaBuscar, onChanged: _ctrl.setSearch),
                  const SizedBox(height: Gaps.sm),
                  Row(
                    children: [
                      for (final (valor, rotulo) in [(null, AppLocalizations.of(context).cobrancaFiltroTodas), ('os', AppLocalizations.of(context).cobrancaFiltroOs), ('venda', AppLocalizations.of(context).cobrancaFiltroVendas)])
                        Padding(
                          padding: const EdgeInsets.only(right: Gaps.sm),
                          child: ChoiceChip(
                            label: Text(rotulo),
                            selected: _origem == valor,
                            onSelected: (_) {
                              setState(() => _origem = valor);
                              _ctrl.refresh();
                            },
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          empty: (buscando) => EmptyView(
            icon: Icons.request_quote_outlined,
            title: buscando ? AppLocalizations.of(context).cobrancaNenhumaEncontrada : AppLocalizations.of(context).cobrancaNenhuma,
            message: buscando ? AppLocalizations.of(context).clienteTenteOutroTermo : AppLocalizations.of(context).cobrancaEmptyMsg,
          ),
          itemBuilder: (context, c) => AppCard(
            onTap: () => _acoes(c),
            padding: const EdgeInsets.all(Gaps.lg),
            child: Row(
              children: [
                IconBadge(c.paga ? Icons.task_alt_rounded : Icons.request_quote_outlined, color: c.paga ? AppColors.success : AppColors.info, size: 40),
                const SizedBox(width: Gaps.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('#${c.id} · ${c.origem}', style: context.text.titleSmall),
                      Text(c.cliente, maxLines: 1, overflow: TextOverflow.ellipsis),
                      Text(
                        [c.statusDescricao.isEmpty ? c.situacao : c.statusDescricao, if (c.vencimento != null) AppLocalizations.of(context).cobrancaVence(Fmt.date(c.vencimento)), c.gateway].where((s) => s.isNotEmpty).join(' · '),
                        style: context.text.bodySmall,
                      ),
                    ],
                  ),
                ),
                Text(Fmt.money(c.valor), style: context.text.titleSmall),
              ],
            ),
          ),
        ),
      );
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/app_state.dart';
import '../../core/widgets/ui.dart';
import '../../l10n/app_localizations.dart';
import '../admin/admin_pages.dart';
import '../agenda/agenda_page.dart';
import '../arquivos/arquivos_page.dart';
import '../cobrancas/cobrancas_page.dart';
import '../financeiro/financeiro_pages.dart';
import '../garantias/garantias_pages.dart';
import '../relatorios/relatorios_pages.dart';
import '../servicos/servicos_page.dart';
import '../vendas/vendas_pages.dart';

class MaisPage extends StatelessWidget {
  const MaisPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final p = context.watch<AuthState>().permissions;
    final relatorios = tiposDeRelatorio(l10n).any((t) => p.can(t.permissao));
    final modulos = [
      if (p.canView('Venda')) (Icons.point_of_sale_rounded, l10n.navVendas, AppColors.vendas, () => const VendasPage()),
      if (p.canView('Lancamento')) (Icons.account_balance_wallet_rounded, l10n.navFinanceiro, AppColors.success, () => const FinanceiroPage()),
      if (p.canView('Cobranca')) (Icons.request_quote_rounded, l10n.navCobrancas, AppColors.info, () => const CobrancasPage()),
      if (p.canView('Servico')) (Icons.handyman_rounded, l10n.navServicos, AppColors.servicos, () => const ServicosPage()),
      if (p.canView('Garantia')) (Icons.verified_user_rounded, l10n.navGarantias, AppColors.garantias, () => const GarantiasPage()),
      if (p.canView('Arquivo')) (Icons.folder_rounded, l10n.navArquivos, AppColors.produtos, () => const ArquivosPage()),
      if (relatorios) (Icons.insights_rounded, l10n.navRelatorios, AppColors.accent, () => const RelatoriosPage()),
      if (p.canView('Os')) (Icons.calendar_month_rounded, l10n.navAgenda, AppColors.os, () => const AgendaPage()),
      if (podeAdministrar(p)) (Icons.admin_panel_settings_rounded, l10n.navAdministracao, AppColors.clientes, () => const AdminPage()),
    ];
    final colunas = MediaQuery.sizeOf(context).width >= 700 ? 4 : 3;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.navMais)),
      body: modulos.isEmpty
          ? EmptyView(icon: Icons.lock_outline_rounded, title: l10n.emptyNadaPorAqui, message: l10n.emptySemAcessoModulos)
          : ListView(
              padding: Gaps.pageOf(context),
              children: [
                ContentWidth(
                  child: GridView.count(
                    crossAxisCount: colunas,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: Gaps.sm,
                    crossAxisSpacing: Gaps.sm,
                    children: [
                      for (final (icone, rotulo, cor, pagina) in modulos)
                        AppCard(
                          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => pagina())),
                          padding: const EdgeInsets.all(Gaps.md),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              IconBadge(icone, color: cor, size: 48),
                              const SizedBox(height: Gaps.sm),
                              Text(rotulo, style: context.text.titleSmall, textAlign: TextAlign.center, maxLines: 1, overflow: TextOverflow.ellipsis),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

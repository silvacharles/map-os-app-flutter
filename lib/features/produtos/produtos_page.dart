import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/app_state.dart';
import '../../core/widgets/ui.dart';
import '../../data/models/catalogo.dart';
import '../../data/repositories/cadastros_repository.dart';
import '../../l10n/app_localizations.dart';
import 'produto_detail_page.dart';
import 'produto_form_page.dart';

class ProdutosPage extends StatefulWidget {
  const ProdutosPage({super.key});

  @override
  State<ProdutosPage> createState() => _ProdutosPageState();
}

class _ProdutosPageState extends State<ProdutosPage> {
  late final PagedController<Produto> _ctrl = PagedController(
    fetch: (page, search) => context.read<ProdutosRepository>().list(page: page, search: search),
  )..refresh();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Future<void> _open(Widget page) async {
    final changed = await Navigator.push<bool>(context, MaterialPageRoute(builder: (_) => page));
    if (changed == true) _ctrl.refresh();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final canAdd = context.watch<AuthState>().permissions.canAdd('Produto');
    return Scaffold(
      appBar: AppBar(title: Text(l10n.navProdutos)),
      floatingActionButton: canAdd
          ? FloatingActionButton.extended(
              onPressed: () => _open(const ProdutoFormPage()),
              icon: const Icon(Icons.add_rounded),
              label: Text(l10n.actionNovo),
            )
          : null,
      body: PagedListView<Produto>(
        controller: _ctrl,
        header: Padding(
          padding: const EdgeInsets.fromLTRB(Gaps.lg, 0, Gaps.lg, Gaps.sm),
          child: ContentWidthScroll(
            child: SearchField(hint: l10n.produtoBuscarDescricao, onChanged: _ctrl.setSearch),
          ),
        ),
        empty: (searching) => EmptyView(
          icon: Icons.inventory_2_outlined,
          title: searching ? l10n.produtoNenhumEncontrado : l10n.produtoNenhumCadastrado,
          message: searching ? l10n.clienteTenteOutroTermo : null,
        ),
        itemBuilder: (context, p) => ProdutoTile(produto: p, onTap: () => _open(ProdutoDetailPage(produtoId: p.id))),
      ),
    );
  }
}

class ProdutoTile extends StatelessWidget {
  const ProdutoTile({super.key, required this.produto, required this.onTap});

  final Produto produto;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = produto;
    final stockColor = p.estoque <= 0
        ? AppColors.danger
        : p.estoqueBaixo
            ? AppColors.warning
            : AppColors.success;
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: Gaps.lg, vertical: Gaps.md),
      onTap: onTap,
      child: Row(
        children: [
          const IconBadge(Icons.inventory_2_outlined, color: AppColors.produtos),
          const SizedBox(width: Gaps.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(p.descricao, style: context.text.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Container(width: 6, height: 6, decoration: BoxDecoration(color: stockColor, shape: BoxShape.circle)),
                    const SizedBox(width: 6),
                    Text(AppLocalizations.of(context).produtoEmEstoque(Fmt.number(p.estoque), p.unidade.toLowerCase()), style: context.text.bodySmall),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: Gaps.sm),
          Text(Fmt.money(p.precoVenda), style: context.text.titleSmall),
        ],
      ),
    );
  }
}

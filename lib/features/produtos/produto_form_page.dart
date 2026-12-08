import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../core/utils/input_masks.dart';
import '../../core/widgets/ui.dart';
import '../../data/models/catalogo.dart';
import '../../data/repositories/cadastros_repository.dart';
import '../../l10n/app_localizations.dart';

class ProdutoFormPage extends StatefulWidget {
  const ProdutoFormPage({super.key, this.produto});

  final Produto? produto;

  @override
  State<ProdutoFormPage> createState() => _ProdutoFormPageState();
}

class _ProdutoFormPageState extends State<ProdutoFormPage> {
  static const _unidades = ['UNID', 'PC', 'CX', 'KG', 'G', 'L', 'ML', 'M', 'M²', 'M³', 'PAR', 'KIT', 'H'];

  final _form = GlobalKey<FormState>();
  late final Produto? _p = widget.produto;
  late final _descricao = TextEditingController(text: _p?.descricao);
  late final _codigo = TextEditingController(text: _p?.codDeBarra);
  late final _compra = TextEditingController(text: MoneyMask.format(_p?.precoCompra ?? 0));
  late final _venda = TextEditingController(text: MoneyMask.format(_p?.precoVenda ?? 0));
  late final _estoque = TextEditingController(text: _p == null ? '' : Fmt.number(_p.estoque));
  late final _minimo = TextEditingController(text: _p == null ? '' : Fmt.number(_p.estoqueMinimo));
  late String _unidade = _p?.unidade ?? 'UNID';
  bool _saving = false;

  @override
  void dispose() {
    for (final c in [_descricao, _codigo, _compra, _venda, _estoque, _minimo]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    if (!_form.currentState!.validate()) return;
    setState(() => _saving = true);
    final produto = Produto(
      id: _p?.id ?? 0,
      descricao: _descricao.text.trim(),
      codDeBarra: _codigo.text.trim(),
      unidade: _unidade,
      precoCompra: Fmt.parseMoney(_compra.text),
      precoVenda: Fmt.parseMoney(_venda.text),
      estoque: asDouble(_estoque.text),
      estoqueMinimo: asDouble(_minimo.text),
    );
    final repo = context.read<ProdutosRepository>();
    try {
      _p == null ? await repo.create(produto) : await repo.update(produto);
      if (!mounted) return;
      Toast.success(context, _p == null ? l10n.formProdutoCadastrado : l10n.formProdutoAtualizado);
      Navigator.pop(context, true);
    } catch (e) {
      if (mounted) Toast.error(context, e);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final units = {..._unidades, _unidade}.toList();
    return Scaffold(
      appBar: AppBar(title: Text(_p == null ? l10n.produtoNovo : l10n.produtoEditar)),
      bottomNavigationBar: BottomActionBar(
        child: LoadingButton(label: l10n.actionSalvar, icon: Icons.check_rounded, loading: _saving, onPressed: _save),
      ),
      body: Form(
        key: _form,
        child: ListView(
          padding: Gaps.pageOf(context),
          children: [
            ContentWidth(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  FormSection(
                    title: l10n.commonProduto,
                    icon: Icons.inventory_2_outlined,
                    children: [
                      AppTextField(
                        controller: _descricao,
                        label: l10n.commonDescricao,
                        icon: Icons.label_outline_rounded,
                        textCapitalization: TextCapitalization.sentences,
                        validator: (v) => Validators.required(v, l10n.erroCampoObrigatorio(l10n.commonDescricao)),
                      ),
                      AppTextField(controller: _codigo, label: l10n.produtoCodigoBarras, icon: Icons.qr_code_2_rounded),
                      DropdownButtonFormField<String>(
                        initialValue: _unidade,
                        decoration: InputDecoration(labelText: l10n.produtoUnidade, prefixIcon: const Icon(Icons.straighten_rounded)),
                        items: [for (final u in units) DropdownMenuItem(value: u, child: Text(u))],
                        onChanged: (v) => setState(() => _unidade = v ?? 'UNID'),
                      ),
                    ],
                  ),
                  const SizedBox(height: Gaps.md),
                  FormSection(
                    title: l10n.produtoPrecos,
                    icon: Icons.payments_outlined,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: AppTextField(
                              controller: _compra,
                              label: l10n.commonCusto,
                              keyboardType: TextInputType.number,
                              inputFormatters: [MoneyMask()],
                            ),
                          ),
                          const SizedBox(width: Gaps.md),
                          Expanded(
                            child: AppTextField(
                              controller: _venda,
                              label: l10n.produtoPrecoVenda,
                              keyboardType: TextInputType.number,
                              inputFormatters: [MoneyMask()],
                              validator: (v) => Fmt.parseMoney(v ?? '') <= 0 ? l10n.formInformePreco : null,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: Gaps.md),
                  FormSection(
                    title: l10n.commonEstoque,
                    icon: Icons.warehouse_outlined,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: AppTextField(
                              controller: _estoque,
                              label: l10n.commonEstoqueAtual,
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
                              validator: (v) => Validators.required(v, l10n.erroCampoObrigatorio(l10n.commonEstoque)),
                            ),
                          ),
                          const SizedBox(width: Gaps.md),
                          Expanded(
                            child: AppTextField(
                              controller: _minimo,
                              label: l10n.commonMinimo,
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
                              textInputAction: TextInputAction.done,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

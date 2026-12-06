import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/network/api_exception.dart';
import '../../core/widgets/ui.dart';
import '../../data/models/admin.dart';
import '../../data/models/conta.dart';
import '../../data/repositories/admin_repository.dart';
import '../../l10n/app_localizations.dart';
import 'comum.dart';

class UsuariosPage extends StatefulWidget {
  const UsuariosPage({super.key});

  @override
  State<UsuariosPage> createState() => _UsuariosPageState();
}

class _UsuariosPageState extends State<UsuariosPage> {
  String? _situacao;
  late final PagedController<Usuario> _ctrl = PagedController(
    fetch: (page, search) => context.read<AdminRepository>().usuarios(page: page, search: search, situacao: _situacao),
  )..refresh();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Future<void> _abrir([Usuario? u]) async {
    final salvou = await Navigator.push<bool>(context, MaterialPageRoute(builder: (_) => UsuarioFormPage(id: u?.id)));
    if (salvou == true) _ctrl.refresh();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.adminUsuarios)),
      floatingActionButton: FloatingActionButton.extended(onPressed: _abrir, icon: const Icon(Icons.person_add_alt_rounded), label: Text(l10n.commonNovo)),
        body: PagedListView<Usuario>(
          controller: _ctrl,
          header: Padding(
            padding: const EdgeInsets.fromLTRB(Gaps.lg, 0, Gaps.lg, Gaps.sm),
            child: ContentWidthScroll(
              child: Column(
                children: [
                  SearchField(hint: l10n.adminBuscarUsuario, onChanged: _ctrl.setSearch),
                  const SizedBox(height: Gaps.sm),
                  Row(
                    children: [
                      for (final (valor, rotulo) in [(null, l10n.filtroTodos), ('ativo', l10n.adminAtivos), ('inativo', l10n.adminInativos)])
                        Padding(
                          padding: const EdgeInsets.only(right: Gaps.sm),
                          child: ChoiceChip(
                            label: Text(rotulo),
                            selected: _situacao == valor,
                            onSelected: (_) {
                              setState(() => _situacao = valor);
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
          empty: (buscando) => EmptyView(icon: Icons.group_outlined, title: l10n.emptyNenhumUsuario),
          itemBuilder: (context, u) => AppCard(
            onTap: () => _abrir(u),
            padding: const EdgeInsets.all(Gaps.lg),
            child: Row(
              children: [
                InitialsAvatar(u.nome, size: 44, imageUrl: u.fotoUrl),
                const SizedBox(width: Gaps.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(u.nome, style: context.text.titleSmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                      Text(u.email, maxLines: 1, overflow: TextOverflow.ellipsis),
                      Text([u.grupo, if (u.doisFatoresAtivo) l10n.admin2faAtivo].where((s) => s.isNotEmpty).join(' · '), style: context.text.bodySmall),
                    ],
                  ),
                ),
                if (!u.ativo) Text(l10n.adminInativo, style: context.text.labelSmall?.copyWith(color: AppColors.danger, fontWeight: FontWeight.w700)),
              ],
            ),
          ),
        ),
    );
  }
}

class UsuarioFormPage extends StatefulWidget {
  const UsuarioFormPage({super.key, this.id});

  final int? id;

  @override
  State<UsuarioFormPage> createState() => _UsuarioFormPageState();
}

class _UsuarioFormPageState extends State<UsuarioFormPage> {
  final _nome = TextEditingController();
  final _email = TextEditingController();
  final _cpf = TextEditingController();
  final _rg = TextEditingController();
  final _telefone = TextEditingController();
  final _celular = TextEditingController();
  final _senha = TextEditingController();
  ControlesDeEndereco _endereco = ControlesDeEndereco(const {});
  int? _grupoId;
  bool _ativo = true;
  DateTime? _expiracao;
  Usuario? _usuario;
  List<GrupoDePermissao> _grupos = const [];
  bool _carregando = true;
  Object? _erroAoCarregar;
  bool _salvando = false;
  Map<String, String> _erros = const {};

  @override
  void initState() {
    super.initState();
    _carregar();
  }

  Future<void> _carregar() async {
    setState(() {
      _carregando = true;
      _erroAoCarregar = null;
    });
    try {
      final repo = context.read<AdminRepository>();
      final grupos = await repo.grupos();
      final u = widget.id == null ? null : await repo.usuario(widget.id!);
      if (!mounted) return;
      setState(() {
        _grupos = grupos;
        _usuario = u;
        if (u != null) {
          _nome.text = u.nome;
          _email.text = u.email;
          _cpf.text = u.cpf;
          _rg.text = u.rg;
          _telefone.text = u.telefone;
          _celular.text = u.celular;
          _grupoId = u.grupoId;
          _ativo = u.ativo;
          _expiracao = u.dataExpiracao;
          _endereco.dispose();
          _endereco = ControlesDeEndereco(u.endereco);
        }
        _carregando = false;
      });
    } catch (e) {
      if (mounted) {
        setState(() {
          _erroAoCarregar = e;
          _carregando = false;
        });
      }
    }
  }

  @override
  void dispose() {
    for (final c in [_nome, _email, _cpf, _rg, _telefone, _celular, _senha]) {
      c.dispose();
    }
    _endereco.dispose();
    super.dispose();
  }

  Future<void> _salvar() async {
    if (_grupoId == null) {
      setState(() => _erros = {'grupo_id': AppLocalizations.of(context).adminEscolhaGrupo});
      return;
    }
    setState(() {
      _salvando = true;
      _erros = const {};
    });
    final dados = {
      'nome': _nome.text.trim(),
      'email': _email.text.trim(),
      'cpf': _cpf.text.trim(),
      'rg': _rg.text.trim(),
      'telefone': _telefone.text.trim(),
      'celular': _celular.text.trim(),
      if (_senha.text.isNotEmpty) 'senha': _senha.text,
      'grupo_id': _grupoId,
      'ativo': _ativo,
      'data_expiracao': _expiracao == null ? null : Fmt.apiDate(_expiracao!),
      'endereco': _endereco.valores,
    };
    try {
      await context.read<AdminRepository>().salvarUsuario(widget.id, dados);
      if (!mounted) return;
      Toast.success(context, AppLocalizations.of(context).adminUsuarioSalvo);
      Navigator.pop(context, true);
    } on ApiException catch (e) {
      if (mounted) setState(() => _erros = e.erros);
      if (mounted && e.erros.isEmpty) Toast.error(context, e);
    } finally {
      if (mounted) setState(() => _salvando = false);
    }
  }

  Future<void> _acao(String acao) async {
    final repo = context.read<AdminRepository>();
    final l10n = AppLocalizations.of(context);
    final u = _usuario!;
    if (acao == '2fa') {
      final ok = await confirmDialog(context, title: l10n.dialogRedefinir2fa, message: l10n.adminRedefinir2faMsg(u.nome), confirmLabel: l10n.adminRedefinir);
      if (ok && mounted && await runAction(context, () => repo.redefinirDoisFatores(u.id), success: l10n.admin2faRedefinido)) await _carregar();
    } else {
      final ok = await confirmDialog(context, title: l10n.dialogExcluirUsuario(u.nome), message: l10n.adminExcluirUsuarioMsg, confirmLabel: l10n.actionExcluir, destructive: true);
      if (ok && mounted && await runAction(context, () => repo.excluirUsuario(u.id), success: l10n.adminUsuarioExcluido) && mounted) Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final novo = widget.id == null;
    return Scaffold(
      appBar: AppBar(
        title: Text(novo ? l10n.adminNovoUsuario : l10n.adminEditarUsuario),
        actions: [
          if (_usuario != null)
            PopupMenuButton<String>(
              onSelected: _acao,
              itemBuilder: (_) => [
                if (_usuario!.doisFatoresAtivo) PopupMenuItem(value: '2fa', child: Text(l10n.adminRedefinir2faMenu)),
                PopupMenuItem(value: 'excluir', child: Text(l10n.actionExcluir)),
              ],
            ),
        ],
      ),
      bottomNavigationBar: _carregando || _erroAoCarregar != null ? null : BottomActionBar(child: LoadingButton(label: l10n.actionSalvar, icon: Icons.check_rounded, loading: _salvando, onPressed: _salvar)),
      body: _carregando
          ? const SkeletonList()
          : _erroAoCarregar != null
              ? ErrorView(error: _erroAoCarregar!, onRetry: _carregar)
              : ListView(
                  padding: Gaps.pageOf(context),
                  children: [
                    ContentWidth(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          campoDeTexto(_nome, l10n.commonNome, _erros, 'nome'),
                          campoDeTexto(_email, l10n.commonEmail, _erros, 'email', teclado: TextInputType.emailAddress),
                          Row(
                            children: [
                              Expanded(child: campoDeTexto(_cpf, l10n.commonCpf, _erros, 'cpf', teclado: TextInputType.number)),
                              const SizedBox(width: Gaps.md),
                              Expanded(child: campoDeTexto(_rg, l10n.commonRg, _erros, 'rg')),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(child: campoDeTexto(_telefone, l10n.commonTelefone, _erros, 'telefone', teclado: TextInputType.phone)),
                              const SizedBox(width: Gaps.md),
                              Expanded(child: campoDeTexto(_celular, l10n.commonCelular, _erros, 'celular', teclado: TextInputType.phone)),
                            ],
                          ),
                          campoDeTexto(_senha, novo ? l10n.commonSenha : l10n.adminNovaSenhaOpcional, _erros, 'senha', senha: true, ajuda: novo ? l10n.adminSenhaMin8 : l10n.adminDeixeEmBranco),
                          DropdownButtonFormField<int>(
                            initialValue: _grupos.any((g) => g.id == _grupoId) ? _grupoId : null,
                            decoration: InputDecoration(labelText: l10n.adminGrupoPermissao, errorText: _erros['grupo_id']),
                            items: [for (final g in _grupos) DropdownMenuItem(value: g.id, child: Text(g.ativo ? g.nome : l10n.adminGrupoInativo(g.nome)))],
                            onChanged: (v) => setState(() => _grupoId = v),
                          ),
                          SwitchListTile(contentPadding: EdgeInsets.zero, title: Text(l10n.commonAtivo), subtitle: Text(l10n.adminAtivoDesc), value: _ativo, onChanged: (v) => setState(() => _ativo = v)),
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: const Icon(Icons.event_busy_outlined),
                            title: Text(l10n.adminAcessoExpira),
                            subtitle: Text(_expiracao == null ? l10n.adminNaoExpira : Fmt.date(_expiracao), style: _erros['data_expiracao'] == null ? null : TextStyle(color: context.colors.error)),
                            trailing: _expiracao == null ? const Icon(Icons.edit_calendar_outlined) : IconButton(tooltip: l10n.adminNaoExpira, icon: const Icon(Icons.close_rounded), onPressed: () => setState(() => _expiracao = null)),
                            onTap: () async {
                              final d = await showDatePicker(context: context, firstDate: DateTime.now(), lastDate: DateTime(2100), initialDate: _expiracao ?? DateTime.now().add(const Duration(days: 30)));
                              if (d != null) setState(() => _expiracao = d);
                            },
                          ),
                          SectionHeader(l10n.commonEndereco),
                          CamposDeEndereco(endereco: _endereco, erros: _erros),
                        ],
                      ),
                    ),
                  ],
              ),
    );
  }
}

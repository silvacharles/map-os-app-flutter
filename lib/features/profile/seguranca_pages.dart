import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../app/app_state.dart';
import '../../core/network/api_exception.dart';
import '../../core/utils/input_masks.dart';
import '../../core/widgets/ui.dart';
import '../../data/models/conta.dart';
import '../../data/repositories/cadastros_repository.dart';
import '../../l10n/app_localizations.dart';

class TrocarSenhaPage extends StatefulWidget {
  const TrocarSenhaPage({super.key});

  @override
  State<TrocarSenhaPage> createState() => _TrocarSenhaPageState();
}

class _TrocarSenhaPageState extends State<TrocarSenhaPage> {
  final _form = GlobalKey<FormState>();
  final _atual = TextEditingController();
  final _nova = TextEditingController();
  final _confirmacao = TextEditingController();
  bool _salvando = false;
  Map<String, String> _erros = const {};

  @override
  void dispose() {
    for (final c in [_atual, _nova, _confirmacao]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _salvar() async {
    if (!_form.currentState!.validate()) return;
    setState(() {
      _salvando = true;
      _erros = const {};
    });
    try {
      await context.read<ContaRepository>().trocarSenha(_atual.text, _nova.text);
      if (!mounted) return;
      Toast.success(context, AppLocalizations.of(context).adminSenhaAlterada);
      Navigator.pop(context);
    } on ApiException catch (e) {
      if (mounted) setState(() => _erros = e.erros);
      if (mounted && e.erros.isEmpty) Toast.error(context, e);
    } finally {
      if (mounted) setState(() => _salvando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.perfilTrocarSenha)),
      bottomNavigationBar: BottomActionBar(child: LoadingButton(label: l10n.actionSalvar, icon: Icons.check_rounded, loading: _salvando, onPressed: _salvar)),
      body: Form(
        key: _form,
        child: ListView(
          padding: Gaps.pageOf(context),
          children: [
            ContentWidth(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AppTextField(controller: _atual, label: l10n.commonSenhaAtual, icon: Icons.lock_outline_rounded, obscure: true, validator: (v) => Validators.required(v, l10n.erroCampoObrigatorio(l10n.commonSenhaAtual))),
                  if (_erros['senha_atual'] != null) _erro(_erros['senha_atual']!),
                  const SizedBox(height: Gaps.md),
                  AppTextField(
                    controller: _nova,
                    label: l10n.adminNovaSenha,
                    icon: Icons.password_rounded,
                    obscure: true,
                    validator: (v) => (v ?? '').length < 8 ? l10n.adminSenhaUse8 : null,
                  ),
                  if (_erros['nova_senha'] != null) _erro(_erros['nova_senha']!),
                  const SizedBox(height: Gaps.md),
                  AppTextField(
                    controller: _confirmacao,
                    label: l10n.adminRepitaSenha,
                    icon: Icons.password_rounded,
                    obscure: true,
                    validator: (v) => v != _nova.text ? l10n.adminSenhasNaoConferem : null,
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

Widget _erro(String texto) => Padding(
      padding: const EdgeInsets.only(top: Gaps.xs),
      child: Text(texto, style: const TextStyle(color: AppColors.danger)),
    );

Future<String?> pedirSenha(BuildContext context, {required String titulo, String? mensagem}) async {
  final l10n = AppLocalizations.of(context);
  final controle = TextEditingController();
  final senha = await showDialog<String>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(titulo),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (mensagem != null) ...[Text(mensagem), const SizedBox(height: Gaps.md)],
          TextField(controller: controle, autofocus: true, obscureText: true, decoration: InputDecoration(labelText: l10n.commonSuaSenha)),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.commonCancelar)),
        FilledButton(onPressed: () => Navigator.pop(context, controle.text), child: Text(l10n.commonConfirmar)),
      ],
    ),
  );
  controle.dispose();
  return (senha ?? '').isEmpty ? null : senha;
}

Future<void> mostrarCodigosDeRecuperacao(BuildContext context, List<String> codigos) {
  final l10n = AppLocalizations.of(context);
  return showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (context) => AlertDialog(
      title: Text(l10n.perfilCodigosRecuperacao),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.perfilAvisoCodigos),
          const SizedBox(height: Gaps.md),
          SelectableText(codigos.join('\n'), style: const TextStyle(fontFamily: 'monospace', fontSize: 16)),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Clipboard.setData(ClipboardData(text: codigos.join('\n'))),
          child: Text(l10n.commonCopiar),
        ),
        FilledButton(onPressed: () => Navigator.pop(context), child: Text(l10n.adminGuardei)),
      ],
    ),
  );
}

class DoisFatoresPage extends StatefulWidget {
  const DoisFatoresPage({super.key});

  @override
  State<DoisFatoresPage> createState() => _DoisFatoresPageState();
}

class _DoisFatoresPageState extends State<DoisFatoresPage> {
  late Future<Conta> _conta = context.read<ContaRepository>().conta();
  Map<String, dynamic>? _configuracao;
  final _codigo = TextEditingController();
  bool _salvando = false;

  void _recarregar() => setState(() => _conta = context.read<ContaRepository>().conta());

  @override
  void dispose() {
    _codigo.dispose();
    super.dispose();
  }

  Future<void> _comecar() async {
    try {
      final c = await context.read<ContaRepository>().configurarDoisFatores();
      if (mounted) setState(() => _configuracao = c);
    } catch (e) {
      if (mounted) Toast.error(context, e);
    }
  }

  Future<void> _ativar() async {
    final senha = await pedirSenha(context, titulo: AppLocalizations.of(context).adminConfirmeSenha);
    if (senha == null || !mounted) return;
    setState(() => _salvando = true);
    try {
      final codigos = await context.read<ContaRepository>().ativarDoisFatores(
            configuracao: _configuracao!['configuracao'] as String,
            codigo: _codigo.text.trim(),
            senha: senha,
          );
      if (!mounted) return;
      context.read<AuthState>().doisFatoresAtivado();
      await mostrarCodigosDeRecuperacao(context, codigos);
      if (!mounted) return;
      setState(() => _configuracao = null);
      _recarregar();
    } catch (e) {
      if (mounted) Toast.error(context, friendlyError(e));
    } finally {
      if (mounted) setState(() => _salvando = false);
    }
  }

  Future<void> _novosCodigos() async {
    final senha = await pedirSenha(context, titulo: AppLocalizations.of(context).perfilGerarNovosCodigos, mensagem: AppLocalizations.of(context).adminCodigosAnterioresInvalidos);
    if (senha == null || !mounted) return;
    try {
      final codigos = await context.read<ContaRepository>().novosCodigos(senha);
      if (mounted) await mostrarCodigosDeRecuperacao(context, codigos);
      _recarregar();
    } catch (e) {
      if (mounted) Toast.error(context, friendlyError(e));
    }
  }

  Future<void> _desativar() async {
    final senha = await pedirSenha(context, titulo: AppLocalizations.of(context).dialogDesativar2fa);
    if (senha == null || !mounted) return;
    final ok = await runAction(context, () => context.read<ContaRepository>().desativarDoisFatores(senha), success: AppLocalizations.of(context).admin2faDesativadaMsg);
    if (ok) _recarregar();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context).common2fa)),
      body: AsyncView<Conta>(
        future: _conta,
        onRetry: _recarregar,
        builder: (context, conta) => ListView(
          padding: Gaps.pageOf(context),
          children: [
            ContentWidth(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: conta.doisFatoresAtivo ? _ativo(conta) : _inativo(conta),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _ativo(Conta conta) {
    final l10n = AppLocalizations.of(context);
    return [
      const Icon(Icons.verified_user_rounded, size: 56, color: AppColors.success),
      const SizedBox(height: Gaps.md),
      Text(l10n.perfil2faAtiva, style: context.text.headlineSmall, textAlign: TextAlign.center),
      Text(l10n.adminCodigosRestantes(conta.codigosRestantes), textAlign: TextAlign.center),
      const SizedBox(height: Gaps.xl),
      OutlinedButton.icon(onPressed: _novosCodigos, icon: const Icon(Icons.refresh_rounded), label: Text(l10n.perfilGerarNovosCodigos)),
      const SizedBox(height: Gaps.md),
      if (conta.doisFatoresExigido)
        Text(l10n.adminGrupoExige2fa, style: context.text.bodySmall, textAlign: TextAlign.center)
      else
        TextButton.icon(
          onPressed: _desativar,
          icon: const Icon(Icons.no_encryption_outlined, color: AppColors.danger),
          label: Text(l10n.adminDesativar, style: const TextStyle(color: AppColors.danger)),
        ),
    ];
  }

  List<Widget> _inativo(Conta conta) {
    final l10n = AppLocalizations.of(context);
    final c = _configuracao;
    if (c == null) {
      return [
        const Icon(Icons.shield_outlined, size: 56),
        const SizedBox(height: Gaps.md),
        Text(conta.doisFatoresExigido ? l10n.perfilGrupoExige2fa : l10n.perfilProtejaConta, style: context.text.titleLarge, textAlign: TextAlign.center),
        const SizedBox(height: Gaps.sm),
        Text(l10n.perfilAviso2fa, textAlign: TextAlign.center),
        const SizedBox(height: Gaps.xl),
        FilledButton.icon(onPressed: _comecar, icon: const Icon(Icons.qr_code_rounded), label: Text(l10n.adminConfigurar)),
      ];
    }
    final qr = Uri.tryParse(c['qr_code'] as String? ?? '')?.data?.contentAsBytes();
    return [
      Text(l10n.perfilPasso1),
      const SizedBox(height: Gaps.md),
      if (qr != null)
        Center(
          child: Container(
            padding: const EdgeInsets.all(Gaps.md),
            color: Colors.white,
            child: Image.memory(qr, width: 200, height: 200),
          ),
        ),
      const SizedBox(height: Gaps.sm),
      Center(child: SelectableText(c['segredo'] as String? ?? '', style: const TextStyle(fontFamily: 'monospace'))),
      const SizedBox(height: Gaps.xl),
      Text(l10n.perfilPasso2),
      const SizedBox(height: Gaps.md),
      AppTextField(controller: _codigo, label: l10n.adminCodigo6, icon: Icons.pin_outlined, keyboardType: TextInputType.number),
      const SizedBox(height: Gaps.xl),
      LoadingButton(label: l10n.adminAtivar, icon: Icons.check_rounded, loading: _salvando, onPressed: _ativar),
    ];
  }
}

class SessoesPage extends StatefulWidget {
  const SessoesPage({super.key});

  @override
  State<SessoesPage> createState() => _SessoesPageState();
}

class _SessoesPageState extends State<SessoesPage> {
  late Future<List<Sessao>> _sessoes = context.read<ContaRepository>().sessoes();

  void _recarregar() => setState(() => _sessoes = context.read<ContaRepository>().sessoes());

  Future<void> _encerrar(Sessao s) async {
    final ok = await runAction(context, () => context.read<ContaRepository>().encerrarSessao(s.id), success: AppLocalizations.of(context).sessaoEncerrada);
    if (ok) _recarregar();
  }

  Future<void> _encerrarOutras() async {
    final l10n = AppLocalizations.of(context);
    final confirmou = await confirmDialog(context, title: l10n.dialogEncerrarOutrasSessoes, message: l10n.perfilAvisoEncerrarSessoes, confirmLabel: l10n.actionEncerrar);
    if (!confirmou || !mounted) return;
    final ok = await runAction(context, () => context.read<ContaRepository>().encerrarOutrasSessoes(), success: l10n.adminOutrasSessoesEncerradas);
    if (ok) _recarregar();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.perfilSessoesAtivas)),
      body: AsyncView<List<Sessao>>(
        future: _sessoes,
        onRetry: _recarregar,
        builder: (context, sessoes) => ListView(
          padding: Gaps.pageOf(context),
          children: [
            ContentWidth(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AppCard(
                    padding: EdgeInsets.zero,
                    child: Column(
                      children: [
                        for (final s in sessoes)
                          ListTile(
                            leading: Icon(s.atual ? Icons.smartphone_rounded : Icons.devices_other_outlined),
                            title: Text(s.rotulo, maxLines: 1, overflow: TextOverflow.ellipsis),
                            subtitle: Text([if (s.atual) l10n.sessaoEsteAparelho, l10n.sessaoUltimoUso(Fmt.dateTime(s.ultimoUso)), if (s.ip.isNotEmpty) s.ip].join(' · ')),
                            trailing: s.atual ? null : IconButton(tooltip: l10n.actionEncerrar, icon: const Icon(Icons.logout_rounded), onPressed: () => _encerrar(s)),
                          ),
                      ],
                    ),
                  ),
                  if (sessoes.length > 1) ...[
                    const SizedBox(height: Gaps.lg),
                    OutlinedButton.icon(onPressed: _encerrarOutras, icon: const Icon(Icons.phonelink_erase_rounded), label: Text(l10n.adminEncerrarTodasOutras)),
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

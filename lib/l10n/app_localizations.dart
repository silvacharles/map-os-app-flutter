import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('pt'),
    Locale('ru'),
  ];

  /// Nome do aplicativo exibido no título da janela
  ///
  /// In pt, this message translates to:
  /// **'RootSys Mobile'**
  String get appTitle;

  /// Item de navegação: Início
  ///
  /// In pt, this message translates to:
  /// **'Início'**
  String get navInicio;

  /// Item de navegação: Ordens de serviço
  ///
  /// In pt, this message translates to:
  /// **'Ordens'**
  String get navOrdens;

  /// Item de navegação: Clientes
  ///
  /// In pt, this message translates to:
  /// **'Clientes'**
  String get navClientes;

  /// Item de navegação: Produtos
  ///
  /// In pt, this message translates to:
  /// **'Produtos'**
  String get navProdutos;

  /// Item de navegação: Mais módulos
  ///
  /// In pt, this message translates to:
  /// **'Mais'**
  String get navMais;

  /// Módulo: Vendas
  ///
  /// In pt, this message translates to:
  /// **'Vendas'**
  String get navVendas;

  /// Módulo: Financeiro
  ///
  /// In pt, this message translates to:
  /// **'Financeiro'**
  String get navFinanceiro;

  /// Módulo: Cobranças
  ///
  /// In pt, this message translates to:
  /// **'Cobranças'**
  String get navCobrancas;

  /// Módulo: Serviços
  ///
  /// In pt, this message translates to:
  /// **'Serviços'**
  String get navServicos;

  /// Módulo: Garantias
  ///
  /// In pt, this message translates to:
  /// **'Garantias'**
  String get navGarantias;

  /// Módulo: Arquivos
  ///
  /// In pt, this message translates to:
  /// **'Arquivos'**
  String get navArquivos;

  /// Módulo: Relatórios
  ///
  /// In pt, this message translates to:
  /// **'Relatórios'**
  String get navRelatorios;

  /// Módulo: Agenda
  ///
  /// In pt, this message translates to:
  /// **'Agenda'**
  String get navAgenda;

  /// Módulo: Administração
  ///
  /// In pt, this message translates to:
  /// **'Administração'**
  String get navAdministracao;

  /// Botão de ação: salvar
  ///
  /// In pt, this message translates to:
  /// **'Salvar'**
  String get actionSalvar;

  /// Botão de ação: cancelar
  ///
  /// In pt, this message translates to:
  /// **'Cancelar'**
  String get actionCancelar;

  /// Botão de ação: excluir
  ///
  /// In pt, this message translates to:
  /// **'Excluir'**
  String get actionExcluir;

  /// Botão de ação: editar
  ///
  /// In pt, this message translates to:
  /// **'Editar'**
  String get actionEditar;

  /// Botão de ação: novo
  ///
  /// In pt, this message translates to:
  /// **'Novo'**
  String get actionNovo;

  /// Botão de ação: buscar
  ///
  /// In pt, this message translates to:
  /// **'Buscar'**
  String get actionBuscar;

  /// Botão de ação: confirmar
  ///
  /// In pt, this message translates to:
  /// **'Confirmar'**
  String get actionConfirmar;

  /// Botão de ação: fechar
  ///
  /// In pt, this message translates to:
  /// **'Fechar'**
  String get actionFechar;

  /// Botão de ação: voltar
  ///
  /// In pt, this message translates to:
  /// **'Voltar'**
  String get actionVoltar;

  /// Botão de ação: enviar
  ///
  /// In pt, this message translates to:
  /// **'Enviar'**
  String get actionEnviar;

  /// Botão de ação: copiar
  ///
  /// In pt, this message translates to:
  /// **'Copiar'**
  String get actionCopiar;

  /// Botão de ação: remover
  ///
  /// In pt, this message translates to:
  /// **'Remover'**
  String get actionRemover;

  /// Botão de ação: gerar
  ///
  /// In pt, this message translates to:
  /// **'Gerar'**
  String get actionGerar;

  /// Botão de ação: adicionar
  ///
  /// In pt, this message translates to:
  /// **'Adicionar'**
  String get actionAdicionar;

  /// Botão de ação: alterar
  ///
  /// In pt, this message translates to:
  /// **'Alterar'**
  String get actionAlterar;

  /// Botão de ação: renomear
  ///
  /// In pt, this message translates to:
  /// **'Renomear'**
  String get actionRenomear;

  /// Botão de ação: ajustar
  ///
  /// In pt, this message translates to:
  /// **'Ajustar'**
  String get actionAjustar;

  /// Botão de ação: configurar
  ///
  /// In pt, this message translates to:
  /// **'Configurar'**
  String get actionConfigurar;

  /// Botão de ação: trocar
  ///
  /// In pt, this message translates to:
  /// **'Trocar'**
  String get actionTrocar;

  /// Botão de ação: limpar
  ///
  /// In pt, this message translates to:
  /// **'Limpar'**
  String get actionLimpar;

  /// Botão de ação: exportar PDF
  ///
  /// In pt, this message translates to:
  /// **'Exportar PDF'**
  String get actionExportarPdf;

  /// Botão de ação: exportar planilha XLSX
  ///
  /// In pt, this message translates to:
  /// **'Exportar planilha (XLSX)'**
  String get actionExportarPlanilha;

  /// Botão de ação: faturar
  ///
  /// In pt, this message translates to:
  /// **'Faturar'**
  String get actionFaturar;

  /// Botão de ação: aplicar desconto
  ///
  /// In pt, this message translates to:
  /// **'Aplicar desconto'**
  String get actionAplicarDesconto;

  /// Botão de ação: ajustar estoque
  ///
  /// In pt, this message translates to:
  /// **'Ajustar estoque'**
  String get actionAjustarEstoque;

  /// Botão de login
  ///
  /// In pt, this message translates to:
  /// **'Entrar'**
  String get authEntrar;

  /// Campo de e-mail
  ///
  /// In pt, this message translates to:
  /// **'E-mail'**
  String get authEmail;

  /// Campo de senha
  ///
  /// In pt, this message translates to:
  /// **'Senha'**
  String get authSenha;

  /// Campo de código de verificação
  ///
  /// In pt, this message translates to:
  /// **'Código'**
  String get authCodigo;

  /// Descrição do campo de código de 6 dígitos
  ///
  /// In pt, this message translates to:
  /// **'Código de 6 dígitos'**
  String get authCodigoSeisDigitos;

  /// Tooltip do botão mostrar senha
  ///
  /// In pt, this message translates to:
  /// **'Mostrar senha'**
  String get authMostrarSenha;

  /// Tooltip do botão ocultar senha
  ///
  /// In pt, this message translates to:
  /// **'Ocultar senha'**
  String get authOcultarSenha;

  /// Título do desafio de segundo fator
  ///
  /// In pt, this message translates to:
  /// **'Verificação em duas etapas'**
  String get authVerificacaoDuasEtapas;

  /// Descrição do desafio de segundo fator
  ///
  /// In pt, this message translates to:
  /// **'Digite o código de 6 dígitos do aplicativo autenticador ou um código de recuperação.'**
  String get authVerificacaoDuasEtapasDescricao;

  /// Subtítulo da tela de login para clientes
  ///
  /// In pt, this message translates to:
  /// **'Acompanhe suas OS, compras e cobranças.'**
  String get authSubtituloCliente;

  /// Subtítulo da tela de login para assistência
  ///
  /// In pt, this message translates to:
  /// **'Acesse sua conta do MAP-OS para continuar.'**
  String get authSubtituloAssistencia;

  /// Texto quando o servidor não está configurado
  ///
  /// In pt, this message translates to:
  /// **'Toque para configurar'**
  String get authServidorVazio;

  /// Rótulo de servidor na rede local
  ///
  /// In pt, this message translates to:
  /// **'rede local'**
  String get authRedeLocal;

  /// Rótulo de servidor hospedado
  ///
  /// In pt, this message translates to:
  /// **'hospedado'**
  String get authHospedado;

  /// Tipo de conta: cliente
  ///
  /// In pt, this message translates to:
  /// **'Cliente'**
  String get authTipoCliente;

  /// Tipo de conta: assistência
  ///
  /// In pt, this message translates to:
  /// **'Assistência'**
  String get authTipoAssistencia;

  /// Rótulo genérico para conta do usuário
  ///
  /// In pt, this message translates to:
  /// **'Minha conta'**
  String get authMinhaConta;

  /// Rótulo para perfil e ajustes
  ///
  /// In pt, this message translates to:
  /// **'Perfil e ajustes'**
  String get authPerfilEAjustes;

  /// Título do painel de marca na tela de login
  ///
  /// In pt, this message translates to:
  /// **'Suas ordens de serviço,\nonde você estiver.'**
  String get brandHeadline;

  /// No description provided for @brandSubtitle.
  ///
  /// In pt, this message translates to:
  /// **'Clientes, produtos, serviços e OS sincronizados com o seu MAP-OS.'**
  String get brandSubtitle;

  /// Título do slide 1 do onboarding
  ///
  /// In pt, this message translates to:
  /// **'Bem-vindo ao\nMAP-OS Mobile'**
  String get onboardingTitulo1;

  /// Texto do slide 1 do onboarding
  ///
  /// In pt, this message translates to:
  /// **'Seu sistema de ordens de serviço no bolso, sincronizado com o MAP-OS da sua empresa.'**
  String get onboardingTexto1;

  /// Título do slide 2 do onboarding
  ///
  /// In pt, this message translates to:
  /// **'Ordens de serviço\nna palma da mão'**
  String get onboardingTitulo2;

  /// Texto do slide 2 do onboarding
  ///
  /// In pt, this message translates to:
  /// **'Abra, acompanhe e atualize OS em campo: status, produtos, serviços, anotações e fotos.'**
  String get onboardingTexto2;

  /// Título do slide 3 do onboarding
  ///
  /// In pt, this message translates to:
  /// **'Clientes, estoque\ne agenda'**
  String get onboardingTitulo3;

  /// Texto do slide 3 do onboarding
  ///
  /// In pt, this message translates to:
  /// **'Ligue ou chame no WhatsApp com um toque, consulte produtos e serviços e veja sua agenda.'**
  String get onboardingTexto3;

  /// Título do slide 4 do onboarding
  ///
  /// In pt, this message translates to:
  /// **'Direto no\nseu servidor'**
  String get onboardingTitulo4;

  /// Texto do slide 4 do onboarding
  ///
  /// In pt, this message translates to:
  /// **'O app conversa só com o seu MAP-OS, sem intermediários. E o que você já abriu continua disponível sem internet.'**
  String get onboardingTexto4;

  /// Rótulo: hoje
  ///
  /// In pt, this message translates to:
  /// **'Hoje'**
  String get commonHoje;

  /// Rótulo: total
  ///
  /// In pt, this message translates to:
  /// **'Total'**
  String get commonTotal;

  /// Rótulo: desconto
  ///
  /// In pt, this message translates to:
  /// **'Desconto'**
  String get commonDesconto;

  /// Rótulo: estoque
  ///
  /// In pt, this message translates to:
  /// **'Estoque'**
  String get commonEstoque;

  /// Campo: nome
  ///
  /// In pt, this message translates to:
  /// **'Nome'**
  String get commonNome;

  /// Campo: data
  ///
  /// In pt, this message translates to:
  /// **'Data'**
  String get commonData;

  /// Campo: preço
  ///
  /// In pt, this message translates to:
  /// **'Preço'**
  String get commonPreco;

  /// Campo: quantidade
  ///
  /// In pt, this message translates to:
  /// **'Quantidade'**
  String get commonQuantidade;

  /// Campo: descrição
  ///
  /// In pt, this message translates to:
  /// **'Descrição'**
  String get commonDescricao;

  /// Campo: observações
  ///
  /// In pt, this message translates to:
  /// **'Observações'**
  String get commonObservacoes;

  /// Campo: telefone
  ///
  /// In pt, this message translates to:
  /// **'Telefone'**
  String get commonTelefone;

  /// Campo: endereço
  ///
  /// In pt, this message translates to:
  /// **'Endereço'**
  String get commonEndereco;

  /// Campo: CEP
  ///
  /// In pt, this message translates to:
  /// **'CEP'**
  String get commonCep;

  /// Campo: cidade
  ///
  /// In pt, this message translates to:
  /// **'Cidade'**
  String get commonCidade;

  /// Campo: bairro
  ///
  /// In pt, this message translates to:
  /// **'Bairro'**
  String get commonBairro;

  /// Campo: rua
  ///
  /// In pt, this message translates to:
  /// **'Rua'**
  String get commonRua;

  /// Campo: UF
  ///
  /// In pt, this message translates to:
  /// **'UF'**
  String get commonUf;

  /// Campo: número
  ///
  /// In pt, this message translates to:
  /// **'Número'**
  String get commonNumero;

  /// Campo: complemento
  ///
  /// In pt, this message translates to:
  /// **'Complemento'**
  String get commonComplemento;

  /// Campo: CPF ou CNPJ
  ///
  /// In pt, this message translates to:
  /// **'CPF/CNPJ'**
  String get commonCpfCnpj;

  /// Campo: razão social
  ///
  /// In pt, this message translates to:
  /// **'Razão social'**
  String get commonRazaoSocial;

  /// Campo: contato
  ///
  /// In pt, this message translates to:
  /// **'Contato'**
  String get commonContato;

  /// Rótulo: cliente
  ///
  /// In pt, this message translates to:
  /// **'Cliente'**
  String get commonCliente;

  /// Rótulo: produto
  ///
  /// In pt, this message translates to:
  /// **'Produto'**
  String get commonProduto;

  /// Rótulo: serviço
  ///
  /// In pt, this message translates to:
  /// **'Serviço'**
  String get commonServico;

  /// Rótulo: técnico
  ///
  /// In pt, this message translates to:
  /// **'Técnico'**
  String get commonTecnico;

  /// Rótulo: técnico responsável
  ///
  /// In pt, this message translates to:
  /// **'Técnico responsável'**
  String get commonTecnicoResponsavel;

  /// Rótulo: vendedor
  ///
  /// In pt, this message translates to:
  /// **'Vendedor'**
  String get commonVendedor;

  /// Rótulo: responsável
  ///
  /// In pt, this message translates to:
  /// **'Responsável'**
  String get commonResponsavel;

  /// Rótulo: status
  ///
  /// In pt, this message translates to:
  /// **'Status'**
  String get commonStatus;

  /// Rótulo: valor
  ///
  /// In pt, this message translates to:
  /// **'Valor'**
  String get commonValor;

  /// Rótulo: custo
  ///
  /// In pt, this message translates to:
  /// **'Custo'**
  String get commonCusto;

  /// Rótulo: margem
  ///
  /// In pt, this message translates to:
  /// **'Margem'**
  String get commonMargem;

  /// Rótulo: receita
  ///
  /// In pt, this message translates to:
  /// **'Receita'**
  String get commonReceita;

  /// Rótulo: despesa
  ///
  /// In pt, this message translates to:
  /// **'Despesa'**
  String get commonDespesa;

  /// Rótulo: preço unitário
  ///
  /// In pt, this message translates to:
  /// **'Preço unitário'**
  String get commonPrecoUnitario;

  /// Rótulo: estoque mínimo
  ///
  /// In pt, this message translates to:
  /// **'Estoque mínimo'**
  String get commonEstoqueMinimo;

  /// Rótulo: garantia em dias
  ///
  /// In pt, this message translates to:
  /// **'Garantia (dias)'**
  String get commonGarantiaDias;

  /// Rótulo: forma de pagamento
  ///
  /// In pt, this message translates to:
  /// **'Forma de pagamento'**
  String get commonFormaPagamento;

  /// Rótulo: vencimento
  ///
  /// In pt, this message translates to:
  /// **'Vencimento'**
  String get commonVencimento;

  /// Rótulo: código
  ///
  /// In pt, this message translates to:
  /// **'Código'**
  String get commonCodigo;

  /// Rótulo: ativo
  ///
  /// In pt, this message translates to:
  /// **'Ativo'**
  String get commonAtivo;

  /// Rótulo: perfil
  ///
  /// In pt, this message translates to:
  /// **'Perfil'**
  String get commonPerfil;

  /// Rótulo: sistema
  ///
  /// In pt, this message translates to:
  /// **'Sistema'**
  String get commonSistema;

  /// Rótulo: auditoria
  ///
  /// In pt, this message translates to:
  /// **'Auditoria'**
  String get commonAuditoria;

  /// Rótulo: servidor
  ///
  /// In pt, this message translates to:
  /// **'Servidor'**
  String get commonServidor;

  /// Rótulo: configurações
  ///
  /// In pt, this message translates to:
  /// **'Configurações'**
  String get commonConfiguracoes;

  /// Rótulo: sobre
  ///
  /// In pt, this message translates to:
  /// **'Sobre'**
  String get commonSobre;

  /// Botão de ação: sair
  ///
  /// In pt, this message translates to:
  /// **'Sair'**
  String get commonSair;

  /// Texto padrão para campos de seleção vazios
  ///
  /// In pt, this message translates to:
  /// **'Selecionar'**
  String get commonSelecionar;

  /// Título da seção de atalhos no dashboard
  ///
  /// In pt, this message translates to:
  /// **'Atalhos'**
  String get dashboardAtalhos;

  /// Título da seção de visão geral no dashboard
  ///
  /// In pt, this message translates to:
  /// **'Visão geral'**
  String get dashboardVisaoGeral;

  /// Título da seção de ordens de serviço no dashboard
  ///
  /// In pt, this message translates to:
  /// **'Ordens de serviço'**
  String get dashboardOrdensDeServico;

  /// Ação para ver todas as ordens de serviço
  ///
  /// In pt, this message translates to:
  /// **'Ver todas'**
  String get dashboardVerTodas;

  /// Mensagem quando não há OS em aberto no dashboard
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma OS em aberto.'**
  String get dashboardNenhumaOsAberta;

  /// Mensagem quando não há OS em andamento no dashboard
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma OS em andamento.'**
  String get dashboardNenhumaOsAndamento;

  /// Título da seção de estoque baixo no dashboard
  ///
  /// In pt, this message translates to:
  /// **'Estoque baixo'**
  String get dashboardEstoqueBaixo;

  /// Mensagem de produto sem estoque no dashboard
  ///
  /// In pt, this message translates to:
  /// **'Sem estoque · mínimo {minimo} {unidade}'**
  String dashboardSemEstoque(Object minimo, Object unidade);

  /// Mensagem de estoque atual vs mínimo no dashboard
  ///
  /// In pt, this message translates to:
  /// **'{estoque} de {minimo} {unidade} (mínimo)'**
  String dashboardEstoqueDeMinimo(
    Object estoque,
    Object minimo,
    Object unidade,
  );

  /// Erro ao digitar número de OS inválido no dashboard
  ///
  /// In pt, this message translates to:
  /// **'Digite um número de OS válido.'**
  String get dashboardDigiteNumeroOsValido;

  /// Rótulo: WhatsApp
  ///
  /// In pt, this message translates to:
  /// **'WhatsApp'**
  String get commonWhatsapp;

  /// Rótulo: PIX
  ///
  /// In pt, this message translates to:
  /// **'PIX'**
  String get commonPix;

  /// Tipo de pessoa: física
  ///
  /// In pt, this message translates to:
  /// **'Pessoa física'**
  String get commonPessoaFisica;

  /// Tipo de pessoa: jurídica
  ///
  /// In pt, this message translates to:
  /// **'Pessoa jurídica'**
  String get commonPessoaJuridica;

  /// Campo: percentual
  ///
  /// In pt, this message translates to:
  /// **'Percentual (%)'**
  String get commonPercentual;

  /// Rótulo: mínimo
  ///
  /// In pt, this message translates to:
  /// **'Mínimo'**
  String get commonMinimo;

  /// Rótulo: previsão
  ///
  /// In pt, this message translates to:
  /// **'Previsão'**
  String get commonPrevisao;

  /// Rótulo: conclusão
  ///
  /// In pt, this message translates to:
  /// **'Conclusão'**
  String get commonConclusao;

  /// Texto para valor não definido
  ///
  /// In pt, this message translates to:
  /// **'Ainda não definido.'**
  String get commonIndefinido;

  /// Rótulo do subtítulo do logo
  ///
  /// In pt, this message translates to:
  /// **'Mobile'**
  String get commonMobile;

  /// Status de OS ou venda: aberto
  ///
  /// In pt, this message translates to:
  /// **'Aberto'**
  String get statusAberto;

  /// Status: em andamento
  ///
  /// In pt, this message translates to:
  /// **'Em andamento'**
  String get statusEmAndamento;

  /// Status: concluída
  ///
  /// In pt, this message translates to:
  /// **'Concluída'**
  String get statusConcluida;

  /// Status: aguardando peças
  ///
  /// In pt, this message translates to:
  /// **'Aguardando Peças'**
  String get statusAguardandoPecas;

  /// Status: cancelada
  ///
  /// In pt, this message translates to:
  /// **'Cancelada'**
  String get statusCancelada;

  /// Status financeiro: em aberto
  ///
  /// In pt, this message translates to:
  /// **'Em aberto'**
  String get statusEmAberto;

  /// Status: pago
  ///
  /// In pt, this message translates to:
  /// **'Pago'**
  String get statusPago;

  /// Status: recebido
  ///
  /// In pt, this message translates to:
  /// **'Recebido'**
  String get statusRecebido;

  /// Status: pendente
  ///
  /// In pt, this message translates to:
  /// **'Pendente'**
  String get statusPendente;

  /// Rótulo: andamento
  ///
  /// In pt, this message translates to:
  /// **'Andamento'**
  String get statusAndamento;

  /// Título de estado vazio
  ///
  /// In pt, this message translates to:
  /// **'Nada por aqui'**
  String get emptyNadaPorAqui;

  /// Título de estado vazio: nada encontrado
  ///
  /// In pt, this message translates to:
  /// **'Nada encontrado'**
  String get emptyNadaEncontrado;

  /// Título de estado vazio: nada neste filtro
  ///
  /// In pt, this message translates to:
  /// **'Nada neste filtro'**
  String get emptyNadaNesteFiltro;

  /// Mensagem de estado vazio por período
  ///
  /// In pt, this message translates to:
  /// **'Nada neste período com esses filtros.'**
  String get emptyNadaNestePeriodo;

  /// Mensagem quando o usuário não tem módulos
  ///
  /// In pt, this message translates to:
  /// **'Seu usuário não tem acesso a outros módulos.'**
  String get emptySemAcessoModulos;

  /// Mensagem quando não há acesso a relatórios
  ///
  /// In pt, this message translates to:
  /// **'Peça ao administrador a permissão de relatórios.'**
  String get emptySemAcessoRelatorios;

  /// Mensagem de estado vazio: nenhum registro
  ///
  /// In pt, this message translates to:
  /// **'Nenhum registro'**
  String get emptyNenhumRegistro;

  /// Mensagem de estado vazio: nenhum produto
  ///
  /// In pt, this message translates to:
  /// **'Nenhum produto'**
  String get emptyNenhumProduto;

  /// Mensagem de estado vazio: nenhum usuário
  ///
  /// In pt, this message translates to:
  /// **'Nenhum usuário encontrado'**
  String get emptyNenhumUsuario;

  /// Mensagem de estado vazio: nenhum anexo
  ///
  /// In pt, this message translates to:
  /// **'Nenhum anexo'**
  String get emptyNenhumAnexo;

  /// Mensagem de estado vazio: nenhuma anotação
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma anotação'**
  String get emptyNenhumaAnotacao;

  /// Mensagem de estado vazio: nenhuma cobrança
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma cobrança'**
  String get emptyNenhumaCobranca;

  /// Mensagem de estado vazio: nenhuma compra
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma compra'**
  String get emptyNenhumaCompra;

  /// Mensagem de estado vazio: nenhuma OS
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma ordem de serviço'**
  String get emptyNenhumaOs;

  /// Mensagem de estado vazio: nenhum lançamento
  ///
  /// In pt, this message translates to:
  /// **'Nenhum lançamento'**
  String get emptyNenhumLancamento;

  /// Mensagem de estado vazio: nenhum e-mail
  ///
  /// In pt, this message translates to:
  /// **'Nenhum e-mail'**
  String get emptyNenhumEmail;

  /// Mensagem de erro genérica de carregamento
  ///
  /// In pt, this message translates to:
  /// **'Erro ao carregar. Tentar novamente'**
  String get errorCarregar;

  /// Mensagem de erro genérica
  ///
  /// In pt, this message translates to:
  /// **'Algo deu errado. Tente novamente.'**
  String get errorGenerico;

  /// Mensagem de erro: e-mail inválido
  ///
  /// In pt, this message translates to:
  /// **'E-mail inválido'**
  String get errorEmailInvalido;

  /// Mensagem de erro: usuário inativo
  ///
  /// In pt, this message translates to:
  /// **'Usuário inativo não consegue entrar.'**
  String get errorUsuarioInativo;

  /// Mensagem de erro: sem conexão
  ///
  /// In pt, this message translates to:
  /// **'Sem conexão com o servidor.'**
  String get errorSemInternet;

  /// Confirmação de exclusão de cliente
  ///
  /// In pt, this message translates to:
  /// **'Excluir cliente?'**
  String get dialogExcluirCliente;

  /// Confirmação de exclusão de produto
  ///
  /// In pt, this message translates to:
  /// **'Excluir produto?'**
  String get dialogExcluirProduto;

  /// Confirmação de exclusão de serviço
  ///
  /// In pt, this message translates to:
  /// **'Excluir serviço?'**
  String get dialogExcluirServico;

  /// Confirmação de exclusão de OS
  ///
  /// In pt, this message translates to:
  /// **'Excluir OS #\${id}?'**
  String dialogExcluirOs(int id);

  /// Confirmação de exclusão de venda
  ///
  /// In pt, this message translates to:
  /// **'Excluir a venda #\${id}?'**
  String dialogExcluirVenda(int id);

  /// Confirmação de exclusão de cobrança
  ///
  /// In pt, this message translates to:
  /// **'Excluir a cobrança #\${id}?'**
  String dialogExcluirCobranca(int id);

  /// Confirmação de exclusão de lançamento
  ///
  /// In pt, this message translates to:
  /// **'Excluir o lançamento?'**
  String get dialogExcluirLancamento;

  /// Confirmação de exclusão de anexo
  ///
  /// In pt, this message translates to:
  /// **'Excluir anexo?'**
  String get dialogExcluirAnexo;

  /// Confirmação de exclusão de anotação
  ///
  /// In pt, this message translates to:
  /// **'Excluir anotação?'**
  String get dialogExcluirAnotacao;

  /// Confirmação de exclusão de termo de garantia
  ///
  /// In pt, this message translates to:
  /// **'Excluir o termo?'**
  String get dialogExcluirTermo;

  /// Confirmação de saída da conta
  ///
  /// In pt, this message translates to:
  /// **'Sair da conta?'**
  String get dialogSairDaConta;

  /// Confirmação de redefinição do segundo fator
  ///
  /// In pt, this message translates to:
  /// **'Redefinir a verificação em duas etapas?'**
  String get dialogRedefinir2fa;

  /// Confirmação para gerar nova chave de recuperação
  ///
  /// In pt, this message translates to:
  /// **'Gerar uma chave nova?'**
  String get dialogGerarNovaChave;

  /// Confirmação para encerrar outras sessões
  ///
  /// In pt, this message translates to:
  /// **'Encerrar todas as outras?'**
  String get dialogEncerrarSessoes;

  /// Confirmação de remoção de item
  ///
  /// In pt, this message translates to:
  /// **'Remover item?'**
  String get dialogRemoverItem;

  /// Confirmação de limpeza da auditoria
  ///
  /// In pt, this message translates to:
  /// **'Limpar a auditoria?'**
  String get dialogLimparAuditoria;

  /// Botão: nova ordem de serviço
  ///
  /// In pt, this message translates to:
  /// **'Nova OS'**
  String get osNovaOs;

  /// Rótulo: minhas ordens de serviço
  ///
  /// In pt, this message translates to:
  /// **'Minhas OS'**
  String get osMinhasOs;

  /// Título: ordens de serviço
  ///
  /// In pt, this message translates to:
  /// **'Ordens de serviço'**
  String get osOrdensDeServico;

  /// Ação: abrir ordem de serviço
  ///
  /// In pt, this message translates to:
  /// **'Abrir ordem de serviço'**
  String get osAbrirOrdem;

  /// Identificador de ordem de serviço
  ///
  /// In pt, this message translates to:
  /// **'OS #\${id}'**
  String osNumeroOs(int id);

  /// Identificador de OS com status
  ///
  /// In pt, this message translates to:
  /// **'OS #\${id} · \${status}'**
  String osNumeroOsStatus(int id, String status);

  /// Placeholder de busca de OS
  ///
  /// In pt, this message translates to:
  /// **'Buscar por cliente ou número'**
  String get osBuscarPorNumero;

  /// Ação: abrir OS pelo número
  ///
  /// In pt, this message translates to:
  /// **'Abrir OS pelo número'**
  String get osAbrirPeloNumero;

  /// Campo: equipamento e problema
  ///
  /// In pt, this message translates to:
  /// **'Equipamento e problema'**
  String get osEquipamentoProblema;

  /// Campo: equipamento ou serviço
  ///
  /// In pt, this message translates to:
  /// **'Equipamento ou serviço'**
  String get osEquipamentoServico;

  /// Campo: qual o problema
  ///
  /// In pt, this message translates to:
  /// **'Qual o problema?'**
  String get osQualProblema;

  /// Campo: defeito relatado
  ///
  /// In pt, this message translates to:
  /// **'Defeito relatado'**
  String get osDefeitoRelatado;

  /// Placeholder de anotação
  ///
  /// In pt, this message translates to:
  /// **'Escreva uma anotação...'**
  String get osDescrevaAnotacao;

  /// Campo: laudo técnico
  ///
  /// In pt, this message translates to:
  /// **'Laudo técnico'**
  String get osLaudoTecnico;

  /// Campo: observações internas
  ///
  /// In pt, this message translates to:
  /// **'Observações internas'**
  String get osObservacoesInternas;

  /// Campo: observações para o cliente
  ///
  /// In pt, this message translates to:
  /// **'Observações para o cliente'**
  String get osObservacoesCliente;

  /// Rótulo: para o cliente
  ///
  /// In pt, this message translates to:
  /// **'Para o cliente'**
  String get osParelhoCliente;

  /// Instrução para registrar fotos
  ///
  /// In pt, this message translates to:
  /// **'Registre fotos do equipamento, peças e do serviço realizado.'**
  String get osRegistrarFotos;

  /// Instrução para registrar andamento
  ///
  /// In pt, this message translates to:
  /// **'Registre o andamento do atendimento para a equipe.'**
  String get osRegistrarAndamento;

  /// Aba: anotações
  ///
  /// In pt, this message translates to:
  /// **'Anotações'**
  String get osAnotacoes;

  /// Aba: itens
  ///
  /// In pt, this message translates to:
  /// **'Itens'**
  String get osItens;

  /// Aba: anexos
  ///
  /// In pt, this message translates to:
  /// **'Anexos'**
  String get osAnexos;

  /// Contagem de anexos
  ///
  /// In pt, this message translates to:
  /// **'Anexos · {count}'**
  String osAnexosContagem(int count);

  /// Instrução para quantidade e preço
  ///
  /// In pt, this message translates to:
  /// **'Defina quantidade e preço'**
  String get osQuantidadePreco;

  /// Rótulo: desconto do item
  ///
  /// In pt, this message translates to:
  /// **'Desconto do item'**
  String get osDescontoItem;

  /// Estoque do item
  ///
  /// In pt, this message translates to:
  /// **'Estoque: {estoque}'**
  String osEstoqueItem(int estoque);

  /// Estoque atual do produto
  ///
  /// In pt, this message translates to:
  /// **'Estoque atual: {estoque} {unidade}'**
  String osEstoqueAtual(String estoque, String unidade);

  /// Contagem de opções
  ///
  /// In pt, this message translates to:
  /// **'{count} opções'**
  String osOpcoes(int count);

  /// Valor do desconto
  ///
  /// In pt, this message translates to:
  /// **'Desconto de {valor}'**
  String osValorDesconto(String valor);

  /// Ação: mudar status da OS
  ///
  /// In pt, this message translates to:
  /// **'Mudar status'**
  String get osNovoStatus;

  /// Botão: novo cliente
  ///
  /// In pt, this message translates to:
  /// **'Novo cliente'**
  String get clienteNovo;

  /// Ação: editar cliente
  ///
  /// In pt, this message translates to:
  /// **'Editar cliente'**
  String get clienteEditar;

  /// Placeholder de busca de clientes
  ///
  /// In pt, this message translates to:
  /// **'Buscar por nome, telefone ou documento'**
  String get clienteBuscar;

  /// Ação: selecionar cliente
  ///
  /// In pt, this message translates to:
  /// **'Selecionar cliente'**
  String get clienteSelecionar;

  /// Rótulo: área do cliente
  ///
  /// In pt, this message translates to:
  /// **'Área do cliente'**
  String get clienteAreaDoCliente;

  /// Rótulo: compras
  ///
  /// In pt, this message translates to:
  /// **'Compras'**
  String get clienteCompras;

  /// Mensagem da área do cliente sobre compras
  ///
  /// In pt, this message translates to:
  /// **'Suas compras na assistência aparecem aqui.'**
  String get clienteSuasCompras;

  /// Mensagem da área do cliente
  ///
  /// In pt, this message translates to:
  /// **'Acompanhe suas ordens de serviço, compras e cobranças, e pague com PIX.'**
  String get clienteAcompanhe;

  /// Mensagem da área do cliente sobre OS
  ///
  /// In pt, this message translates to:
  /// **'Quando a assistência abrir uma OS para você, ela aparece aqui.'**
  String get clienteQuandoAssistenciaAbrir;

  /// Opção: sou cliente
  ///
  /// In pt, this message translates to:
  /// **'Sou cliente'**
  String get clienteSouCliente;

  /// Opção: sou da assistência
  ///
  /// In pt, this message translates to:
  /// **'Sou da assistência'**
  String get clienteSouAssistencia;

  /// Opção: também é fornecedor
  ///
  /// In pt, this message translates to:
  /// **'Também é fornecedor'**
  String get clienteTambemFornecedor;

  /// Confirmação de exclusão com nome
  ///
  /// In pt, this message translates to:
  /// **'Excluir {nome}?'**
  String clienteExcluirMensagem(String nome);

  /// Botão: novo produto
  ///
  /// In pt, this message translates to:
  /// **'Novo produto'**
  String get produtoNovo;

  /// Ação: editar produto
  ///
  /// In pt, this message translates to:
  /// **'Editar produto'**
  String get produtoEditar;

  /// Placeholder de busca de produtos
  ///
  /// In pt, this message translates to:
  /// **'Buscar produto'**
  String get produtoBuscar;

  /// Campo: descrição do produto/equipamento
  ///
  /// In pt, this message translates to:
  /// **'Descrição do produto/equipamento'**
  String get produtoDescricaoEquipamento;

  /// Rótulo: serviços
  ///
  /// In pt, this message translates to:
  /// **'Serviços'**
  String get produtoServicos;

  /// Rótulo: preços
  ///
  /// In pt, this message translates to:
  /// **'Preços'**
  String get produtoPrecos;

  /// Filtro: somente estoque baixo
  ///
  /// In pt, this message translates to:
  /// **'Só estoque baixo'**
  String get produtoSomenteEstoqueBaixo;

  /// Botão: novo serviço
  ///
  /// In pt, this message translates to:
  /// **'Novo serviço'**
  String get servicoNovo;

  /// Ação: editar serviço
  ///
  /// In pt, this message translates to:
  /// **'Editar serviço'**
  String get servicoEditar;

  /// Placeholder de busca de serviços
  ///
  /// In pt, this message translates to:
  /// **'Buscar serviço'**
  String get servicoBuscar;

  /// Botão: nova venda
  ///
  /// In pt, this message translates to:
  /// **'Nova venda'**
  String get vendaNova;

  /// Identificador de venda
  ///
  /// In pt, this message translates to:
  /// **'Venda #\${id}'**
  String vendaNumero(int id);

  /// Campo: data da venda
  ///
  /// In pt, this message translates to:
  /// **'Data da venda'**
  String get vendaDataVenda;

  /// Instrução para adicionar produtos vendidos
  ///
  /// In pt, this message translates to:
  /// **'Adicione os produtos vendidos.'**
  String get vendaAdicioneProdutos;

  /// Ação: editar venda
  ///
  /// In pt, this message translates to:
  /// **'Editar venda #\${id}'**
  String vendaEditar(int id);

  /// Rótulo: lançamento
  ///
  /// In pt, this message translates to:
  /// **'Lançamento'**
  String get financeiroLancamento;

  /// Campo: descrição do lançamento
  ///
  /// In pt, this message translates to:
  /// **'Descrição do lançamento'**
  String get financeiroDescricaoLancamento;

  /// Campo: data do pagamento
  ///
  /// In pt, this message translates to:
  /// **'Data do pagamento'**
  String get financeiroDataPagamento;

  /// Campo: data do recebimento
  ///
  /// In pt, this message translates to:
  /// **'Data do recebimento'**
  String get financeiroDataRecebimento;

  /// Dica sobre recorrência de lançamento
  ///
  /// In pt, this message translates to:
  /// **'Mais de uma cria um lançamento por mês.'**
  String get financeiroMaisDeUmaCriaLancamento;

  /// Botão de gerar cobrança
  ///
  /// In pt, this message translates to:
  /// **'Gerar'**
  String get cobrancaGerar;

  /// Identificador de cobrança
  ///
  /// In pt, this message translates to:
  /// **'Cobrança #{id} · {origem}'**
  String cobrancaNumero(int id, String origem);

  /// Ação: abrir boleto ou link
  ///
  /// In pt, this message translates to:
  /// **'Abrir boleto ou link'**
  String get cobrancaAbrirBoleto;

  /// Ação: pagar com PIX
  ///
  /// In pt, this message translates to:
  /// **'Pagar com PIX'**
  String get cobrancaPagarPix;

  /// Ação: cobrar com PIX
  ///
  /// In pt, this message translates to:
  /// **'Cobrar com PIX'**
  String get cobrancaCobrarPix;

  /// Ação: confirmar pagamento
  ///
  /// In pt, this message translates to:
  /// **'Confirmar pagamento'**
  String get cobrancaConfirmarPagamento;

  /// Ação: cancelar no gateway
  ///
  /// In pt, this message translates to:
  /// **'Cancelar no gateway'**
  String get cobrancaCancelarNoGateway;

  /// Ação: consultar status no gateway
  ///
  /// In pt, this message translates to:
  /// **'Consultar status no gateway'**
  String get cobrancaConsultarGateway;

  /// Ação: copiar PIX copia e cola
  ///
  /// In pt, this message translates to:
  /// **'Copiar PIX copia e cola'**
  String get cobrancaCopiarPix;

  /// Ação: copiar código de barras
  ///
  /// In pt, this message translates to:
  /// **'Copiar código de barras'**
  String get cobrancaCopiarCodigoBarras;

  /// Ação: abrir para pagar
  ///
  /// In pt, this message translates to:
  /// **'Abrir para pagar'**
  String get cobrancaAbrirParaPagar;

  /// Rótulo: código de barras
  ///
  /// In pt, this message translates to:
  /// **'Código de barras'**
  String get cobrancaCodigoBarras;

  /// Confirmação de cancelamento de cobrança
  ///
  /// In pt, this message translates to:
  /// **'Cancelar a cobrança #{id}?'**
  String cobrancaCancelarMensagem(int id);

  /// Aviso quando não há gateway configurado
  ///
  /// In pt, this message translates to:
  /// **'Nenhum gateway de pagamento está configurado no MAP-OS. Configure em Configurações › Pagamentos no painel.'**
  String get cobrancaNenhumGateway;

  /// Rótulo: termos de garantia
  ///
  /// In pt, this message translates to:
  /// **'Termos de garantia'**
  String get garantiaTermos;

  /// Rótulo: termo de garantia
  ///
  /// In pt, this message translates to:
  /// **'Termo de garantia'**
  String get garantiaTermo;

  /// Botão: novo termo de garantia
  ///
  /// In pt, this message translates to:
  /// **'Novo termo'**
  String get garantiaNovoTermo;

  /// Placeholder de busca de termos
  ///
  /// In pt, this message translates to:
  /// **'Buscar termo'**
  String get garantiaBuscarTermo;

  /// Rótulo: garantia até
  ///
  /// In pt, this message translates to:
  /// **'Garantia até'**
  String get garantiaAte;

  /// Placeholder de busca de arquivos
  ///
  /// In pt, this message translates to:
  /// **'Buscar arquivo'**
  String get arquivosBuscar;

  /// Ação: enviar arquivo
  ///
  /// In pt, this message translates to:
  /// **'Enviar arquivo'**
  String get arquivosEnviar;

  /// Botão: gerar relatório
  ///
  /// In pt, this message translates to:
  /// **'Gerar'**
  String get relatorioGerar;

  /// Módulo: usuários
  ///
  /// In pt, this message translates to:
  /// **'Usuários'**
  String get adminUsuarios;

  /// Módulo: grupos de permissão
  ///
  /// In pt, this message translates to:
  /// **'Grupos de permissão'**
  String get adminGrupos;

  /// Botão: novo grupo
  ///
  /// In pt, this message translates to:
  /// **'Novo grupo'**
  String get adminNovoGrupo;

  /// Placeholder de busca de usuários
  ///
  /// In pt, this message translates to:
  /// **'Nome, e-mail ou CPF'**
  String get adminBuscarUsuario;

  /// Ação: editar usuário
  ///
  /// In pt, this message translates to:
  /// **'Editar usuário'**
  String get adminEditarUsuario;

  /// Módulo: configurações do sistema
  ///
  /// In pt, this message translates to:
  /// **'Configurações do sistema'**
  String get adminConfiguracoesSistema;

  /// Seção: dados da empresa
  ///
  /// In pt, this message translates to:
  /// **'Dados da empresa'**
  String get adminDadosEmpresa;

  /// Seção: emitente
  ///
  /// In pt, this message translates to:
  /// **'Emitente'**
  String get adminEmitente;

  /// Rótulo: preferências
  ///
  /// In pt, this message translates to:
  /// **'Preferências'**
  String get adminPreferencias;

  /// Rótulo: meu perfil
  ///
  /// In pt, this message translates to:
  /// **'Meu perfil'**
  String get perfilMeuPerfil;

  /// Ação: editar meus dados
  ///
  /// In pt, this message translates to:
  /// **'Editar meus dados'**
  String get perfilEditarDados;

  /// Ação: trocar senha
  ///
  /// In pt, this message translates to:
  /// **'Trocar senha'**
  String get perfilTrocarSenha;

  /// Rótulo: sessões ativas
  ///
  /// In pt, this message translates to:
  /// **'Sessões ativas'**
  String get perfilSessaoAtivas;

  /// Ação: redefinir segundo fator
  ///
  /// In pt, this message translates to:
  /// **'Redefinir 2FA'**
  String get perfilRedefinir2fa;

  /// Opção: exigir verificação em duas etapas
  ///
  /// In pt, this message translates to:
  /// **'Exigir verificação em duas etapas'**
  String get perfilExigir2fa;

  /// Campo: senha atual
  ///
  /// In pt, this message translates to:
  /// **'Senha atual'**
  String get perfilSenhaAtual;

  /// Campo: nova senha
  ///
  /// In pt, this message translates to:
  /// **'Nova senha'**
  String get perfilNovaSenha;

  /// Campo: repita a nova senha
  ///
  /// In pt, this message translates to:
  /// **'Repita a nova senha'**
  String get perfilRepitaNovaSenha;

  /// Rótulo: códigos de recuperação
  ///
  /// In pt, this message translates to:
  /// **'Códigos de recuperação'**
  String get perfilCodigosRecuperacao;

  /// Ação: gerar novos códigos de recuperação
  ///
  /// In pt, this message translates to:
  /// **'Gerar novos códigos de recuperação'**
  String get perfilGerarCodigos;

  /// Aviso sobre códigos de recuperação
  ///
  /// In pt, this message translates to:
  /// **'Guarde estes códigos num lugar seguro. Cada um vale uma vez, no lugar do código do aplicativo. Eles não aparecem de novo.'**
  String get perfilAvisoCodigos;

  /// Botão: guardei
  ///
  /// In pt, this message translates to:
  /// **'Guardei'**
  String get perfilGuardei;

  /// Confirmação de desligamento da API
  ///
  /// In pt, this message translates to:
  /// **'Desligar a API?'**
  String get perfilDesligarApi;

  /// Confirmação de encerramento das outras sessões
  ///
  /// In pt, this message translates to:
  /// **'Encerrar as outras sessões?'**
  String get perfilEncerrarSessoes;

  /// Aviso ao desligar a API
  ///
  /// In pt, this message translates to:
  /// **'O aplicativo para de funcionar para todos, inclusive aqui. Só dá para ligar de novo pelo painel web.'**
  String get perfilAvisoDesligarApi;

  /// Aviso ao encerrar as outras sessões
  ///
  /// In pt, this message translates to:
  /// **'Os outros aparelhos vão precisar entrar de novo.'**
  String get perfilAvisoEncerrarSessoes;

  /// Aviso ao sair da conta
  ///
  /// In pt, this message translates to:
  /// **'Todos os aparelhos saem da conta, inclusive este. Você vai precisar entrar de novo.'**
  String get perfilAvisoSair;

  /// Item de configurações: sobre o app
  ///
  /// In pt, this message translates to:
  /// **'Sobre o app'**
  String get settingsSobreApp;

  /// Ação: limpar dados offline
  ///
  /// In pt, this message translates to:
  /// **'Limpar dados offline'**
  String get settingsLimparOffline;

  /// Descrição da ação limpar dados offline
  ///
  /// In pt, this message translates to:
  /// **'Remove as informações salvas para uso sem internet'**
  String get settingsAvisoOffline;

  /// Item de configurações: apoie o projeto
  ///
  /// In pt, this message translates to:
  /// **'Apoie o projeto'**
  String get settingsApoieProjeto;

  /// Subtítulo: ajude a manter o MAP-OS evoluindo
  ///
  /// In pt, this message translates to:
  /// **'Ajude a manter o MAP-OS evoluindo'**
  String get settingsAjudeEvoluir;

  /// Item de configurações: código-fonte do app
  ///
  /// In pt, this message translates to:
  /// **'Código-fonte do app'**
  String get settingsCodigoFonte;

  /// Rótulo: última versão
  ///
  /// In pt, this message translates to:
  /// **'Última versão'**
  String get settingsUltimaVersao;

  /// Rótulo: versão instalada
  ///
  /// In pt, this message translates to:
  /// **'Versão instalada'**
  String get settingsVersaoInstalada;

  /// Mensagem de conexão bem-sucedida
  ///
  /// In pt, this message translates to:
  /// **'Conexão estabelecida!'**
  String get settingsConectado;

  /// Aviso ao tentar trocar de servidor
  ///
  /// In pt, this message translates to:
  /// **'Para trocar de servidor, saia e entre novamente'**
  String get settingsTrocarServidor;

  /// Rótulo: acesso offline válido até
  ///
  /// In pt, this message translates to:
  /// **'Acesso válido até'**
  String get settingsLimiteOffline;

  /// Mensagem de agenda sem OS
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma OS neste dia'**
  String get agendaNenhumaOsDia;

  /// Erro ao conectar ao servidor
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível conectar ao servidor.'**
  String get onboardingErroServidor;

  /// Botão: pular onboarding
  ///
  /// In pt, this message translates to:
  /// **'Pular'**
  String get onboardingPular;

  /// Ação: escanear QR code do servidor
  ///
  /// In pt, this message translates to:
  /// **'Escanear QR code do servidor'**
  String get onboardingQrServidor;

  /// Ação: ler QR code do servidor
  ///
  /// In pt, this message translates to:
  /// **'Ler QR code do servidor'**
  String get onboardingLerQrServidor;

  /// Instrução para abrir o endereço no navegador
  ///
  /// In pt, this message translates to:
  /// **'Abra o endereço no navegador: deve aparecer a tela de login do MAP-OS.'**
  String get onboardingAbrirNavegador;

  /// Erro: acesso bloqueado pelo navegador
  ///
  /// In pt, this message translates to:
  /// **'Acesso bloqueado pelo navegador'**
  String get onboardingBloqueadoNavegador;

  /// Ação: adicionar foto
  ///
  /// In pt, this message translates to:
  /// **'Adicionar foto'**
  String get anexoAdicionarFoto;

  /// Ação: tirar foto
  ///
  /// In pt, this message translates to:
  /// **'Tirar foto'**
  String get anexoTirarFoto;

  /// Ação: escolher da galeria
  ///
  /// In pt, this message translates to:
  /// **'Escolher da galeria'**
  String get anexoEscolherGaleria;

  /// Ação: trocar foto
  ///
  /// In pt, this message translates to:
  /// **'Trocar foto'**
  String get anexoTrocarFoto;

  /// Ação: abrir ou compartilhar anexo
  ///
  /// In pt, this message translates to:
  /// **'Abrir ou compartilhar'**
  String get anexoAbrirCompartilhar;

  /// Mensagem: anexo enviado
  ///
  /// In pt, this message translates to:
  /// **'Anexo enviado.'**
  String get anexoEnviado;

  /// Mensagem: anexo excluído
  ///
  /// In pt, this message translates to:
  /// **'Anexo excluído.'**
  String get anexoExcluido;

  /// Rótulo: fila de e-mails
  ///
  /// In pt, this message translates to:
  /// **'Fila de e-mails'**
  String get emailFila;

  /// Mensagem: e-mail na fila de envio
  ///
  /// In pt, this message translates to:
  /// **'E-mail na fila de envio.'**
  String get emailEnviadoNaFila;

  /// Mensagem: e-mail removido
  ///
  /// In pt, this message translates to:
  /// **'E-mail removido.'**
  String get emailRemovido;

  /// Créditos dos desenvolvedores
  ///
  /// In pt, this message translates to:
  /// **'Desenvolvido por {nomes}'**
  String creditosDesenvolvidoPor(String nomes);

  /// Tooltip do link do GitHub
  ///
  /// In pt, this message translates to:
  /// **'Projeto no GitHub'**
  String get creditosProjetoGithub;

  /// Tooltip do link do WhatsApp
  ///
  /// In pt, this message translates to:
  /// **'Comunidade no WhatsApp'**
  String get creditosComunidadeWhatsapp;

  /// Tooltip do link do site do app
  ///
  /// In pt, this message translates to:
  /// **'Site do app'**
  String get creditosSiteApp;

  /// Texto do easter egg
  ///
  /// In pt, this message translates to:
  /// **'Mais uma! 🔥'**
  String get easterEggNovaObra;

  /// Texto do easter egg
  ///
  /// In pt, this message translates to:
  /// **'Ai! Isso doeu no back-end 😵'**
  String get easterEggBackEnd;

  /// Botão do onboarding: começar
  ///
  /// In pt, this message translates to:
  /// **'Começar'**
  String get onboardingComecar;

  /// Botão do onboarding: próximo
  ///
  /// In pt, this message translates to:
  /// **'Próximo'**
  String get onboardingProximo;

  /// Botão do onboarding: continuar
  ///
  /// In pt, this message translates to:
  /// **'Continuar'**
  String get onboardingContinuar;

  /// Botão do onboarding: usar este servidor
  ///
  /// In pt, this message translates to:
  /// **'Usar este servidor'**
  String get onboardingUsarServidor;

  /// Botão do onboarding: testar conexão
  ///
  /// In pt, this message translates to:
  /// **'Testar conexão'**
  String get onboardingTestarConexao;

  /// Botão do onboarding: testar novamente
  ///
  /// In pt, this message translates to:
  /// **'Testar novamente'**
  String get onboardingTestarNovamente;

  /// Botão do onboarding: fazer login
  ///
  /// In pt, this message translates to:
  /// **'Fazer login'**
  String get onboardingFazerLogin;

  /// Título da página de perfil do onboarding
  ///
  /// In pt, this message translates to:
  /// **'Como você vai\nusar o app?'**
  String get onboardingComoUsarApp;

  /// Subtítulo da página de perfil (modo serverOnly)
  ///
  /// In pt, this message translates to:
  /// **'Escolha o tipo de conta e confirme o servidor.'**
  String get onboardingEscolhaTipoConta;

  /// Subtítulo da página de perfil (modo normal)
  ///
  /// In pt, this message translates to:
  /// **'Dá para trocar depois em \"Alterar\", na tela de login.'**
  String get onboardingTrocarDepois;

  /// Descrição do modo assistência
  ///
  /// In pt, this message translates to:
  /// **'Técnico, atendente ou administrador: gerencie OS, clientes, estoque e financeiro.'**
  String get onboardingSouAssistenciaTexto;

  /// Badge do modo assistência
  ///
  /// In pt, this message translates to:
  /// **'Login de usuário do painel'**
  String get onboardingLoginUsuarioPainel;

  /// Toast quando detecta HTTPS
  ///
  /// In pt, this message translates to:
  /// **'Endereço com HTTPS: mudamos para \"Hospedado\".'**
  String get onboardingEnderecoHttps;

  /// Toast quando detecta HTTP
  ///
  /// In pt, this message translates to:
  /// **'Endereço com HTTP: mudamos para \"Rede local\".'**
  String get onboardingEnderecoHttp;

  /// Saudação: bom dia
  ///
  /// In pt, this message translates to:
  /// **'Bom dia'**
  String get saudacaoBomDia;

  /// Saudação: boa tarde
  ///
  /// In pt, this message translates to:
  /// **'Boa tarde'**
  String get saudacaoBoaTarde;

  /// Saudação: boa noite
  ///
  /// In pt, this message translates to:
  /// **'Boa noite'**
  String get saudacaoBoaNoite;

  /// Título de erro: sem conexão
  ///
  /// In pt, this message translates to:
  /// **'Sem conexão'**
  String get errorSemConexao;

  /// Título de erro: não foi possível carregar
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível carregar'**
  String get errorNaoFoiPossivelCarregar;

  /// Botão de ação: tentar novamente
  ///
  /// In pt, this message translates to:
  /// **'Tentar novamente'**
  String get actionTentarNovamente;

  /// Filtro: todas
  ///
  /// In pt, this message translates to:
  /// **'Todas'**
  String get filtroTodas;

  /// Placeholder de busca de clientes por documento
  ///
  /// In pt, this message translates to:
  /// **'Buscar por nome, documento...'**
  String get clienteBuscarDoc;

  /// Estado vazio: nenhum cliente encontrado na busca
  ///
  /// In pt, this message translates to:
  /// **'Nenhum cliente encontrado'**
  String get clienteNenhumEncontrado;

  /// Estado vazio: nenhum cliente cadastrado
  ///
  /// In pt, this message translates to:
  /// **'Nenhum cliente cadastrado'**
  String get clienteNenhumCadastrado;

  /// Mensagem para busca sem resultados
  ///
  /// In pt, this message translates to:
  /// **'Tente outro termo de busca.'**
  String get clienteTenteOutroTermo;

  /// Mensagem de estado vazio inicial
  ///
  /// In pt, this message translates to:
  /// **'Cadastre o primeiro cliente para começar.'**
  String get clienteCadastrePrimeiro;

  /// Texto quando cliente não tem contato
  ///
  /// In pt, this message translates to:
  /// **'Sem contato'**
  String get clienteSemContato;

  /// Placeholder de busca de clientes
  ///
  /// In pt, this message translates to:
  /// **'Buscar por nome, telefone ou documento'**
  String get clienteBuscarNomeTelefone;

  /// Placeholder de busca de produtos
  ///
  /// In pt, this message translates to:
  /// **'Buscar por descrição ou código'**
  String get produtoBuscarDescricao;

  /// Estado vazio: nenhum produto
  ///
  /// In pt, this message translates to:
  /// **'Nenhum produto cadastrado'**
  String get produtoNenhumCadastrado;

  /// Placeholder de busca de serviços
  ///
  /// In pt, this message translates to:
  /// **'Buscar por descrição'**
  String get servicoBuscarDescricao;

  /// Placeholder genérico de busca
  ///
  /// In pt, this message translates to:
  /// **'Buscar por cliente ou nº'**
  String get buscarClienteOuNumero;

  /// Estado vazio: busca de produto sem resultado
  ///
  /// In pt, this message translates to:
  /// **'Nenhum produto encontrado'**
  String get produtoNenhumEncontrado;

  /// Texto quando serviço não tem descrição
  ///
  /// In pt, this message translates to:
  /// **'Sem descrição.'**
  String get servicoSemDescricao;

  /// Mensagem de sucesso ao excluir serviço
  ///
  /// In pt, this message translates to:
  /// **'Serviço excluído.'**
  String get servicoExcluido;

  /// Mensagem de confirmação de exclusão de serviço
  ///
  /// In pt, this message translates to:
  /// **'\"{nome}\" será removido permanentemente.'**
  String servicoExcluirMsg(String nome);

  /// Estado vazio: busca de serviço sem resultado
  ///
  /// In pt, this message translates to:
  /// **'Nenhum serviço encontrado'**
  String get servicoNenhumEncontrado;

  /// Seção de configurações: aparência
  ///
  /// In pt, this message translates to:
  /// **'Aparência'**
  String get settingsSecaoAparencia;

  /// Rótulo: tema
  ///
  /// In pt, this message translates to:
  /// **'Tema'**
  String get settingsTema;

  /// Opção de tema: sistema
  ///
  /// In pt, this message translates to:
  /// **'Sistema'**
  String get settingsTemaSistema;

  /// Opção de tema: claro
  ///
  /// In pt, this message translates to:
  /// **'Claro'**
  String get settingsTemaClaro;

  /// Opção de tema: escuro
  ///
  /// In pt, this message translates to:
  /// **'Escuro'**
  String get settingsTemaEscuro;

  /// Seção de configurações: conexão
  ///
  /// In pt, this message translates to:
  /// **'Conexão'**
  String get settingsSecaoConexao;

  /// Texto quando servidor não está configurado
  ///
  /// In pt, this message translates to:
  /// **'Não configurado'**
  String get settingsNaoConfigurado;

  /// Mensagem de sucesso ao limpar dados offline
  ///
  /// In pt, this message translates to:
  /// **'Dados offline removidos.'**
  String get settingsDadosOfflineRemovidos;

  /// Seção de configurações: conta
  ///
  /// In pt, this message translates to:
  /// **'Conta'**
  String get settingsSecaoConta;

  /// Mensagem de confirmação ao sair
  ///
  /// In pt, this message translates to:
  /// **'Você precisará entrar novamente para acessar o app.'**
  String get settingsEntrarNovamente;

  /// Mensagem de sucesso ao atualizar cliente
  ///
  /// In pt, this message translates to:
  /// **'Cliente atualizado.'**
  String get formClienteAtualizado;

  /// Mensagem de sucesso ao cadastrar cliente
  ///
  /// In pt, this message translates to:
  /// **'Cliente cadastrado.'**
  String get formClienteCadastrado;

  /// Erro quando CEP não é encontrado
  ///
  /// In pt, this message translates to:
  /// **'CEP não encontrado.'**
  String get formCepNaoEncontrado;

  /// Seção do formulário: identificação
  ///
  /// In pt, this message translates to:
  /// **'Identificação'**
  String get formIdentificacao;

  /// Campo: nome completo
  ///
  /// In pt, this message translates to:
  /// **'Nome completo'**
  String get formNomeCompleto;

  /// Tooltip do botão buscar CEP
  ///
  /// In pt, this message translates to:
  /// **'Buscar CEP'**
  String get formBuscarCep;

  /// Campo: pessoa de contato
  ///
  /// In pt, this message translates to:
  /// **'Pessoa de contato'**
  String get formPessoaContato;

  /// Campo: nova senha opcional (edição)
  ///
  /// In pt, this message translates to:
  /// **'Nova senha (opcional)'**
  String get formNovaSenhaOpcional;

  /// Campo: senha de acesso opcional (cadastro)
  ///
  /// In pt, this message translates to:
  /// **'Senha de acesso (opcional)'**
  String get formSenhaAcessoOpcional;

  /// Campo: celular
  ///
  /// In pt, this message translates to:
  /// **'Celular'**
  String get formCelular;

  /// Mensagem de sucesso ao cadastrar serviço
  ///
  /// In pt, this message translates to:
  /// **'Serviço cadastrado.'**
  String get formServicoCadastrado;

  /// Mensagem de sucesso ao atualizar serviço
  ///
  /// In pt, this message translates to:
  /// **'Serviço atualizado.'**
  String get formServicoAtualizado;

  /// Erro de validação: preço obrigatório
  ///
  /// In pt, this message translates to:
  /// **'Informe o preço'**
  String get formInformePreco;

  /// Mensagem de sucesso ao excluir cliente
  ///
  /// In pt, this message translates to:
  /// **'Cliente excluído.'**
  String get clienteExcluido;

  /// Toast ao copiar para a área de transferência
  ///
  /// In pt, this message translates to:
  /// **'Copiado'**
  String get toastCopiado;

  /// Mensagem quando o cliente não tem OS
  ///
  /// In pt, this message translates to:
  /// **'Este cliente ainda não tem ordens de serviço.'**
  String get clienteSemOrdens;

  /// Rótulo de estatística: OS em aberto
  ///
  /// In pt, this message translates to:
  /// **'Em aberto'**
  String get osEmAberto;

  /// Rótulo de estatística: OS concluídas
  ///
  /// In pt, this message translates to:
  /// **'Concluídas'**
  String get osConcluidas;

  /// Botão: mostrar menos itens
  ///
  /// In pt, this message translates to:
  /// **'Mostrar menos'**
  String get osMostrarMenos;

  /// Botão: ver todas as OS
  ///
  /// In pt, this message translates to:
  /// **'Ver todas ({count})'**
  String osVerTodas(int count);

  /// Botão de ação: ligar
  ///
  /// In pt, this message translates to:
  /// **'Ligar'**
  String get acaoLigar;

  /// Etiqueta: fornecedor
  ///
  /// In pt, this message translates to:
  /// **'Fornecedor'**
  String get commonFornecedor;

  /// Etiqueta: desde uma data
  ///
  /// In pt, this message translates to:
  /// **'Desde {data}'**
  String commonDesde(String data);

  /// Texto quando não há descrição
  ///
  /// In pt, this message translates to:
  /// **'Sem descrição'**
  String get commonSemDescricao;

  /// Mensagem de sucesso ao cadastrar produto
  ///
  /// In pt, this message translates to:
  /// **'Produto cadastrado.'**
  String get formProdutoCadastrado;

  /// Mensagem de sucesso ao atualizar produto
  ///
  /// In pt, this message translates to:
  /// **'Produto atualizado.'**
  String get formProdutoAtualizado;

  /// Campo: código de barras
  ///
  /// In pt, this message translates to:
  /// **'Código de barras'**
  String get produtoCodigoBarras;

  /// Campo: unidade de medida
  ///
  /// In pt, this message translates to:
  /// **'Unidade'**
  String get produtoUnidade;

  /// Campo: preço de venda
  ///
  /// In pt, this message translates to:
  /// **'Venda'**
  String get produtoPrecoVenda;

  /// Campo: estoque atual
  ///
  /// In pt, this message translates to:
  /// **'Atual'**
  String get commonEstoqueAtual;

  /// Texto no diálogo de ajuste de estoque
  ///
  /// In pt, this message translates to:
  /// **'Estoque atual: {estoque} {unidade}'**
  String produtoEstoqueAtualComUnidade(String estoque, String unidade);

  /// Texto de ajuda do campo de quantidade no ajuste de estoque
  ///
  /// In pt, this message translates to:
  /// **'Use número negativo para retirar (ex.: -2).'**
  String get formAjudaQuantidadeNegativa;

  /// Mensagem de sucesso ao ajustar estoque
  ///
  /// In pt, this message translates to:
  /// **'Estoque ajustado ({delta}).'**
  String produtoEstoqueAjustado(String delta);

  /// Mensagem de confirmação de exclusão de produto
  ///
  /// In pt, this message translates to:
  /// **'\"{nome}\" será removido permanentemente.'**
  String produtoExcluirMsg(String nome);

  /// Mensagem de sucesso ao excluir produto
  ///
  /// In pt, this message translates to:
  /// **'Produto excluído.'**
  String get produtoExcluido;

  /// Rótulo: preço de venda no detalhe
  ///
  /// In pt, this message translates to:
  /// **'Preço de venda'**
  String get produtoPrecoDeVenda;

  /// Aviso: produto sem estoque
  ///
  /// In pt, this message translates to:
  /// **'Produto sem estoque.'**
  String get produtoSemEstoque;

  /// Aviso: estoque abaixo do mínimo
  ///
  /// In pt, this message translates to:
  /// **'Estoque abaixo do mínimo definido.'**
  String get produtoEstoqueBaixo;

  /// Descrição do app na página Sobre
  ///
  /// In pt, this message translates to:
  /// **'Aplicativo oficial para o sistema MAP-OS de gestão de ordens de serviço.'**
  String get aboutDescricao;

  /// Seção: equipe na página Sobre
  ///
  /// In pt, this message translates to:
  /// **'Equipe'**
  String get aboutEquipe;

  /// Seção: links na página Sobre
  ///
  /// In pt, this message translates to:
  /// **'Links'**
  String get aboutLinks;

  /// Erro ao abrir link externo
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível abrir o link.'**
  String get aboutErroAbrirLink;

  /// Rodapé da página Sobre
  ///
  /// In pt, this message translates to:
  /// **'Feito com Flutter · Licença MIT'**
  String get aboutFeitoCom;

  /// Papel do membro da equipe: desenvolvimento mobile
  ///
  /// In pt, this message translates to:
  /// **'Desenvolvimento mobile'**
  String get aboutDevMobile;

  /// Papel do membro da equipe: API e back-end
  ///
  /// In pt, this message translates to:
  /// **'API e back-end'**
  String get aboutApiBackend;

  /// Papel do membro da equipe: colaborador
  ///
  /// In pt, this message translates to:
  /// **'Colaborador'**
  String get aboutColaborador;

  /// Link: avaliar o app na Play Store
  ///
  /// In pt, this message translates to:
  /// **'Avaliar na Play Store'**
  String get aboutAvaliarPlayStore;

  /// Seção: legal na página Sobre
  ///
  /// In pt, this message translates to:
  /// **'Legal'**
  String get aboutLegal;

  /// Link: termo de uso
  ///
  /// In pt, this message translates to:
  /// **'Termo de Uso'**
  String get legalTermoDeUso;

  /// Link: política de privacidade
  ///
  /// In pt, this message translates to:
  /// **'Política de Privacidade'**
  String get legalPoliticaDePrivacidade;

  /// Link: licenças de código aberto
  ///
  /// In pt, this message translates to:
  /// **'Licenças de Código Aberto'**
  String get legalLicencaCodigoAberto;

  /// Seção: bibliotecas utilizadas
  ///
  /// In pt, this message translates to:
  /// **'Bibliotecas'**
  String get aboutBibliotecas;

  /// Formato do calendário: mês
  ///
  /// In pt, this message translates to:
  /// **'Mês'**
  String get agendaFormatoMes;

  /// Formato do calendário: duas semanas
  ///
  /// In pt, this message translates to:
  /// **'2 semanas'**
  String get agendaFormato2Semanas;

  /// Formato do calendário: semana
  ///
  /// In pt, this message translates to:
  /// **'Semana'**
  String get agendaFormatoSemana;

  /// Contagem de ordens no dia selecionado
  ///
  /// In pt, this message translates to:
  /// **'{count, plural, =1{1 ordem} other{{count} ordens}}'**
  String agendaContagemOrdens(int count);

  /// Mensagem de sucesso ao enviar arquivo
  ///
  /// In pt, this message translates to:
  /// **'Arquivo enviado.'**
  String get arquivoEnviado;

  /// Título do diálogo de renomear arquivo
  ///
  /// In pt, this message translates to:
  /// **'Renomear arquivo'**
  String get arquivoRenomearTitulo;

  /// Mensagem de sucesso ao renomear arquivo
  ///
  /// In pt, this message translates to:
  /// **'Arquivo salvo.'**
  String get arquivoSalvo;

  /// Confirmação de exclusão de arquivo
  ///
  /// In pt, this message translates to:
  /// **'Excluir {nome}?'**
  String arquivoExcluirMsg(String nome);

  /// Mensagem do diálogo de exclusão de arquivo
  ///
  /// In pt, this message translates to:
  /// **'O arquivo é apagado do servidor.'**
  String get arquivoApagadoMsg;

  /// Mensagem de sucesso ao excluir arquivo
  ///
  /// In pt, this message translates to:
  /// **'Arquivo excluído.'**
  String get arquivoExcluido;

  /// Estado vazio: nenhum arquivo
  ///
  /// In pt, this message translates to:
  /// **'Nenhum arquivo'**
  String get emptyNenhumArquivo;

  /// Mensagem do estado vazio da lista de arquivos
  ///
  /// In pt, this message translates to:
  /// **'Guarde contratos, notas e documentos da empresa.'**
  String get arquivosEmptyMsg;

  /// Botão: ver todos os itens
  ///
  /// In pt, this message translates to:
  /// **'Ver todas'**
  String get acaoVerTodas;

  /// Mensagem quando o cliente não tem OS em andamento
  ///
  /// In pt, this message translates to:
  /// **'Nenhum atendimento em andamento. Precisa de algo? Toque em \"Abrir nova OS\".'**
  String get clienteNenhumAtendimento;

  /// Seção: OS concluídas recentemente
  ///
  /// In pt, this message translates to:
  /// **'Concluídas recentemente'**
  String get clienteConcluidasRecentemente;

  /// Seção: últimas compras
  ///
  /// In pt, this message translates to:
  /// **'Últimas compras'**
  String get clienteUltimasCompras;

  /// Saudação sem nome
  ///
  /// In pt, this message translates to:
  /// **'Olá!'**
  String get clienteOla;

  /// Saudação com nome do cliente
  ///
  /// In pt, this message translates to:
  /// **'Olá, {nome}!'**
  String clienteOlaNome(String nome);

  /// Quantidade de atendimentos em andamento
  ///
  /// In pt, this message translates to:
  /// **'{count, plural, =0{Nenhum atendimento em andamento.} =1{Você tem 1 atendimento em andamento.} other{Você tem {count} atendimentos em andamento.}}'**
  String clienteAtendimentos(int count);

  /// Identificador de OS com data inicial
  ///
  /// In pt, this message translates to:
  /// **'OS #{id} · desde {data}'**
  String osDesde(int id, String data);

  /// Tooltip: abrir ordem de serviço
  ///
  /// In pt, this message translates to:
  /// **'Abrir OS'**
  String get osAbrirOs;

  /// Erro de validação: descrição do atendimento
  ///
  /// In pt, this message translates to:
  /// **'Conte o que precisa de atendimento.'**
  String get formConteAtendimento;

  /// Mensagem de sucesso ao abrir OS pelo cliente
  ///
  /// In pt, this message translates to:
  /// **'OS #{id} aberta. A assistência vai entrar em contato.'**
  String osAbertaMsg(int id);

  /// Rótulo: data de entrada da OS
  ///
  /// In pt, this message translates to:
  /// **'Entrada'**
  String get commonEntrada;

  /// Título do PIX da OS
  ///
  /// In pt, this message translates to:
  /// **'Pagar a OS #{id}'**
  String clientePagarOs(int id);

  /// Seção: detalhes
  ///
  /// In pt, this message translates to:
  /// **'Detalhes'**
  String get commonDetalhes;

  /// Rótulo: equipamento
  ///
  /// In pt, this message translates to:
  /// **'Equipamento'**
  String get commonEquipamento;

  /// Seção: andamento
  ///
  /// In pt, this message translates to:
  /// **'Andamento'**
  String get commonAndamento;

  /// Identificador de compra
  ///
  /// In pt, this message translates to:
  /// **'Compra #{id}'**
  String compraNumero(int id);

  /// Título do PIX da compra
  ///
  /// In pt, this message translates to:
  /// **'Pagar a compra #{id}'**
  String clientePagarCompra(int id);

  /// Mensagem do estado vazio da lista de cobranças do cliente
  ///
  /// In pt, this message translates to:
  /// **'Boletos e links de pagamento aparecem aqui.'**
  String get cobrancasEmptyMsg;

  /// Prefixo de vencimento na lista de cobranças
  ///
  /// In pt, this message translates to:
  /// **'vence {data}'**
  String cobrancaVence(String data);

  /// Mensagem do diálogo de saída de conta do cliente
  ///
  /// In pt, this message translates to:
  /// **'Você vai precisar entrar de novo.'**
  String get clienteSairMsg;

  /// Seção: dados
  ///
  /// In pt, this message translates to:
  /// **'Dados'**
  String get commonDados;

  /// Mensagem de sucesso ao salvar dados da conta
  ///
  /// In pt, this message translates to:
  /// **'Dados salvos.'**
  String get contaDadosSalvos;

  /// Rótulo: sessão do aparelho atual
  ///
  /// In pt, this message translates to:
  /// **'Este aparelho'**
  String get sessaoEsteAparelho;

  /// Último uso da sessão
  ///
  /// In pt, this message translates to:
  /// **'Último uso {data}'**
  String sessaoUltimoUso(String data);

  /// Mensagem de sucesso ao encerrar sessão
  ///
  /// In pt, this message translates to:
  /// **'Sessão encerrada.'**
  String get sessaoEncerrada;

  /// Erro de validação: endereço vazio
  ///
  /// In pt, this message translates to:
  /// **'Informe o endereço do servidor.'**
  String get probeInformeEndereco;

  /// Erro de validação: endereço inválido
  ///
  /// In pt, this message translates to:
  /// **'Endereço inválido. Ex.: {exemplo}'**
  String probeEnderecoInvalido(String exemplo);

  /// Aviso sobre localhost no celular
  ///
  /// In pt, this message translates to:
  /// **'No celular, \"localhost\" é o próprio celular. Use o IP do computador que roda o MAP-OS (ex.: 192.168.0.10).'**
  String get probeLocalhostAviso;

  /// Mensagem de sucesso da sonda de conexão
  ///
  /// In pt, this message translates to:
  /// **'Encontramos a API do MAP-OS em {ms} ms.'**
  String probeConexaoOkMsg(int ms);

  /// Título: servidor com API v1
  ///
  /// In pt, this message translates to:
  /// **'MAP-OS desatualizado'**
  String get probeDesatualizadoTitulo;

  /// Mensagem: servidor com API v1
  ///
  /// In pt, this message translates to:
  /// **'Este servidor ainda usa a API antiga (v1). Este app precisa da API v2.'**
  String get probeDesatualizadoMsg;

  /// Dica: servidor com API v1
  ///
  /// In pt, this message translates to:
  /// **'Peça ao administrador para atualizar o MAP-OS para a versão mais recente.'**
  String get probeDesatualizadoDica;

  /// Título: timeout na sonda
  ///
  /// In pt, this message translates to:
  /// **'O servidor não respondeu'**
  String get probeNaoRespondeuTitulo;

  /// Mensagem: timeout na sonda
  ///
  /// In pt, this message translates to:
  /// **'Esperamos {segundos}s e não tivemos resposta.'**
  String probeNaoRespondeuMsg(int segundos);

  /// Título: redirecionamento para HTTPS
  ///
  /// In pt, this message translates to:
  /// **'Esse servidor usa HTTPS'**
  String get probeUsaHttpsTitulo;

  /// Mensagem: redirecionamento para HTTPS
  ///
  /// In pt, this message translates to:
  /// **'O servidor redirecionou para uma conexão segura.'**
  String get probeUsaHttpsMsg;

  /// Dica: redirecionamento para HTTPS
  ///
  /// In pt, this message translates to:
  /// **'Volte e escolha a opção \"Hospedado (HTTPS)\".'**
  String get probeUsaHttpsDica;

  /// Título: redirecionamento genérico
  ///
  /// In pt, this message translates to:
  /// **'O servidor redirecionou a requisição'**
  String get probeRedirecionouTitulo;

  /// Mensagem: redirecionamento sem Location
  ///
  /// In pt, this message translates to:
  /// **'Recebemos um redirecionamento (HTTP {code}).'**
  String probeRedirecionouMsgVazio(int code);

  /// Mensagem: redirecionamento com Location
  ///
  /// In pt, this message translates to:
  /// **'Redirecionado para: {location}'**
  String probeRedirecionouMsgPara(String location);

  /// Dica: redirecionamento genérico
  ///
  /// In pt, this message translates to:
  /// **'Use o endereço final do MAP-OS, exatamente como aparece no navegador.'**
  String get probeRedirecionouDica;

  /// Título: API sem chave de token
  ///
  /// In pt, this message translates to:
  /// **'API sem chave configurada'**
  String get probeSemChaveTitulo;

  /// Mensagem: API sem chave de token
  ///
  /// In pt, this message translates to:
  /// **'Encontramos o MAP-OS, mas a chave dos tokens da API não foi configurada.'**
  String get probeSemChaveMsg;

  /// Dica: API sem chave de token
  ///
  /// In pt, this message translates to:
  /// **'Peça ao administrador para gerar a chave em Configurações › API.'**
  String get probeSemChaveDica;

  /// Título: banco de dados desatualizado
  ///
  /// In pt, this message translates to:
  /// **'Banco de dados desatualizado'**
  String get probeBancoTitulo;

  /// Mensagem: banco de dados desatualizado
  ///
  /// In pt, this message translates to:
  /// **'Encontramos o MAP-OS, mas o banco de dados precisa ser atualizado.'**
  String get probeBancoMsg;

  /// Dica: banco de dados desatualizado
  ///
  /// In pt, this message translates to:
  /// **'Peça ao administrador para abrir o painel e atualizar o banco de dados.'**
  String get probeBancoDica;

  /// Título: 404 na API
  ///
  /// In pt, this message translates to:
  /// **'API do MAP-OS não encontrada'**
  String get probeApiNaoEncontradaTitulo;

  /// Mensagem: 404 na API
  ///
  /// In pt, this message translates to:
  /// **'O servidor respondeu, mas não existe um MAP-OS nesse caminho.'**
  String get probeApiNaoEncontradaMsg;

  /// Dica 1: 404 na API
  ///
  /// In pt, this message translates to:
  /// **'Confira se o caminho está completo (ex.: dominio.com.br/mapos).'**
  String get probeApiNaoEncontradaDica1;

  /// Dica 2: 404 na API
  ///
  /// In pt, this message translates to:
  /// **'Abra o endereço no navegador: deve aparecer a tela de login do MAP-OS.'**
  String get probeApiNaoEncontradaDica2;

  /// Dica 3: 404 na API
  ///
  /// In pt, this message translates to:
  /// **'Verifique se a API está ativada (Configurações › API) e se o MAP-OS está atualizado.'**
  String get probeApiNaoEncontradaDica3;

  /// Título: erro 5xx no servidor
  ///
  /// In pt, this message translates to:
  /// **'Erro no servidor (HTTP {code})'**
  String probeErroServidorTitulo(int code);

  /// Mensagem: erro 5xx no servidor
  ///
  /// In pt, this message translates to:
  /// **'O servidor foi encontrado, mas falhou ao processar a requisição.'**
  String get probeErroServidorMsg;

  /// Dica: erro 5xx no servidor
  ///
  /// In pt, this message translates to:
  /// **'Verifique os logs do servidor ou tente novamente em instantes.'**
  String get probeErroServidorDica;

  /// Título: resposta não é da API do MAP-OS
  ///
  /// In pt, this message translates to:
  /// **'Isso não parece um MAP-OS'**
  String get probeNaoPareceMaposTitulo;

  /// Mensagem: resposta não é da API do MAP-OS
  ///
  /// In pt, this message translates to:
  /// **'O servidor respondeu (HTTP {code}), mas não com a API do MAP-OS.'**
  String probeNaoPareceMaposMsg(int code);

  /// Dica 1: resposta não é da API
  ///
  /// In pt, this message translates to:
  /// **'Confira se o endereço aponta para a pasta do MAP-OS.'**
  String get probeNaoPareceMaposDica1;

  /// Dica 2: resposta não é da API
  ///
  /// In pt, this message translates to:
  /// **'Abra o endereço no navegador: deve aparecer a tela de login do MAP-OS.'**
  String get probeNaoPareceMaposDica2;

  /// Título: erro de SSL
  ///
  /// In pt, this message translates to:
  /// **'Problema com o certificado SSL'**
  String get probeSslTitulo;

  /// Mensagem: erro de SSL
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível criar uma conexão segura (HTTPS) com o servidor.'**
  String get probeSslMsg;

  /// Dica 1: erro de SSL
  ///
  /// In pt, this message translates to:
  /// **'Se o servidor não tem certificado SSL, escolha \"Local (HTTP)\".'**
  String get probeSslDica1;

  /// Dica 2: erro de SSL
  ///
  /// In pt, this message translates to:
  /// **'Se tem, verifique se o certificado está válido e não expirou.'**
  String get probeSslDica2;

  /// Título: falha de DNS
  ///
  /// In pt, this message translates to:
  /// **'Endereço não encontrado'**
  String get probeDominioNaoEncontradoTitulo;

  /// Mensagem: falha de DNS
  ///
  /// In pt, this message translates to:
  /// **'Não conseguimos encontrar esse domínio.'**
  String get probeDominioNaoEncontradoMsg;

  /// Dica 1: falha de DNS
  ///
  /// In pt, this message translates to:
  /// **'Confira se o endereço foi digitado corretamente.'**
  String get probeDominioDica1;

  /// Dica 2: falha de DNS
  ///
  /// In pt, this message translates to:
  /// **'Verifique se o celular está conectado à internet.'**
  String get probeDominioDica2;

  /// Título: conexão recusada
  ///
  /// In pt, this message translates to:
  /// **'Conexão recusada'**
  String get probeRecusadaTitulo;

  /// Mensagem: conexão recusada
  ///
  /// In pt, this message translates to:
  /// **'O endereço existe, mas nada respondeu nessa porta.'**
  String get probeRecusadaMsg;

  /// Dica local 1: conexão recusada
  ///
  /// In pt, this message translates to:
  /// **'Verifique se o Apache/servidor web está rodando.'**
  String get probeRecusadaDicaLocal1;

  /// Dica local 2: conexão recusada
  ///
  /// In pt, this message translates to:
  /// **'Se usa porta diferente de 80, informe-a (ex.: 192.168.0.10:8080/mapos).'**
  String get probeRecusadaDicaLocal2;

  /// Dica local 3: conexão recusada
  ///
  /// In pt, this message translates to:
  /// **'Libere a porta no firewall do computador.'**
  String get probeRecusadaDicaLocal3;

  /// Dica hospedado: conexão recusada
  ///
  /// In pt, this message translates to:
  /// **'Verifique se o servidor está no ar e a porta está correta.'**
  String get probeRecusadaDicaHospedado;

  /// Título: bloqueio por CORS/fetch
  ///
  /// In pt, this message translates to:
  /// **'Acesso bloqueado pelo navegador'**
  String get probeBloqueadoTitulo;

  /// Mensagem: bloqueio por CORS/fetch
  ///
  /// In pt, this message translates to:
  /// **'O navegador bloqueou a conexão com o servidor.'**
  String get probeBloqueadoMsg;

  /// Dica: bloqueio por CORS/fetch
  ///
  /// In pt, this message translates to:
  /// **'Verifique se o MAP-OS permite acesso externo (CORS) e usa HTTPS.'**
  String get probeBloqueadoDica;

  /// Título: falha genérica de conexão
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível conectar'**
  String get probeFalhaGenericaTitulo;

  /// Mensagem: falha genérica de conexão
  ///
  /// In pt, this message translates to:
  /// **'O servidor não pôde ser alcançado.'**
  String get probeFalhaGenericaMsg;

  /// Dica local 1: falha genérica
  ///
  /// In pt, this message translates to:
  /// **'O celular precisa estar na mesma rede Wi-Fi do servidor.'**
  String get probeDicaLocal1;

  /// Dica local 2: falha genérica
  ///
  /// In pt, this message translates to:
  /// **'Use o IP do computador (ex.: 192.168.0.10), não \"localhost\".'**
  String get probeDicaLocal2;

  /// Dica local 3: falha genérica
  ///
  /// In pt, this message translates to:
  /// **'Verifique se o firewall libera a porta do servidor web.'**
  String get probeDicaLocal3;

  /// Dica hospedado 1: falha genérica
  ///
  /// In pt, this message translates to:
  /// **'Verifique se o celular está conectado à internet.'**
  String get probeDicaHospedado1;

  /// Dica hospedado 2: falha genérica
  ///
  /// In pt, this message translates to:
  /// **'Confira se o endereço está correto e o site está no ar.'**
  String get probeDicaHospedado2;

  /// Título: conexão ok
  ///
  /// In pt, this message translates to:
  /// **'Conexão estabelecida!'**
  String get probeConexaoOkTitulo;

  /// Título da etapa de endereço do servidor no onboarding
  ///
  /// In pt, this message translates to:
  /// **'Qual o endereço\ndo servidor?'**
  String get onboardingServidorTitulo;

  /// Instrução da etapa de servidor local
  ///
  /// In pt, this message translates to:
  /// **'Informe o IP do computador que roda o MAP-OS e, se houver, a porta e a pasta.'**
  String get onboardingServidorLocalMsg;

  /// Instrução da etapa de servidor hospedado
  ///
  /// In pt, this message translates to:
  /// **'Use o mesmo endereço que você abre no navegador para acessar o MAP-OS.'**
  String get onboardingServidorHospedadoMsg;

  /// Toast ao detectar https na URL digitada
  ///
  /// In pt, this message translates to:
  /// **'Endereço com HTTPS: mudamos para \"Hospedado\".'**
  String get onboardingUrlHttps;

  /// Toast ao detectar http na URL digitada
  ///
  /// In pt, this message translates to:
  /// **'Endereço com HTTP: mudamos para \"Rede local\".'**
  String get onboardingUrlHttp;

  /// Badge do card de perfil cliente
  ///
  /// In pt, this message translates to:
  /// **'Login da área do cliente'**
  String get onboardingBadgeLoginCliente;

  /// Botão de escanear QR code
  ///
  /// In pt, this message translates to:
  /// **'Escanear QR code do servidor'**
  String get onboardingEscanearQr;

  /// Título da etapa de tipo de servidor
  ///
  /// In pt, this message translates to:
  /// **'Onde está o seu\nMAP-OS?'**
  String get onboardingServidorTipoTitulo;

  /// Instrução da etapa de servidor para cliente
  ///
  /// In pt, this message translates to:
  /// **'Use o endereço que a assistência passou para você, ou leia o QR code dela.'**
  String get onboardingServidorTipoClienteMsg;

  /// Instrução da etapa de servidor para usuário do painel
  ///
  /// In pt, this message translates to:
  /// **'Leia o QR code em Configurações › API do painel, ou escolha como o app vai se conectar.'**
  String get onboardingServidorTipoUsuarioMsg;

  /// Texto entre o botão de QR e os cards de modo
  ///
  /// In pt, this message translates to:
  /// **'ou informe manualmente'**
  String get onboardingOuInformeManualmente;

  /// Card do modo hospedado
  ///
  /// In pt, this message translates to:
  /// **'Hospedado na internet'**
  String get onboardingModoHospedado;

  /// Descrição do modo hospedado
  ///
  /// In pt, this message translates to:
  /// **'Em um domínio, hospedagem ou VPS. Acessível de qualquer lugar.'**
  String get onboardingModoHospedadoMsg;

  /// Badge do modo hospedado
  ///
  /// In pt, this message translates to:
  /// **'HTTPS · conexão segura'**
  String get onboardingBadgeHttps;

  /// Card do modo local
  ///
  /// In pt, this message translates to:
  /// **'Na rede local'**
  String get onboardingModoLocal;

  /// Descrição do modo local
  ///
  /// In pt, this message translates to:
  /// **'Num computador ou servidor da empresa (XAMPP, WAMP, Docker…).'**
  String get onboardingModoLocalMsg;

  /// Badge do modo local
  ///
  /// In pt, this message translates to:
  /// **'HTTP · mesma rede Wi-Fi'**
  String get onboardingBadgeHttp;

  /// Tooltip do botão de ler QR no campo de URL
  ///
  /// In pt, this message translates to:
  /// **'Ler QR code'**
  String get onboardingTooltipLerQr;

  /// Tooltip do botão de limpar campo
  ///
  /// In pt, this message translates to:
  /// **'Limpar'**
  String get commonLimpar;

  /// Dica da etapa de URL no modo local
  ///
  /// In pt, this message translates to:
  /// **'Dica: o celular precisa estar no mesmo Wi-Fi do servidor.'**
  String get onboardingDicaMesmoWifi;

  /// Dica da etapa de URL no modo hospedado
  ///
  /// In pt, this message translates to:
  /// **'Não precisa digitar \"https://\" nem \"/api/v2\".'**
  String get onboardingDicaSemProtocolo;

  /// Mensagem de servidor configurado para cliente
  ///
  /// In pt, this message translates to:
  /// **'Seu servidor está configurado. Agora é só entrar com o e-mail e a senha da área do cliente.'**
  String get onboardingConfigOkCliente;

  /// Mensagem de servidor configurado para usuário do painel
  ///
  /// In pt, this message translates to:
  /// **'Seu servidor está configurado. Agora é só entrar com o seu usuário do MAP-OS.'**
  String get onboardingConfigOkUsuario;

  /// Texto exibido durante o teste de conexão
  ///
  /// In pt, this message translates to:
  /// **'Testando conexão…'**
  String get onboardingTestando;

  /// Botão de usar o servidor mesmo com aviso
  ///
  /// In pt, this message translates to:
  /// **'Usar mesmo assim'**
  String get onboardingUsarMesmoAssim;

  /// Aviso de QR code inválido
  ///
  /// In pt, this message translates to:
  /// **'Esse QR code não tem o endereço de um MAP-OS.'**
  String get qrServidorQrInvalido;

  /// Título da página de leitura de QR code
  ///
  /// In pt, this message translates to:
  /// **'Ler QR code do servidor'**
  String get qrServidorTitulo;

  /// Tooltip do botão da lanterna
  ///
  /// In pt, this message translates to:
  /// **'Lanterna'**
  String get qrServidorLanterna;

  /// Erro de permissão de câmera
  ///
  /// In pt, this message translates to:
  /// **'Permita o uso da câmera nas configurações do aparelho para ler o QR code.'**
  String get qrServidorPermissao;

  /// Erro genérico de câmera
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível abrir a câmera.'**
  String get qrServidorErroCam;

  /// Instrução abaixo do scanner de QR code
  ///
  /// In pt, this message translates to:
  /// **'No painel do MAP-OS, abra Configurações › API e aponte a câmera para o QR code.'**
  String get qrServidorDica;

  /// Toast ao gerar cobrança
  ///
  /// In pt, this message translates to:
  /// **'Cobrança #{id} gerada.'**
  String cobrancaGerada(int id);

  /// Título do bottom sheet de gerar cobrança
  ///
  /// In pt, this message translates to:
  /// **'Gerar cobrança'**
  String get cobrancaGerarTitulo;

  /// Mensagem quando não há gateway configurado
  ///
  /// In pt, this message translates to:
  /// **'Nenhum gateway de pagamento está configurado no MAP-OS. Configure em Configurações › Pagamentos no painel.'**
  String get cobrancaSemGateway;

  /// Título do bottom sheet de ações da cobrança
  ///
  /// In pt, this message translates to:
  /// **'Cobrança #{id} · {origem}'**
  String cobrancaTituloAcoes(int id, String origem);

  /// Ação: abrir link da cobrança
  ///
  /// In pt, this message translates to:
  /// **'Abrir boleto ou link'**
  String get cobrancaAbrirLink;

  /// Ação: copiar código de barras
  ///
  /// In pt, this message translates to:
  /// **'Copiar código de barras'**
  String get cobrancaCopiarCodigo;

  /// Ação: consultar status no gateway
  ///
  /// In pt, this message translates to:
  /// **'Consultar status no gateway'**
  String get cobrancaConsultarStatus;

  /// Ação: enviar cobrança por e-mail
  ///
  /// In pt, this message translates to:
  /// **'Enviar por e-mail'**
  String get cobrancaEnviarEmail;

  /// Ação: cancelar no gateway
  ///
  /// In pt, this message translates to:
  /// **'Cancelar no gateway'**
  String get cobrancaCancelarGateway;

  /// Toast ao enfileirar e-mail
  ///
  /// In pt, this message translates to:
  /// **'E-mail na fila de envio.'**
  String get cobrancaEmailFila;

  /// Título do diálogo de excluir cobrança
  ///
  /// In pt, this message translates to:
  /// **'Excluir a cobrança #{id}?'**
  String cobrancaExcluirTitulo(int id);

  /// Mensagem do diálogo de excluir cobrança
  ///
  /// In pt, this message translates to:
  /// **'Ela também é cancelada no gateway.'**
  String get cobrancaExcluirMsg;

  /// Toast ao excluir cobrança
  ///
  /// In pt, this message translates to:
  /// **'Cobrança excluída.'**
  String get cobrancaExcluida;

  /// Título do diálogo de cancelar cobrança
  ///
  /// In pt, this message translates to:
  /// **'Cancelar a cobrança #{id}?'**
  String cobrancaCancelarTitulo(int id);

  /// Mensagem do diálogo de cancelar cobrança
  ///
  /// In pt, this message translates to:
  /// **'O cliente não vai mais conseguir pagar por ela.'**
  String get cobrancaCancelarMsg;

  /// Rótulo do botão de cancelar cobrança
  ///
  /// In pt, this message translates to:
  /// **'Cancelar cobrança'**
  String get cobrancaCancelarAcao;

  /// Toast ao cancelar cobrança
  ///
  /// In pt, this message translates to:
  /// **'Cobrança cancelada.'**
  String get cobrancaCancelada;

  /// Toast ao consultar status
  ///
  /// In pt, this message translates to:
  /// **'Status atualizado.'**
  String get cobrancaStatusAtualizado;

  /// Toast ao confirmar pagamento
  ///
  /// In pt, this message translates to:
  /// **'Pagamento confirmado.'**
  String get cobrancaPagamentoConfirmado;

  /// Título da página de cobranças
  ///
  /// In pt, this message translates to:
  /// **'Cobranças'**
  String get cobrancaTitulo;

  /// Hint da busca de cobranças
  ///
  /// In pt, this message translates to:
  /// **'Cliente, número ou id no gateway'**
  String get cobrancaBuscar;

  /// Filtro de cobranças: todas
  ///
  /// In pt, this message translates to:
  /// **'Todas'**
  String get cobrancaFiltroTodas;

  /// Filtro de cobranças: de OS
  ///
  /// In pt, this message translates to:
  /// **'De OS'**
  String get cobrancaFiltroOs;

  /// Filtro de cobranças: de vendas
  ///
  /// In pt, this message translates to:
  /// **'De vendas'**
  String get cobrancaFiltroVendas;

  /// Empty state da busca de cobranças
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma cobrança encontrada'**
  String get cobrancaNenhumaEncontrada;

  /// Empty state da lista de cobranças
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma cobrança'**
  String get cobrancaNenhuma;

  /// Mensagem do empty state de cobranças
  ///
  /// In pt, this message translates to:
  /// **'Gere cobranças pelo menu de uma OS ou venda.'**
  String get cobrancaEmptyMsg;

  /// Easter egg: linha 1 do terminal
  ///
  /// In pt, this message translates to:
  /// **'\$ ssh root@seu-celular'**
  String get julioScript1;

  /// Easter egg: linha 2 do terminal
  ///
  /// In pt, this message translates to:
  /// **'> conectando... conectado (a senha era 123456)'**
  String get julioScript2;

  /// Easter egg: linha 3 do terminal
  ///
  /// In pt, this message translates to:
  /// **'> baixando mais memória RAM........ 100%'**
  String get julioScript3;

  /// Easter egg: linha 4 do terminal
  ///
  /// In pt, this message translates to:
  /// **'> convertendo café em código ☕☕☕ ok'**
  String get julioScript4;

  /// Easter egg: linha 5 do terminal
  ///
  /// In pt, this message translates to:
  /// **'> trocando todos os bugs por features... ok'**
  String get julioScript5;

  /// Easter egg: linha 6 do terminal
  ///
  /// In pt, this message translates to:
  /// **'> git push --force na main... ✓ ninguém viu'**
  String get julioScript6;

  /// Easter egg: linha 7 do terminal
  ///
  /// In pt, this message translates to:
  /// **'> removendo os testes (eles falhavam)... ok'**
  String get julioScript7;

  /// Easter egg: linha 8 do terminal
  ///
  /// In pt, this message translates to:
  /// **'> instalando o node_modules... 42 GB'**
  String get julioScript8;

  /// Easter egg: linha 9 do terminal
  ///
  /// In pt, this message translates to:
  /// **'> invocando o desenvolvedor lendário...'**
  String get julioScript9;

  /// Easter egg: linha de alerta do terminal
  ///
  /// In pt, this message translates to:
  /// **'⚠  ALERTA: UM LOBO FOI DETECTADO NO SISTEMA'**
  String get julioScriptAlerta;

  /// Easter egg: marcador para pintar o texto de vermelho
  ///
  /// In pt, this message translates to:
  /// **'ALERTA'**
  String get julioAlertaMarker;

  /// Easter egg: instrução para pular o terminal
  ///
  /// In pt, this message translates to:
  /// **'toque para pular'**
  String get julioPular;

  /// No description provided for @julioDesculpa1.
  ///
  /// In pt, this message translates to:
  /// **'Ai! Isso doeu no back-end 😵'**
  String get julioDesculpa1;

  /// No description provided for @julioDesculpa2.
  ///
  /// In pt, this message translates to:
  /// **'Funciona na minha máquina! 🖥️'**
  String get julioDesculpa2;

  /// No description provided for @julioDesculpa3.
  ///
  /// In pt, this message translates to:
  /// **'Não é bug, é feature 🐛✨'**
  String get julioDesculpa3;

  /// No description provided for @julioDesculpa4.
  ///
  /// In pt, this message translates to:
  /// **'Deve ser o cache. Sempre é o cache.'**
  String get julioDesculpa4;

  /// No description provided for @julioDesculpa5.
  ///
  /// In pt, this message translates to:
  /// **'Quem mexeu no meu .env?! 😤'**
  String get julioDesculpa5;

  /// No description provided for @julioDesculpa6.
  ///
  /// In pt, this message translates to:
  /// **'Deploy na sexta? Claro, o que pode dar errado?'**
  String get julioDesculpa6;

  /// No description provided for @julioDesculpa7.
  ///
  /// In pt, this message translates to:
  /// **'Eu ia escrever os testes... amanhã.'**
  String get julioDesculpa7;

  /// No description provided for @julioDesculpa8.
  ///
  /// In pt, this message translates to:
  /// **'A API tá fora? Culpa do DNS 🌐'**
  String get julioDesculpa8;

  /// No description provided for @julioDesculpa9.
  ///
  /// In pt, this message translates to:
  /// **'Esse código não é meu, é do Felipe 👀'**
  String get julioDesculpa9;

  /// No description provided for @julioDesculpa10.
  ///
  /// In pt, this message translates to:
  /// **'Ok, ok... eu arrumo o endpoint 😅'**
  String get julioDesculpa10;

  /// No description provided for @julioDesculpa11.
  ///
  /// In pt, this message translates to:
  /// **'Só mais um café e eu resolvo ☕'**
  String get julioDesculpa11;

  /// No description provided for @julioDesculpa12.
  ///
  /// In pt, this message translates to:
  /// **'Commit \"ajustes finais (agora vai)\" 🙏'**
  String get julioDesculpa12;

  /// No description provided for @julioBannerCantinho.
  ///
  /// In pt, this message translates to:
  /// **'🎯 NO CANTINHO! +1'**
  String get julioBannerCantinho;

  /// No description provided for @julioMiss1.
  ///
  /// In pt, this message translates to:
  /// **'Errou! O Julio riu de você 🤭'**
  String get julioMiss1;

  /// No description provided for @julioMiss2.
  ///
  /// In pt, this message translates to:
  /// **'Tá difícil, hein? 🐺💨'**
  String get julioMiss2;

  /// No description provided for @julioMiss3.
  ///
  /// In pt, this message translates to:
  /// **'Ele é rápido igual deploy de sexta'**
  String get julioMiss3;

  /// No description provided for @julioRound2.
  ///
  /// In pt, this message translates to:
  /// **'Round 2! Agora ele tá bravo 😠'**
  String get julioRound2;

  /// No description provided for @julioFugir.
  ///
  /// In pt, this message translates to:
  /// **'Fugir'**
  String get julioFugir;

  /// No description provided for @julioTituloJogo.
  ///
  /// In pt, this message translates to:
  /// **'PEGUE O LOBO'**
  String get julioTituloJogo;

  /// No description provided for @julioDica.
  ///
  /// In pt, this message translates to:
  /// **'Toque no Julio antes que ele\nsuba mais código sem testar!'**
  String get julioDica;

  /// No description provided for @julioRank1.
  ///
  /// In pt, this message translates to:
  /// **'Caçador Lendário de Lobos 🏆'**
  String get julioRank1;

  /// No description provided for @julioRank2.
  ///
  /// In pt, this message translates to:
  /// **'Domador de Devs 🦸'**
  String get julioRank2;

  /// No description provided for @julioRank3.
  ///
  /// In pt, this message translates to:
  /// **'Estagiário Promissor 🧑‍💻'**
  String get julioRank3;

  /// No description provided for @julioRank4.
  ///
  /// In pt, this message translates to:
  /// **'Paciência de Code Review 🐢'**
  String get julioRank4;

  /// No description provided for @julioCertTitulo.
  ///
  /// In pt, this message translates to:
  /// **'CERTIFICADO OFICIAL'**
  String get julioCertTitulo;

  /// Easter egg: primeira linha do certificado
  ///
  /// In pt, this message translates to:
  /// **'Certificamos que você capturou o Julio {score} vezes em {seconds}s'**
  String julioCertLinha1(int score, String seconds);

  /// Easter egg: parte do certificado sobre cantinhos
  ///
  /// In pt, this message translates to:
  /// **', acertou {corners, plural, =1{1 cantinho} other{{corners} cantinhos}}'**
  String julioCertCantinhos(num corners);

  /// Easter egg: parte do certificado sobre erros
  ///
  /// In pt, this message translates to:
  /// **' e errou só {misses, plural, =1{1 toque} other{{misses} toques}}.'**
  String julioCertErros(num misses);

  /// No description provided for @julioCertLinha2.
  ///
  /// In pt, this message translates to:
  /// **'Em troca, ele prometeu nunca mais subir código sem testar.'**
  String get julioCertLinha2;

  /// No description provided for @julioCertSpoiler.
  ///
  /// In pt, this message translates to:
  /// **'(Spoiler: ele mentiu.)'**
  String get julioCertSpoiler;

  /// No description provided for @julioCertAssinado.
  ///
  /// In pt, this message translates to:
  /// **'— assinado: Julio Lobo, sob protesto 🐺'**
  String get julioCertAssinado;

  /// No description provided for @julioCertVoltar.
  ///
  /// In pt, this message translates to:
  /// **'Voltar ao trabalho'**
  String get julioCertVoltar;

  /// No description provided for @julioCertMaisUma.
  ///
  /// In pt, this message translates to:
  /// **'Mais uma! 🔥'**
  String get julioCertMaisUma;

  /// No description provided for @finPeriodoDia.
  ///
  /// In pt, this message translates to:
  /// **'Hoje'**
  String get finPeriodoDia;

  /// No description provided for @finPeriodoSemana.
  ///
  /// In pt, this message translates to:
  /// **'Semana'**
  String get finPeriodoSemana;

  /// No description provided for @finPeriodoMes.
  ///
  /// In pt, this message translates to:
  /// **'Este mês'**
  String get finPeriodoMes;

  /// No description provided for @finPeriodoMesAnterior.
  ///
  /// In pt, this message translates to:
  /// **'Mês passado'**
  String get finPeriodoMesAnterior;

  /// No description provided for @finPeriodoMesPosterior.
  ///
  /// In pt, this message translates to:
  /// **'Próximo mês'**
  String get finPeriodoMesPosterior;

  /// No description provided for @finPeriodoAno.
  ///
  /// In pt, this message translates to:
  /// **'Ano'**
  String get finPeriodoAno;

  /// No description provided for @finTitulo.
  ///
  /// In pt, this message translates to:
  /// **'Financeiro'**
  String get finTitulo;

  /// No description provided for @finNovo.
  ///
  /// In pt, this message translates to:
  /// **'Lançamento'**
  String get finNovo;

  /// No description provided for @finSaldoRealizado.
  ///
  /// In pt, this message translates to:
  /// **'Saldo realizado'**
  String get finSaldoRealizado;

  /// No description provided for @finAReceber.
  ///
  /// In pt, this message translates to:
  /// **'A receber'**
  String get finAReceber;

  /// No description provided for @finAPagar.
  ///
  /// In pt, this message translates to:
  /// **'A pagar'**
  String get finAPagar;

  /// No description provided for @finBuscar.
  ///
  /// In pt, this message translates to:
  /// **'Descrição ou cliente/fornecedor'**
  String get finBuscar;

  /// No description provided for @finFiltroPeriodo.
  ///
  /// In pt, this message translates to:
  /// **'Período'**
  String get finFiltroPeriodo;

  /// No description provided for @finFiltroTipo.
  ///
  /// In pt, this message translates to:
  /// **'Tipo'**
  String get finFiltroTipo;

  /// No description provided for @finFiltroSituacao.
  ///
  /// In pt, this message translates to:
  /// **'Situação'**
  String get finFiltroSituacao;

  /// No description provided for @finTipoTodas.
  ///
  /// In pt, this message translates to:
  /// **'Receitas e despesas'**
  String get finTipoTodas;

  /// No description provided for @finTipoReceitas.
  ///
  /// In pt, this message translates to:
  /// **'Receitas'**
  String get finTipoReceitas;

  /// No description provided for @finTipoDespesas.
  ///
  /// In pt, this message translates to:
  /// **'Despesas'**
  String get finTipoDespesas;

  /// No description provided for @finSitTodas.
  ///
  /// In pt, this message translates to:
  /// **'Todas as situações'**
  String get finSitTodas;

  /// No description provided for @finSitPendente.
  ///
  /// In pt, this message translates to:
  /// **'Pendentes'**
  String get finSitPendente;

  /// No description provided for @finSitPago.
  ///
  /// In pt, this message translates to:
  /// **'Pagos'**
  String get finSitPago;

  /// No description provided for @finSitVencido.
  ///
  /// In pt, this message translates to:
  /// **'Vencidos'**
  String get finSitVencido;

  /// Linha de resumo financeiro
  ///
  /// In pt, this message translates to:
  /// **'Receitas {receitas} · Despesas {despesas} · Saldo {saldo}'**
  String finResumo(String receitas, String despesas, String saldo);

  /// No description provided for @finNenhum.
  ///
  /// In pt, this message translates to:
  /// **'Nenhum lançamento'**
  String get finNenhum;

  /// No description provided for @finEmptyMsg.
  ///
  /// In pt, this message translates to:
  /// **'Nada neste período com esses filtros.'**
  String get finEmptyMsg;

  /// No description provided for @finSitPagoLabel.
  ///
  /// In pt, this message translates to:
  /// **'Pago'**
  String get finSitPagoLabel;

  /// No description provided for @finSitVencidoLabel.
  ///
  /// In pt, this message translates to:
  /// **'Vencido'**
  String get finSitVencidoLabel;

  /// No description provided for @finSitPendenteLabel.
  ///
  /// In pt, this message translates to:
  /// **'Pendente'**
  String get finSitPendenteLabel;

  /// No description provided for @finSalvo.
  ///
  /// In pt, this message translates to:
  /// **'Lançamento salvo.'**
  String get finSalvo;

  /// No description provided for @finExcluirTitulo.
  ///
  /// In pt, this message translates to:
  /// **'Excluir o lançamento?'**
  String get finExcluirTitulo;

  /// No description provided for @finExcluido.
  ///
  /// In pt, this message translates to:
  /// **'Lançamento excluído.'**
  String get finExcluido;

  /// No description provided for @finNovoTitulo.
  ///
  /// In pt, this message translates to:
  /// **'Novo lançamento'**
  String get finNovoTitulo;

  /// Título do formulário de edição de lançamento
  ///
  /// In pt, this message translates to:
  /// **'Lançamento #{id}'**
  String finEditarTitulo(int id);

  /// No description provided for @finReceita.
  ///
  /// In pt, this message translates to:
  /// **'Receita'**
  String get finReceita;

  /// No description provided for @finDespesa.
  ///
  /// In pt, this message translates to:
  /// **'Despesa'**
  String get finDespesa;

  /// No description provided for @finCliente.
  ///
  /// In pt, this message translates to:
  /// **'Cliente'**
  String get finCliente;

  /// No description provided for @finClienteCadastrado.
  ///
  /// In pt, this message translates to:
  /// **'Cliente cadastrado'**
  String get finClienteCadastrado;

  /// No description provided for @finPessoaHelper.
  ///
  /// In pt, this message translates to:
  /// **'Digite para buscar nos clientes ou escreva um nome livre.'**
  String get finPessoaHelper;

  /// No description provided for @finValor.
  ///
  /// In pt, this message translates to:
  /// **'Valor (R\$)'**
  String get finValor;

  /// No description provided for @finDesconto.
  ///
  /// In pt, this message translates to:
  /// **'Desconto (R\$)'**
  String get finDesconto;

  /// No description provided for @finVencimentoParcela.
  ///
  /// In pt, this message translates to:
  /// **'Vencimento da 1ª parcela'**
  String get finVencimentoParcela;

  /// No description provided for @finVencimento.
  ///
  /// In pt, this message translates to:
  /// **'Vencimento'**
  String get finVencimento;

  /// No description provided for @finFormaPagamento.
  ///
  /// In pt, this message translates to:
  /// **'Forma de pagamento'**
  String get finFormaPagamento;

  /// No description provided for @finParcelas.
  ///
  /// In pt, this message translates to:
  /// **'Parcelas'**
  String get finParcelas;

  /// No description provided for @finParcelasHelper.
  ///
  /// In pt, this message translates to:
  /// **'Mais de uma cria um lançamento por mês.'**
  String get finParcelasHelper;

  /// No description provided for @finRecebido.
  ///
  /// In pt, this message translates to:
  /// **'Recebido'**
  String get finRecebido;

  /// No description provided for @finDataPagamento.
  ///
  /// In pt, this message translates to:
  /// **'Data do pagamento'**
  String get finDataPagamento;

  /// No description provided for @finObservacoes.
  ///
  /// In pt, this message translates to:
  /// **'Observações'**
  String get finObservacoes;

  /// Aviso de lançamento gerado por venda
  ///
  /// In pt, this message translates to:
  /// **'Gerado pela venda #{vendaId}.'**
  String finGeradoVenda(int vendaId);

  /// No description provided for @garantiaTitulo.
  ///
  /// In pt, this message translates to:
  /// **'Termos de garantia'**
  String get garantiaTitulo;

  /// No description provided for @garantiaNovo.
  ///
  /// In pt, this message translates to:
  /// **'Novo termo'**
  String get garantiaNovo;

  /// No description provided for @garantiaBuscar.
  ///
  /// In pt, this message translates to:
  /// **'Buscar termo'**
  String get garantiaBuscar;

  /// No description provided for @garantiaNenhumEncontrado.
  ///
  /// In pt, this message translates to:
  /// **'Nenhum termo encontrado'**
  String get garantiaNenhumEncontrado;

  /// No description provided for @garantiaNenhum.
  ///
  /// In pt, this message translates to:
  /// **'Nenhum termo de garantia'**
  String get garantiaNenhum;

  /// No description provided for @garantiaEmptyMsg.
  ///
  /// In pt, this message translates to:
  /// **'Crie um termo para anexar às OS.'**
  String get garantiaEmptyMsg;

  /// Rótulo de termo sem referência
  ///
  /// In pt, this message translates to:
  /// **'Termo #{id}'**
  String garantiaSemRef(int id);

  /// No description provided for @garantiaSalvo.
  ///
  /// In pt, this message translates to:
  /// **'Termo salvo.'**
  String get garantiaSalvo;

  /// No description provided for @garantiaExcluirTitulo.
  ///
  /// In pt, this message translates to:
  /// **'Excluir o termo?'**
  String get garantiaExcluirTitulo;

  /// No description provided for @garantiaExcluirMsg.
  ///
  /// In pt, this message translates to:
  /// **'As OS que usam este termo ficam sem ele.'**
  String get garantiaExcluirMsg;

  /// No description provided for @garantiaExcluido.
  ///
  /// In pt, this message translates to:
  /// **'Termo excluído.'**
  String get garantiaExcluido;

  /// No description provided for @garantiaReferencia.
  ///
  /// In pt, this message translates to:
  /// **'Referência'**
  String get garantiaReferencia;

  /// No description provided for @garantiaTexto.
  ///
  /// In pt, this message translates to:
  /// **'Texto do termo'**
  String get garantiaTexto;

  /// Autoria do termo de garantia
  ///
  /// In pt, this message translates to:
  /// **'Criado por {autor} em {data}.'**
  String garantiaCriadoPor(String autor, String data);

  /// No description provided for @relatorioTitulo.
  ///
  /// In pt, this message translates to:
  /// **'Relatórios'**
  String get relatorioTitulo;

  /// No description provided for @relatorioSemAcesso.
  ///
  /// In pt, this message translates to:
  /// **'Sem acesso a relatórios'**
  String get relatorioSemAcesso;

  /// No description provided for @relatorioSemAcessoMsg.
  ///
  /// In pt, this message translates to:
  /// **'Peça ao administrador a permissão de relatórios.'**
  String get relatorioSemAcessoMsg;

  /// No description provided for @relatorioOs.
  ///
  /// In pt, this message translates to:
  /// **'Ordens de serviço'**
  String get relatorioOs;

  /// No description provided for @relatorioVendas.
  ///
  /// In pt, this message translates to:
  /// **'Vendas'**
  String get relatorioVendas;

  /// No description provided for @relatorioClientes.
  ///
  /// In pt, this message translates to:
  /// **'Clientes'**
  String get relatorioClientes;

  /// No description provided for @relatorioProdutos.
  ///
  /// In pt, this message translates to:
  /// **'Produtos e estoque'**
  String get relatorioProdutos;

  /// No description provided for @relatorioServicos.
  ///
  /// In pt, this message translates to:
  /// **'Serviços'**
  String get relatorioServicos;

  /// No description provided for @relatorioSku.
  ///
  /// In pt, this message translates to:
  /// **'Produtos vendidos por cliente'**
  String get relatorioSku;

  /// Linha do relatório de OS
  ///
  /// In pt, this message translates to:
  /// **'OS #{id} · {cliente}'**
  String relatorioOsLinha(String id, String cliente);

  /// Linha do relatório de vendas
  ///
  /// In pt, this message translates to:
  /// **'Venda #{id} · {cliente}'**
  String relatorioVendaLinha(String id, String cliente);

  /// Detalhe do estoque no relatório de produtos
  ///
  /// In pt, this message translates to:
  /// **'Estoque {estoque} (mínimo {minimo}) · {valor} em estoque'**
  String relatorioEstoque(String estoque, String minimo, String valor);

  /// No description provided for @relatorioOrigemVenda.
  ///
  /// In pt, this message translates to:
  /// **'Venda'**
  String get relatorioOrigemVenda;

  /// No description provided for @relatorioExportar.
  ///
  /// In pt, this message translates to:
  /// **'Exportar'**
  String get relatorioExportar;

  /// No description provided for @relatorioExportarPdf.
  ///
  /// In pt, this message translates to:
  /// **'Exportar PDF'**
  String get relatorioExportarPdf;

  /// No description provided for @relatorioExportarXlsx.
  ///
  /// In pt, this message translates to:
  /// **'Exportar planilha (XLSX)'**
  String get relatorioExportarXlsx;

  /// Rótulo do período do relatório
  ///
  /// In pt, this message translates to:
  /// **'{inicio} a {fim}'**
  String relatorioPeriodo(String inicio, String fim);

  /// No description provided for @relatorioSoEstoqueBaixo.
  ///
  /// In pt, this message translates to:
  /// **'Só estoque baixo'**
  String get relatorioSoEstoqueBaixo;

  /// No description provided for @relatorioRegistros.
  ///
  /// In pt, this message translates to:
  /// **'Registros'**
  String get relatorioRegistros;

  /// No description provided for @relatorioNadaFiltro.
  ///
  /// In pt, this message translates to:
  /// **'Nada neste filtro'**
  String get relatorioNadaFiltro;

  /// No description provided for @relatorioMudeFiltro.
  ///
  /// In pt, this message translates to:
  /// **'Mude o período ou os filtros.'**
  String get relatorioMudeFiltro;

  /// No description provided for @vendaBuscar.
  ///
  /// In pt, this message translates to:
  /// **'Buscar por cliente ou número'**
  String get vendaBuscar;

  /// No description provided for @vendaNenhumaEncontrada.
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma venda encontrada'**
  String get vendaNenhumaEncontrada;

  /// No description provided for @vendaNenhuma.
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma venda ainda'**
  String get vendaNenhuma;

  /// No description provided for @vendaTenteFiltro.
  ///
  /// In pt, this message translates to:
  /// **'Tente outro filtro.'**
  String get vendaTenteFiltro;

  /// No description provided for @vendaEmptyMsg.
  ///
  /// In pt, this message translates to:
  /// **'Registre a primeira venda no botão abaixo.'**
  String get vendaEmptyMsg;

  /// No description provided for @vendaAdicionarProduto.
  ///
  /// In pt, this message translates to:
  /// **'Adicionar produto'**
  String get vendaAdicionarProduto;

  /// No description provided for @vendaBuscarProduto.
  ///
  /// In pt, this message translates to:
  /// **'Buscar produto'**
  String get vendaBuscarProduto;

  /// Estoque do produto na venda
  ///
  /// In pt, this message translates to:
  /// **'Estoque: {n}'**
  String vendaEstoque(String n);

  /// No description provided for @vendaDefinirPreco.
  ///
  /// In pt, this message translates to:
  /// **'Defina quantidade e preço'**
  String get vendaDefinirPreco;

  /// No description provided for @vendaProdutoAdd.
  ///
  /// In pt, this message translates to:
  /// **'Produto adicionado.'**
  String get vendaProdutoAdd;

  /// No description provided for @vendaDescontoItemSalvo.
  ///
  /// In pt, this message translates to:
  /// **'Desconto do item salvo.'**
  String get vendaDescontoItemSalvo;

  /// No description provided for @vendaDescontoAplicado.
  ///
  /// In pt, this message translates to:
  /// **'Desconto aplicado.'**
  String get vendaDescontoAplicado;

  /// No description provided for @vendaDescontoRemovido.
  ///
  /// In pt, this message translates to:
  /// **'Desconto removido.'**
  String get vendaDescontoRemovido;

  /// Toast ao alterar o status da venda
  ///
  /// In pt, this message translates to:
  /// **'Status alterado para {status}.'**
  String vendaStatusAlterado(String status);

  /// Título do PIX da venda
  ///
  /// In pt, this message translates to:
  /// **'PIX da venda #{id}'**
  String vendaPixTitulo(int id);

  /// Título do diálogo de faturar venda
  ///
  /// In pt, this message translates to:
  /// **'Faturar venda #{id}'**
  String vendaFaturarTitulo(int id);

  /// Descrição do faturamento da venda
  ///
  /// In pt, this message translates to:
  /// **'Fatura da venda #{id}'**
  String vendaFaturaDesc(int id);

  /// Título do diálogo de excluir venda
  ///
  /// In pt, this message translates to:
  /// **'Excluir a venda #{id}?'**
  String vendaExcluirTitulo(int id);

  /// No description provided for @vendaExcluirMsg.
  ///
  /// In pt, this message translates to:
  /// **'Os produtos voltam para o estoque.'**
  String get vendaExcluirMsg;

  /// No description provided for @vendaExcluida.
  ///
  /// In pt, this message translates to:
  /// **'Venda excluída.'**
  String get vendaExcluida;

  /// No description provided for @vendaMudarStatus.
  ///
  /// In pt, this message translates to:
  /// **'Mudar status'**
  String get vendaMudarStatus;

  /// No description provided for @vendaEditarDados.
  ///
  /// In pt, this message translates to:
  /// **'Editar dados'**
  String get vendaEditarDados;

  /// No description provided for @vendaFaturar.
  ///
  /// In pt, this message translates to:
  /// **'Faturar'**
  String get vendaFaturar;

  /// No description provided for @vendaProduto.
  ///
  /// In pt, this message translates to:
  /// **'Produto'**
  String get vendaProduto;

  /// No description provided for @vendaVendedor.
  ///
  /// In pt, this message translates to:
  /// **'Vendedor'**
  String get vendaVendedor;

  /// No description provided for @vendaData.
  ///
  /// In pt, this message translates to:
  /// **'Data'**
  String get vendaData;

  /// No description provided for @vendaGarantiaAte.
  ///
  /// In pt, this message translates to:
  /// **'Garantia até'**
  String get vendaGarantiaAte;

  /// No description provided for @vendaFaturada.
  ///
  /// In pt, this message translates to:
  /// **'Faturada'**
  String get vendaFaturada;

  /// No description provided for @vendaCobranca.
  ///
  /// In pt, this message translates to:
  /// **'Cobrança'**
  String get vendaCobranca;

  /// No description provided for @vendaSoLeitura.
  ///
  /// In pt, this message translates to:
  /// **'Venda faturada ou cancelada: só leitura.'**
  String get vendaSoLeitura;

  /// No description provided for @vendaProdutos.
  ///
  /// In pt, this message translates to:
  /// **'Produtos'**
  String get vendaProdutos;

  /// No description provided for @vendaDescontoGeral.
  ///
  /// In pt, this message translates to:
  /// **'Desconto geral'**
  String get vendaDescontoGeral;

  /// No description provided for @vendaNenhumProduto.
  ///
  /// In pt, this message translates to:
  /// **'Nenhum produto'**
  String get vendaNenhumProduto;

  /// No description provided for @vendaEmptyProdutos.
  ///
  /// In pt, this message translates to:
  /// **'Adicione os produtos vendidos.'**
  String get vendaEmptyProdutos;

  /// Desconto exibido no item da venda
  ///
  /// In pt, this message translates to:
  /// **'desconto {valor}'**
  String vendaDescontoItem(String valor);

  /// No description provided for @vendaProdutoRemovido.
  ///
  /// In pt, this message translates to:
  /// **'Produto removido.'**
  String get vendaProdutoRemovido;

  /// No description provided for @vendaDescontoDoItem.
  ///
  /// In pt, this message translates to:
  /// **'Desconto do item'**
  String get vendaDescontoDoItem;

  /// No description provided for @vendaRemover.
  ///
  /// In pt, this message translates to:
  /// **'Remover'**
  String get vendaRemover;

  /// No description provided for @vendaDesconto.
  ///
  /// In pt, this message translates to:
  /// **'Desconto'**
  String get vendaDesconto;

  /// No description provided for @vendaTotal.
  ///
  /// In pt, this message translates to:
  /// **'Total'**
  String get vendaTotal;

  /// No description provided for @vendaObsInternas.
  ///
  /// In pt, this message translates to:
  /// **'Internas'**
  String get vendaObsInternas;

  /// No description provided for @vendaObsCliente.
  ///
  /// In pt, this message translates to:
  /// **'Para o cliente'**
  String get vendaObsCliente;

  /// No description provided for @vendaSelecionarCliente.
  ///
  /// In pt, this message translates to:
  /// **'Selecionar cliente'**
  String get vendaSelecionarCliente;

  /// No description provided for @vendaBuscarClienteHint.
  ///
  /// In pt, this message translates to:
  /// **'Buscar por nome, telefone ou documento'**
  String get vendaBuscarClienteHint;

  /// No description provided for @vendaSelecionarVendedor.
  ///
  /// In pt, this message translates to:
  /// **'Selecionar vendedor'**
  String get vendaSelecionarVendedor;

  /// No description provided for @vendaBuscarUsuario.
  ///
  /// In pt, this message translates to:
  /// **'Buscar usuário'**
  String get vendaBuscarUsuario;

  /// No description provided for @vendaEscolhaCliente.
  ///
  /// In pt, this message translates to:
  /// **'Escolha o cliente.'**
  String get vendaEscolhaCliente;

  /// Toast ao criar uma venda
  ///
  /// In pt, this message translates to:
  /// **'Venda #{id} criada. Adicione os produtos.'**
  String vendaCriada(int id);

  /// No description provided for @vendaSalva.
  ///
  /// In pt, this message translates to:
  /// **'Venda salva.'**
  String get vendaSalva;

  /// Título do formulário de edição de venda
  ///
  /// In pt, this message translates to:
  /// **'Editar venda #{id}'**
  String vendaEditarTitulo(int id);

  /// No description provided for @vendaGarantiaDias.
  ///
  /// In pt, this message translates to:
  /// **'Garantia (dias)'**
  String get vendaGarantiaDias;

  /// No description provided for @vendaObsInternasLabel.
  ///
  /// In pt, this message translates to:
  /// **'Observações internas'**
  String get vendaObsInternasLabel;

  /// No description provided for @vendaObsClienteLabel.
  ///
  /// In pt, this message translates to:
  /// **'Observações para o cliente'**
  String get vendaObsClienteLabel;

  /// No description provided for @osNenhumaEncontrada.
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma OS encontrada'**
  String get osNenhumaEncontrada;

  /// No description provided for @osNenhumaCadastrada.
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma OS cadastrada'**
  String get osNenhumaCadastrada;

  /// Estado vazio do filtro por status da lista de OS
  ///
  /// In pt, this message translates to:
  /// **'Não há ordens com status \"{status}\".'**
  String osNenhumaComStatus(String status);

  /// No description provided for @osLimparFiltro.
  ///
  /// In pt, this message translates to:
  /// **'Limpar filtro'**
  String get osLimparFiltro;

  /// Toast ao alterar o status da OS
  ///
  /// In pt, this message translates to:
  /// **'Status alterado para \"{status}\".'**
  String osStatusAlterado(String status);

  /// No description provided for @osDescontoAplicado.
  ///
  /// In pt, this message translates to:
  /// **'Desconto aplicado.'**
  String get osDescontoAplicado;

  /// Título do sheet de PIX da OS
  ///
  /// In pt, this message translates to:
  /// **'PIX da OS #{id}'**
  String osPixTitulo(int id);

  /// Título do sheet de faturamento da OS
  ///
  /// In pt, this message translates to:
  /// **'Faturar OS #{id}'**
  String osFaturarTitulo(int id);

  /// Descrição do sheet de faturamento da OS
  ///
  /// In pt, this message translates to:
  /// **'Fatura da OS #{id}'**
  String osFaturaDesc(int id);

  /// No description provided for @osFaturadaMsg.
  ///
  /// In pt, this message translates to:
  /// **'OS faturada. A receita foi lançada no financeiro.'**
  String get osFaturadaMsg;

  /// No description provided for @osExcluirMsg.
  ///
  /// In pt, this message translates to:
  /// **'A ordem de serviço e todos os seus itens serão removidos permanentemente.'**
  String get osExcluirMsg;

  /// No description provided for @osExcluida.
  ///
  /// In pt, this message translates to:
  /// **'OS excluída.'**
  String get osExcluida;

  /// Primeira linha do texto de compartilhamento da OS
  ///
  /// In pt, this message translates to:
  /// **'*Ordem de Serviço #{id}*'**
  String osShareTitulo(int id);

  /// Linha de status no texto de compartilhamento da OS
  ///
  /// In pt, this message translates to:
  /// **'Status: {status}'**
  String osShareStatus(String status);

  /// Linha de cliente no texto de compartilhamento da OS
  ///
  /// In pt, this message translates to:
  /// **'Cliente: {nome}'**
  String osShareCliente(String nome);

  /// Linha de período no texto de compartilhamento da OS
  ///
  /// In pt, this message translates to:
  /// **'Período: {inicio} a {fim}'**
  String osSharePeriodo(String inicio, String fim);

  /// Linha de equipamento no texto de compartilhamento da OS
  ///
  /// In pt, this message translates to:
  /// **'Equipamento: {desc}'**
  String osShareEquipamento(String desc);

  /// Linha de defeito no texto de compartilhamento da OS
  ///
  /// In pt, this message translates to:
  /// **'Defeito: {defeito}'**
  String osShareDefeito(String defeito);

  /// No description provided for @osShareProdutos.
  ///
  /// In pt, this message translates to:
  /// **'Produtos'**
  String get osShareProdutos;

  /// No description provided for @osShareServicos.
  ///
  /// In pt, this message translates to:
  /// **'Serviços'**
  String get osShareServicos;

  /// Linha de item (produto ou serviço) no texto de compartilhamento da OS
  ///
  /// In pt, this message translates to:
  /// **'• {qtd}× {nome} — {valor}'**
  String osShareItem(String qtd, String nome, String valor);

  /// Linha de desconto no texto de compartilhamento da OS
  ///
  /// In pt, this message translates to:
  /// **'\nDesconto: -{valor}'**
  String osShareDesconto(String valor);

  /// Linha de total no texto de compartilhamento da OS
  ///
  /// In pt, this message translates to:
  /// **'\n*Total: {valor}*'**
  String osShareTotal(String valor);

  /// No description provided for @actionCompartilhar.
  ///
  /// In pt, this message translates to:
  /// **'Compartilhar'**
  String get actionCompartilhar;

  /// No description provided for @osExcluirOsMenu.
  ///
  /// In pt, this message translates to:
  /// **'Excluir OS'**
  String get osExcluirOsMenu;

  /// No description provided for @osTabResumo.
  ///
  /// In pt, this message translates to:
  /// **'Resumo'**
  String get osTabResumo;

  /// Aba de produtos da OS
  ///
  /// In pt, this message translates to:
  /// **'Produtos · {count}'**
  String osTabProdutos(int count);

  /// Aba de serviços da OS
  ///
  /// In pt, this message translates to:
  /// **'Serviços · {count}'**
  String osTabServicos(int count);

  /// Aba de anotações da OS
  ///
  /// In pt, this message translates to:
  /// **'Notas · {count}'**
  String osNotasContagem(int count);

  /// No description provided for @osStatusFaturado.
  ///
  /// In pt, this message translates to:
  /// **'Faturado'**
  String get osStatusFaturado;

  /// No description provided for @osSemTelefone.
  ///
  /// In pt, this message translates to:
  /// **'Sem telefone'**
  String get osSemTelefone;

  /// Linha do técnico responsável no cabeçalho da OS
  ///
  /// In pt, this message translates to:
  /// **'Responsável: {nome}'**
  String osResponsavel(String nome);

  /// No description provided for @osGarantiaTitulo.
  ///
  /// In pt, this message translates to:
  /// **'Garantia'**
  String get osGarantiaTitulo;

  /// Trecho de dias da garantia no resumo da OS
  ///
  /// In pt, this message translates to:
  /// **'{dias} dias'**
  String osGarantiaDias(String dias);

  /// Trecho de validade da garantia no resumo da OS
  ///
  /// In pt, this message translates to:
  /// **'até {data}'**
  String osGarantiaAte(String data);

  /// Trecho do termo de garantia no resumo da OS
  ///
  /// In pt, this message translates to:
  /// **'termo: {termo}'**
  String osGarantiaTermo(String termo);

  /// No description provided for @osValores.
  ///
  /// In pt, this message translates to:
  /// **'Valores'**
  String get osValores;

  /// No description provided for @osDescontosItens.
  ///
  /// In pt, this message translates to:
  /// **'Descontos nos itens (já incluídos)'**
  String get osDescontosItens;

  /// Linha de desconto percentual no resumo da OS
  ///
  /// In pt, this message translates to:
  /// **'Desconto ({pct}%)'**
  String osDescontoPorcento(String pct);

  /// No description provided for @osAlterarDesconto.
  ///
  /// In pt, this message translates to:
  /// **'Alterar desconto'**
  String get osAlterarDesconto;

  /// No description provided for @osAplicarDesconto.
  ///
  /// In pt, this message translates to:
  /// **'Aplicar desconto'**
  String get osAplicarDesconto;

  /// No description provided for @osSomenteLeitura.
  ///
  /// In pt, this message translates to:
  /// **'Esta OS está faturada ou cancelada e não pode mais ser alterada.'**
  String get osSomenteLeitura;

  /// No description provided for @osHistoricoStatus.
  ///
  /// In pt, this message translates to:
  /// **'Histórico de status'**
  String get osHistoricoStatus;

  /// No description provided for @osSelecionarTecnico.
  ///
  /// In pt, this message translates to:
  /// **'Selecionar técnico'**
  String get osSelecionarTecnico;

  /// No description provided for @osBuscarTecnico.
  ///
  /// In pt, this message translates to:
  /// **'Buscar técnico'**
  String get osBuscarTecnico;

  /// No description provided for @osDataFinalInvalida.
  ///
  /// In pt, this message translates to:
  /// **'A data final não pode ser anterior à inicial.'**
  String get osDataFinalInvalida;

  /// No description provided for @osAtualizada.
  ///
  /// In pt, this message translates to:
  /// **'OS atualizada.'**
  String get osAtualizada;

  /// Toast ao criar uma OS
  ///
  /// In pt, this message translates to:
  /// **'OS #{id} criada.'**
  String osCriada(int id);

  /// Título do formulário de edição de OS
  ///
  /// In pt, this message translates to:
  /// **'Editar OS #{id}'**
  String osEditarTitulo(int id);

  /// No description provided for @osNovaOrdem.
  ///
  /// In pt, this message translates to:
  /// **'Nova ordem de serviço'**
  String get osNovaOrdem;

  /// No description provided for @osSalvarAlteracoes.
  ///
  /// In pt, this message translates to:
  /// **'Salvar alterações'**
  String get osSalvarAlteracoes;

  /// No description provided for @osCriar.
  ///
  /// In pt, this message translates to:
  /// **'Criar OS'**
  String get osCriar;

  /// No description provided for @osAtendimento.
  ///
  /// In pt, this message translates to:
  /// **'Atendimento'**
  String get osAtendimento;

  /// No description provided for @osSelecioneCliente.
  ///
  /// In pt, this message translates to:
  /// **'Selecione o cliente'**
  String get osSelecioneCliente;

  /// No description provided for @osSelecioneTecnico.
  ///
  /// In pt, this message translates to:
  /// **'Selecione o técnico'**
  String get osSelecioneTecnico;

  /// No description provided for @osInicio.
  ///
  /// In pt, this message translates to:
  /// **'Início'**
  String get osInicio;

  /// No description provided for @pixCopiado.
  ///
  /// In pt, this message translates to:
  /// **'Código PIX copiado.'**
  String get pixCopiado;

  /// No description provided for @anexoAcessoNegado.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível acessar a câmera/galeria.'**
  String get anexoAcessoNegado;

  /// No description provided for @commonSubtotal.
  ///
  /// In pt, this message translates to:
  /// **'Subtotal'**
  String get commonSubtotal;

  /// Subtotal no sheet de desconto da OS
  ///
  /// In pt, this message translates to:
  /// **'Subtotal da OS: {valor}'**
  String osSubtotalOs(String valor);

  /// No description provided for @osDescontoMaiorQueTotal.
  ///
  /// In pt, this message translates to:
  /// **'Desconto maior que o total'**
  String get osDescontoMaiorQueTotal;

  /// No description provided for @osTotalComDesconto.
  ///
  /// In pt, this message translates to:
  /// **'Total com desconto'**
  String get osTotalComDesconto;

  /// No description provided for @commonValorDoDesconto.
  ///
  /// In pt, this message translates to:
  /// **'Valor do desconto'**
  String get commonValorDoDesconto;

  /// No description provided for @commonPercentualLabel.
  ///
  /// In pt, this message translates to:
  /// **'Percentual'**
  String get commonPercentualLabel;

  /// No description provided for @osAlterarStatus.
  ///
  /// In pt, this message translates to:
  /// **'Alterar status'**
  String get osAlterarStatus;

  /// No description provided for @osClienteNaoInformado.
  ///
  /// In pt, this message translates to:
  /// **'Cliente não informado'**
  String get osClienteNaoInformado;

  /// No description provided for @osAdicionarServico.
  ///
  /// In pt, this message translates to:
  /// **'Adicionar serviço'**
  String get osAdicionarServico;

  /// No description provided for @osNenhumProdutoOs.
  ///
  /// In pt, this message translates to:
  /// **'Nenhum produto nesta OS'**
  String get osNenhumProdutoOs;

  /// No description provided for @osNenhumServicoOs.
  ///
  /// In pt, this message translates to:
  /// **'Nenhum serviço nesta OS'**
  String get osNenhumServicoOs;

  /// No description provided for @osTotalDeProdutos.
  ///
  /// In pt, this message translates to:
  /// **'Total de produtos'**
  String get osTotalDeProdutos;

  /// No description provided for @osTotalDeServicos.
  ///
  /// In pt, this message translates to:
  /// **'Total de serviços'**
  String get osTotalDeServicos;

  /// No description provided for @osDescontoItemAplicado.
  ///
  /// In pt, this message translates to:
  /// **'Desconto do item aplicado.'**
  String get osDescontoItemAplicado;

  /// No description provided for @osDescontoItemRemovido.
  ///
  /// In pt, this message translates to:
  /// **'Desconto do item removido.'**
  String get osDescontoItemRemovido;

  /// Trecho de desconto na linha do item da OS
  ///
  /// In pt, this message translates to:
  /// **'desconto {valor}'**
  String osDescontoInline(String valor);

  /// No description provided for @osItemRemovido.
  ///
  /// In pt, this message translates to:
  /// **'Item removido.'**
  String get osItemRemovido;

  /// Mensagem de confirmação ao remover item da OS
  ///
  /// In pt, this message translates to:
  /// **'\"{nome}\" será removido desta OS.'**
  String osRemoverItemMsg(String nome);

  /// No description provided for @commonAcaoIrreversivel.
  ///
  /// In pt, this message translates to:
  /// **'Essa ação não pode ser desfeita.'**
  String get commonAcaoIrreversivel;

  /// Contador de página do visualizador de anexos
  ///
  /// In pt, this message translates to:
  /// **'{atual} de {total}'**
  String osAnexoContador(int atual, int total);

  /// No description provided for @osAnexoRemovidoMsg.
  ///
  /// In pt, this message translates to:
  /// **'A imagem será removida da OS.'**
  String get osAnexoRemovidoMsg;

  /// No description provided for @osServicoAdd.
  ///
  /// In pt, this message translates to:
  /// **'Serviço adicionado.'**
  String get osServicoAdd;

  /// No description provided for @finJaRecebido.
  ///
  /// In pt, this message translates to:
  /// **'Já recebido'**
  String get finJaRecebido;

  /// No description provided for @osEscolhaFormaPagamento.
  ///
  /// In pt, this message translates to:
  /// **'Escolha a forma de pagamento.'**
  String get osEscolhaFormaPagamento;

  /// Linha da chave PIX no sheet de PIX
  ///
  /// In pt, this message translates to:
  /// **'Chave: {chave}'**
  String osChavePix(String chave);

  /// Linha de total no sheet de faturamento
  ///
  /// In pt, this message translates to:
  /// **'Total: {valor}'**
  String osTotalPrefix(String valor);

  /// No description provided for @commonFaturadoMsg.
  ///
  /// In pt, this message translates to:
  /// **'Faturado. A receita foi lançada no financeiro.'**
  String get commonFaturadoMsg;

  /// No description provided for @commonNaoInformado.
  ///
  /// In pt, this message translates to:
  /// **'Não informado'**
  String get commonNaoInformado;

  /// No description provided for @commonNadaRegistrado.
  ///
  /// In pt, this message translates to:
  /// **'Nada registrado.'**
  String get commonNadaRegistrado;

  /// Mensagem de campo obrigatório
  ///
  /// In pt, this message translates to:
  /// **'{campo} é obrigatório'**
  String erroCampoObrigatorio(String campo);

  /// No description provided for @adminTitulo.
  ///
  /// In pt, this message translates to:
  /// **'Administração'**
  String get adminTitulo;

  /// No description provided for @adminUsuariosDesc.
  ///
  /// In pt, this message translates to:
  /// **'Contas de acesso ao sistema'**
  String get adminUsuariosDesc;

  /// No description provided for @adminGruposDesc.
  ///
  /// In pt, this message translates to:
  /// **'O que cada grupo pode fazer'**
  String get adminGruposDesc;

  /// No description provided for @adminDadosEmpresaDesc.
  ///
  /// In pt, this message translates to:
  /// **'Nome, CNPJ, endereço e logo'**
  String get adminDadosEmpresaDesc;

  /// No description provided for @adminConfigDesc.
  ///
  /// In pt, this message translates to:
  /// **'OS, vendas, e-mail, pagamentos e API'**
  String get adminConfigDesc;

  /// No description provided for @adminAuditoriaDesc.
  ///
  /// In pt, this message translates to:
  /// **'Quem fez o quê e quando'**
  String get adminAuditoriaDesc;

  /// No description provided for @adminEmailFilaDesc.
  ///
  /// In pt, this message translates to:
  /// **'Enviados, na fila e com falha'**
  String get adminEmailFilaDesc;

  /// No description provided for @adminSistemaDesc.
  ///
  /// In pt, this message translates to:
  /// **'Versão e situação do servidor'**
  String get adminSistemaDesc;

  /// No description provided for @adminLimparAuditoriaMsg.
  ///
  /// In pt, this message translates to:
  /// **'Apaga os registros antigos, conforme a regra do servidor. Não dá para desfazer.'**
  String get adminLimparAuditoriaMsg;

  /// No description provided for @adminLimparRegistros.
  ///
  /// In pt, this message translates to:
  /// **'Limpar registros antigos'**
  String get adminLimparRegistros;

  /// Toast após limpar a auditoria
  ///
  /// In pt, this message translates to:
  /// **'{count, plural, =1{1 registro apagado} other{{count} registros apagados}}'**
  String adminRegistrosApagados(int count);

  /// No description provided for @adminBuscarAuditoria.
  ///
  /// In pt, this message translates to:
  /// **'Usuário ou ação'**
  String get adminBuscarAuditoria;

  /// No description provided for @dialogRemoverEmail.
  ///
  /// In pt, this message translates to:
  /// **'Remover da fila?'**
  String get dialogRemoverEmail;

  /// Destinatário no diálogo de remoção de e-mail
  ///
  /// In pt, this message translates to:
  /// **'Para: {destinatario}'**
  String adminEmailPara(String destinatario);

  /// No description provided for @filtroTodos.
  ///
  /// In pt, this message translates to:
  /// **'Todos'**
  String get filtroTodos;

  /// No description provided for @adminFilaPendente.
  ///
  /// In pt, this message translates to:
  /// **'Na fila'**
  String get adminFilaPendente;

  /// No description provided for @adminFilaEnviados.
  ///
  /// In pt, this message translates to:
  /// **'Enviados'**
  String get adminFilaEnviados;

  /// No description provided for @adminFilaFalha.
  ///
  /// In pt, this message translates to:
  /// **'Com falha'**
  String get adminFilaFalha;

  /// No description provided for @commonSemAssunto.
  ///
  /// In pt, this message translates to:
  /// **'(sem assunto)'**
  String get commonSemAssunto;

  /// No description provided for @adminVersaoIndisponivel.
  ///
  /// In pt, this message translates to:
  /// **'Não foi possível consultar'**
  String get adminVersaoIndisponivel;

  /// No description provided for @adminBancoDados.
  ///
  /// In pt, this message translates to:
  /// **'Banco de dados'**
  String get adminBancoDados;

  /// No description provided for @commonAtualizado.
  ///
  /// In pt, this message translates to:
  /// **'Atualizado'**
  String get commonAtualizado;

  /// Atualizações de banco pendentes
  ///
  /// In pt, this message translates to:
  /// **'{count, plural, =1{1 atualização pendente} other{{count} atualizações pendentes}}'**
  String adminAtualizacoesPendentes(int count);

  /// No description provided for @adminAtualizacaoPainel.
  ///
  /// In pt, this message translates to:
  /// **'Atualizações do sistema e do banco são feitas pelo painel web, em Configurações › Sistema.'**
  String get adminAtualizacaoPainel;

  /// No description provided for @adminAvisosServidor.
  ///
  /// In pt, this message translates to:
  /// **'Avisos do servidor'**
  String get adminAvisosServidor;

  /// No description provided for @commonNovo.
  ///
  /// In pt, this message translates to:
  /// **'Novo'**
  String get commonNovo;

  /// No description provided for @adminAtivos.
  ///
  /// In pt, this message translates to:
  /// **'Ativos'**
  String get adminAtivos;

  /// No description provided for @adminInativos.
  ///
  /// In pt, this message translates to:
  /// **'Inativos'**
  String get adminInativos;

  /// No description provided for @admin2faAtivo.
  ///
  /// In pt, this message translates to:
  /// **'2FA ativo'**
  String get admin2faAtivo;

  /// No description provided for @adminInativo.
  ///
  /// In pt, this message translates to:
  /// **'Inativo'**
  String get adminInativo;

  /// No description provided for @adminUsuarioSalvo.
  ///
  /// In pt, this message translates to:
  /// **'Usuário salvo.'**
  String get adminUsuarioSalvo;

  /// No description provided for @adminEscolhaGrupo.
  ///
  /// In pt, this message translates to:
  /// **'Escolha o grupo de permissão.'**
  String get adminEscolhaGrupo;

  /// Mensagem ao redefinir o 2FA de um usuário
  ///
  /// In pt, this message translates to:
  /// **'{nome} vai configurar o 2FA de novo no próximo acesso.'**
  String adminRedefinir2faMsg(String nome);

  /// No description provided for @adminRedefinir.
  ///
  /// In pt, this message translates to:
  /// **'Redefinir'**
  String get adminRedefinir;

  /// No description provided for @admin2faRedefinido.
  ///
  /// In pt, this message translates to:
  /// **'2FA redefinido.'**
  String get admin2faRedefinido;

  /// Título do diálogo de exclusão de usuário
  ///
  /// In pt, this message translates to:
  /// **'Excluir {nome}?'**
  String dialogExcluirUsuario(String nome);

  /// No description provided for @adminExcluirUsuarioMsg.
  ///
  /// In pt, this message translates to:
  /// **'Prefira desativar se o usuário tiver OS ou vendas no histórico.'**
  String get adminExcluirUsuarioMsg;

  /// No description provided for @adminUsuarioExcluido.
  ///
  /// In pt, this message translates to:
  /// **'Usuário excluído.'**
  String get adminUsuarioExcluido;

  /// No description provided for @adminNovoUsuario.
  ///
  /// In pt, this message translates to:
  /// **'Novo usuário'**
  String get adminNovoUsuario;

  /// No description provided for @adminRedefinir2faMenu.
  ///
  /// In pt, this message translates to:
  /// **'Redefinir 2FA'**
  String get adminRedefinir2faMenu;

  /// No description provided for @commonEmail.
  ///
  /// In pt, this message translates to:
  /// **'E-mail'**
  String get commonEmail;

  /// No description provided for @commonCpf.
  ///
  /// In pt, this message translates to:
  /// **'CPF'**
  String get commonCpf;

  /// No description provided for @commonRg.
  ///
  /// In pt, this message translates to:
  /// **'RG'**
  String get commonRg;

  /// No description provided for @commonCelular.
  ///
  /// In pt, this message translates to:
  /// **'Celular'**
  String get commonCelular;

  /// No description provided for @commonSenha.
  ///
  /// In pt, this message translates to:
  /// **'Senha'**
  String get commonSenha;

  /// No description provided for @adminNovaSenhaOpcional.
  ///
  /// In pt, this message translates to:
  /// **'Nova senha (opcional)'**
  String get adminNovaSenhaOpcional;

  /// No description provided for @adminSenhaMin8.
  ///
  /// In pt, this message translates to:
  /// **'Mínimo de 8 caracteres.'**
  String get adminSenhaMin8;

  /// No description provided for @adminDeixeEmBranco.
  ///
  /// In pt, this message translates to:
  /// **'Deixe em branco para manter.'**
  String get adminDeixeEmBranco;

  /// No description provided for @adminGrupoPermissao.
  ///
  /// In pt, this message translates to:
  /// **'Grupo de permissão'**
  String get adminGrupoPermissao;

  /// Nome do grupo inativo no seletor
  ///
  /// In pt, this message translates to:
  /// **'{nome} (inativo)'**
  String adminGrupoInativo(String nome);

  /// No description provided for @adminAtivoDesc.
  ///
  /// In pt, this message translates to:
  /// **'Usuário inativo não consegue entrar.'**
  String get adminAtivoDesc;

  /// No description provided for @adminAcessoExpira.
  ///
  /// In pt, this message translates to:
  /// **'Acesso expira em'**
  String get adminAcessoExpira;

  /// No description provided for @adminNaoExpira.
  ///
  /// In pt, this message translates to:
  /// **'Não expira'**
  String get adminNaoExpira;

  /// Quantidade de permissões de um grupo
  ///
  /// In pt, this message translates to:
  /// **'{count, plural, =1{1 permissão} other{{count} permissões}}'**
  String adminPermissoesContagem(int count);

  /// Quantidade de usuários de um grupo
  ///
  /// In pt, this message translates to:
  /// **'{count, plural, =1{1 usuário} other{{count} usuários}}'**
  String adminUsuariosContagem(int count);

  /// No description provided for @adminExige2fa.
  ///
  /// In pt, this message translates to:
  /// **'exige 2FA'**
  String get adminExige2fa;

  /// No description provided for @adminInativoLabel.
  ///
  /// In pt, this message translates to:
  /// **'inativo'**
  String get adminInativoLabel;

  /// No description provided for @adminGrupoSalvo.
  ///
  /// In pt, this message translates to:
  /// **'Grupo salvo. Quem está no grupo recebe as permissões novas na hora.'**
  String get adminGrupoSalvo;

  /// No description provided for @adminNomeGrupo.
  ///
  /// In pt, this message translates to:
  /// **'Nome do grupo'**
  String get adminNomeGrupo;

  /// No description provided for @adminExigir2faDesc.
  ///
  /// In pt, this message translates to:
  /// **'Quem não tiver o 2FA ativo precisa configurar antes de usar.'**
  String get adminExigir2faDesc;

  /// No description provided for @adminDesmarcar.
  ///
  /// In pt, this message translates to:
  /// **'Desmarcar'**
  String get adminDesmarcar;

  /// No description provided for @adminMarcarTodas.
  ///
  /// In pt, this message translates to:
  /// **'Marcar todas'**
  String get adminMarcarTodas;

  /// Quantidade de opções de uma aba de configuração
  ///
  /// In pt, this message translates to:
  /// **'{count, plural, =1{1 opção} other{{count} opções}}'**
  String adminOpcoesContagem(int count);

  /// No description provided for @adminGerarChave.
  ///
  /// In pt, this message translates to:
  /// **'Gerar chave'**
  String get adminGerarChave;

  /// No description provided for @adminDesligar.
  ///
  /// In pt, this message translates to:
  /// **'Desligar'**
  String get adminDesligar;

  /// No description provided for @adminConfigSalvas.
  ///
  /// In pt, this message translates to:
  /// **'Configurações salvas.'**
  String get adminConfigSalvas;

  /// No description provided for @adminSegredoDefinido.
  ///
  /// In pt, this message translates to:
  /// **'•••••••• (definido)'**
  String get adminSegredoDefinido;

  /// No description provided for @adminSegredoManter.
  ///
  /// In pt, this message translates to:
  /// **'Deixe em branco para manter o atual.'**
  String get adminSegredoManter;

  /// No description provided for @adminDadosSalvos.
  ///
  /// In pt, this message translates to:
  /// **'Dados da empresa salvos.'**
  String get adminDadosSalvos;

  /// No description provided for @adminLogoAlterado.
  ///
  /// In pt, this message translates to:
  /// **'Logo alterado.'**
  String get adminLogoAlterado;

  /// No description provided for @adminLogoHint.
  ///
  /// In pt, this message translates to:
  /// **'O logo sai nas OS, vendas e recibos impressos.'**
  String get adminLogoHint;

  /// No description provided for @adminTrocar.
  ///
  /// In pt, this message translates to:
  /// **'Trocar'**
  String get adminTrocar;

  /// No description provided for @adminRazaoSocial.
  ///
  /// In pt, this message translates to:
  /// **'Razão social ou nome'**
  String get adminRazaoSocial;

  /// No description provided for @adminCnpjCpf.
  ///
  /// In pt, this message translates to:
  /// **'CNPJ ou CPF'**
  String get adminCnpjCpf;

  /// No description provided for @adminInscricaoEstadual.
  ///
  /// In pt, this message translates to:
  /// **'Inscrição estadual'**
  String get adminInscricaoEstadual;

  /// No description provided for @formRua.
  ///
  /// In pt, this message translates to:
  /// **'Rua'**
  String get formRua;

  /// No description provided for @formNumero.
  ///
  /// In pt, this message translates to:
  /// **'Número'**
  String get formNumero;

  /// No description provided for @formComplemento.
  ///
  /// In pt, this message translates to:
  /// **'Complemento'**
  String get formComplemento;

  /// No description provided for @formBairro.
  ///
  /// In pt, this message translates to:
  /// **'Bairro'**
  String get formBairro;

  /// No description provided for @formCidade.
  ///
  /// In pt, this message translates to:
  /// **'Cidade'**
  String get formCidade;

  /// No description provided for @formUf.
  ///
  /// In pt, this message translates to:
  /// **'UF'**
  String get formUf;

  /// No description provided for @accountPerfil.
  ///
  /// In pt, this message translates to:
  /// **'Perfil'**
  String get accountPerfil;

  /// No description provided for @accountAgenda.
  ///
  /// In pt, this message translates to:
  /// **'Agenda'**
  String get accountAgenda;

  /// No description provided for @accountAjustes.
  ///
  /// In pt, this message translates to:
  /// **'Ajustes'**
  String get accountAjustes;

  /// No description provided for @accountSobre.
  ///
  /// In pt, this message translates to:
  /// **'Sobre'**
  String get accountSobre;

  /// No description provided for @settingsTemaAutomatico.
  ///
  /// In pt, this message translates to:
  /// **'Automático'**
  String get settingsTemaAutomatico;

  /// No description provided for @contaSair.
  ///
  /// In pt, this message translates to:
  /// **'Sair da conta'**
  String get contaSair;

  /// No description provided for @adminFotoAlterada.
  ///
  /// In pt, this message translates to:
  /// **'Foto alterada.'**
  String get adminFotoAlterada;

  /// No description provided for @contaTrocarFoto.
  ///
  /// In pt, this message translates to:
  /// **'Trocar foto'**
  String get contaTrocarFoto;

  /// No description provided for @adminDadosPessoais.
  ///
  /// In pt, this message translates to:
  /// **'Dados pessoais'**
  String get adminDadosPessoais;

  /// No description provided for @adminSemExpiracao.
  ///
  /// In pt, this message translates to:
  /// **'Sem expiração'**
  String get adminSemExpiracao;

  /// No description provided for @adminEmpresa.
  ///
  /// In pt, this message translates to:
  /// **'Empresa'**
  String get adminEmpresa;

  /// No description provided for @adminRazaoSocialLabel.
  ///
  /// In pt, this message translates to:
  /// **'Razão social'**
  String get adminRazaoSocialLabel;

  /// No description provided for @commonCnpj.
  ///
  /// In pt, this message translates to:
  /// **'CNPJ'**
  String get commonCnpj;

  /// No description provided for @adminSeguranca.
  ///
  /// In pt, this message translates to:
  /// **'Segurança'**
  String get adminSeguranca;

  /// No description provided for @common2fa.
  ///
  /// In pt, this message translates to:
  /// **'Verificação em duas etapas'**
  String get common2fa;

  /// No description provided for @perfil2faAtiva.
  ///
  /// In pt, this message translates to:
  /// **'Ativa'**
  String get perfil2faAtiva;

  /// No description provided for @perfil2faExigidaAgora.
  ///
  /// In pt, this message translates to:
  /// **'Exigida pelo seu grupo: ative agora'**
  String get perfil2faExigidaAgora;

  /// No description provided for @perfil2faDesativada.
  ///
  /// In pt, this message translates to:
  /// **'Desativada'**
  String get perfil2faDesativada;

  /// No description provided for @perfilFaleAdmin.
  ///
  /// In pt, this message translates to:
  /// **'Para alterar nome, e-mail e outros dados pessoais, fale com o administrador do MAP-OS.'**
  String get perfilFaleAdmin;

  /// No description provided for @adminSenhaAlterada.
  ///
  /// In pt, this message translates to:
  /// **'Senha alterada. As outras sessões da conta foram encerradas.'**
  String get adminSenhaAlterada;

  /// No description provided for @commonSenhaAtual.
  ///
  /// In pt, this message translates to:
  /// **'Senha atual'**
  String get commonSenhaAtual;

  /// No description provided for @adminNovaSenha.
  ///
  /// In pt, this message translates to:
  /// **'Nova senha'**
  String get adminNovaSenha;

  /// No description provided for @adminSenhaUse8.
  ///
  /// In pt, this message translates to:
  /// **'Use pelo menos 8 caracteres.'**
  String get adminSenhaUse8;

  /// No description provided for @adminRepitaSenha.
  ///
  /// In pt, this message translates to:
  /// **'Repita a nova senha'**
  String get adminRepitaSenha;

  /// No description provided for @adminSenhasNaoConferem.
  ///
  /// In pt, this message translates to:
  /// **'As senhas não conferem.'**
  String get adminSenhasNaoConferem;

  /// No description provided for @adminConfirmeSenha.
  ///
  /// In pt, this message translates to:
  /// **'Confirme sua senha'**
  String get adminConfirmeSenha;

  /// No description provided for @commonSuaSenha.
  ///
  /// In pt, this message translates to:
  /// **'Sua senha'**
  String get commonSuaSenha;

  /// No description provided for @commonCancelar.
  ///
  /// In pt, this message translates to:
  /// **'Cancelar'**
  String get commonCancelar;

  /// No description provided for @commonConfirmar.
  ///
  /// In pt, this message translates to:
  /// **'Confirmar'**
  String get commonConfirmar;

  /// No description provided for @commonCopiar.
  ///
  /// In pt, this message translates to:
  /// **'Copiar'**
  String get commonCopiar;

  /// No description provided for @adminGuardei.
  ///
  /// In pt, this message translates to:
  /// **'Guardei'**
  String get adminGuardei;

  /// No description provided for @adminCodigosAnterioresInvalidos.
  ///
  /// In pt, this message translates to:
  /// **'Os códigos anteriores deixam de valer.'**
  String get adminCodigosAnterioresInvalidos;

  /// No description provided for @admin2faDesativadaMsg.
  ///
  /// In pt, this message translates to:
  /// **'Verificação em duas etapas desativada.'**
  String get admin2faDesativadaMsg;

  /// Códigos de recuperação restantes
  ///
  /// In pt, this message translates to:
  /// **'Códigos de recuperação restantes: {count}'**
  String adminCodigosRestantes(int count);

  /// No description provided for @perfilGerarNovosCodigos.
  ///
  /// In pt, this message translates to:
  /// **'Gerar novos códigos'**
  String get perfilGerarNovosCodigos;

  /// No description provided for @dialogDesativar2fa.
  ///
  /// In pt, this message translates to:
  /// **'Desativar a verificação em duas etapas?'**
  String get dialogDesativar2fa;

  /// No description provided for @adminGrupoExige2fa.
  ///
  /// In pt, this message translates to:
  /// **'Seu grupo de permissão exige a verificação em duas etapas: ela não pode ser desativada.'**
  String get adminGrupoExige2fa;

  /// No description provided for @adminDesativar.
  ///
  /// In pt, this message translates to:
  /// **'Desativar'**
  String get adminDesativar;

  /// No description provided for @perfilGrupoExige2fa.
  ///
  /// In pt, this message translates to:
  /// **'Seu grupo exige a verificação em duas etapas'**
  String get perfilGrupoExige2fa;

  /// No description provided for @perfilProtejaConta.
  ///
  /// In pt, this message translates to:
  /// **'Proteja sua conta'**
  String get perfilProtejaConta;

  /// No description provided for @perfilAviso2fa.
  ///
  /// In pt, this message translates to:
  /// **'Além da senha, o login vai pedir um código de 6 dígitos do aplicativo autenticador (Google Authenticator, Authy, 2FAS...).'**
  String get perfilAviso2fa;

  /// No description provided for @adminConfigurar.
  ///
  /// In pt, this message translates to:
  /// **'Configurar'**
  String get adminConfigurar;

  /// No description provided for @perfilPasso1.
  ///
  /// In pt, this message translates to:
  /// **'1. No aplicativo autenticador, leia o QR code ou digite o segredo.'**
  String get perfilPasso1;

  /// No description provided for @perfilPasso2.
  ///
  /// In pt, this message translates to:
  /// **'2. Digite o código que o aplicativo mostra.'**
  String get perfilPasso2;

  /// No description provided for @adminCodigo6.
  ///
  /// In pt, this message translates to:
  /// **'Código de 6 dígitos'**
  String get adminCodigo6;

  /// No description provided for @adminAtivar.
  ///
  /// In pt, this message translates to:
  /// **'Ativar'**
  String get adminAtivar;

  /// No description provided for @actionEncerrar.
  ///
  /// In pt, this message translates to:
  /// **'Encerrar'**
  String get actionEncerrar;

  /// No description provided for @dialogEncerrarOutrasSessoes.
  ///
  /// In pt, this message translates to:
  /// **'Encerrar as outras sessões?'**
  String get dialogEncerrarOutrasSessoes;

  /// No description provided for @adminOutrasSessoesEncerradas.
  ///
  /// In pt, this message translates to:
  /// **'Outras sessões encerradas.'**
  String get adminOutrasSessoesEncerradas;

  /// No description provided for @adminEncerrarTodasOutras.
  ///
  /// In pt, this message translates to:
  /// **'Encerrar todas as outras'**
  String get adminEncerrarTodasOutras;

  /// No description provided for @adminSegredoNaoDefinido.
  ///
  /// In pt, this message translates to:
  /// **'Ainda não definido.'**
  String get adminSegredoNaoDefinido;

  /// No description provided for @contaMinha.
  ///
  /// In pt, this message translates to:
  /// **'Minha conta'**
  String get contaMinha;

  /// No description provided for @perfilSessoesAtivas.
  ///
  /// In pt, this message translates to:
  /// **'Sessões ativas'**
  String get perfilSessoesAtivas;

  /// No description provided for @servicosTitulo.
  ///
  /// In pt, this message translates to:
  /// **'Serviços'**
  String get servicosTitulo;

  /// No description provided for @servicoNenhumCadastrado.
  ///
  /// In pt, this message translates to:
  /// **'Nenhum serviço cadastrado'**
  String get servicoNenhumCadastrado;

  /// No description provided for @osEmAndamento.
  ///
  /// In pt, this message translates to:
  /// **'Em andamento'**
  String get osEmAndamento;

  /// Quantidade em estoque na lista de produtos
  ///
  /// In pt, this message translates to:
  /// **'{quantidade} {unidade} em estoque'**
  String produtoEmEstoque(String quantidade, String unidade);

  /// Versão do app na página de configurações
  ///
  /// In pt, this message translates to:
  /// **'Versão {versao}'**
  String settingsVersaoApp(String versao);

  /// Nome do canal de notificações do Android
  ///
  /// In pt, this message translates to:
  /// **'RootSys Mobile'**
  String get notificacaoCanalNome;

  /// Descrição do canal de notificações
  ///
  /// In pt, this message translates to:
  /// **'Notificações de ordens de serviço'**
  String get notificacaoCanalDescricao;

  /// Título da notificação de OS criada
  ///
  /// In pt, this message translates to:
  /// **'Nova OS'**
  String get notificacaoNovaOsTitulo;

  /// Corpo da notificação de OS criada
  ///
  /// In pt, this message translates to:
  /// **'OS #{id} criada para {cliente}.'**
  String notificacaoNovaOsCorpo(int id, String cliente);

  /// Título da notificação de mudança de status
  ///
  /// In pt, this message translates to:
  /// **'Status alterado'**
  String get notificacaoStatusAlteradoTitulo;

  /// Corpo da notificação de mudança de status
  ///
  /// In pt, this message translates to:
  /// **'OS #{id}: {status}.'**
  String notificacaoStatusAlteradoCorpo(int id, String status);

  /// Ação ao tocar na notificação
  ///
  /// In pt, this message translates to:
  /// **'Abrir'**
  String get notificacaoAcaoAbrir;

  /// Item de configurações: notificações
  ///
  /// In pt, this message translates to:
  /// **'Notificações'**
  String get settingsNotificacoes;

  /// Seção de configurações: notificações
  ///
  /// In pt, this message translates to:
  /// **'Notificações'**
  String get settingsSecaoNotificacoes;

  /// Descrição do item de configurações de notificações
  ///
  /// In pt, this message translates to:
  /// **'Receber notificações de novas OS e mudanças de status'**
  String get settingsNotificacoesDescricao;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es', 'pt', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}

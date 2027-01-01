# Changelog

Todas as mudanças notáveis neste projeto serão documentadas neste arquivo.

O formato é baseado em [Keep a Changelog](https://keepachangelog.com/pt-BR/1.1.0/),
e este projeto adere ao [Versionamento Semântico](https://semver.org/lang/pt-BR/).

## [Unreleased]


## [v3.3.0] - 2027-01-01

### Adicionado
- Notificações locais no Android via `flutter_local_notifications` (`^18.0.0`) com permissão `POST_NOTIFICATIONS` solicitada em tempo de execução
- Canal de notificação `map_os` com som e ícone do app
- `OsNotificationService`: `notificarNovaOs` e `notificarStatusAlterado`, com navegação ao tocar na notificação abrindo a tela da OS
- `OsPollingService`: polling periódico de 5 minutos detectando mudanças de OS via API
- Preferência para ativar/desativar notificações na tela de Configurações
- Strings de notificação internacionalizadas (pt-BR, en-US, es, ru-RU) via `AppLocalizations`

### Alterado
- `AndroidManifest.xml`: permissão `POST_NOTIFICATIONS` adicionada
- `pubspec.yaml`: dependência `flutter_local_notifications` adicionada

### Corrigido
- Labels das notificações ajustadas em todos os idiomas suportados
- Escopo do Provider em `app.dart` (`Provider.value`)

## [v3.2.1] - 2026-12-31

### Corrigido
- **Easter egg do login** (`login_page.dart`): clicar em "Julio Lobo" nos créditos volta a abrir a página do easter egg (`JulioLoboPage`) — >
- **Tela Sobre** (`about_page.dart`): removida a URL crua da Play Store do subtítulo do item "Avaliar na Play Store"

## [v3.2.0] - 2026-12-31

### Adicionado
- Link "Avaliar na Play Store" na página Sobre (abre `playStoreUrl` no navegador externo)
- Nova seção "Legal" na página Sobre com Termo de Uso e Política de Privacidade, abertos em WebView interno (`LegalWebViewPage`)
- Dependência `webview_flutter` adicionada ao `pubspec.yaml`

## [v3.1.0] - 2026-12-31

### Adicionado
- Internacionalização (i18n) completa do app com suporte a **pt-BR**, **en-US**, **es** e **ru-RU** usando ARB + `flutter_localizations`
- Novo arquivo de traduções `lib/l10n/app_es.arb` com as 977 chaves traduzidas para espanhol e `Locale('es')` adicionado aos `supportedLocales`
- Novo arquivo de traduções `lib/l10n/app_ru.arb` com as 977 chaves traduzidas para russo (plural ICU one/few/many/other) e `Locale('ru', 'RU')` adicionado aos `supportedLocales`
- Novo arquivo de configuração `l10n.yaml` e `generate: true` no `pubspec.yaml`
- Novos arquivos de traduções `lib/l10n/app_pt.arb` (template) e `lib/l10n/app_en.arb` com ~460 chaves cada, incluindo placeholders e regras de plural
- Geração do `AppLocalizations` via `flutter gen-l10n`, com delegates configurados no `MaterialApp` (`app.dart`)
- Migração de todas as telas e widgets de `lib/` para `AppLocalizations.of(context)`: shell, login, onboarding, dashboard, clientes, produtos, serviços, OS (lista/detalhe/formulário/abas), vendas, financeiro, cobranças, garantias, relatórios, agenda, arquivos, administração, perfil e widgets core
- Novas chaves de tradução para erros de validação genéricos (`erroCampoObrigatorio`, `errorEmailInvalido`)

### Alterado
- `Validators.required`, `Validators.email` e `Validators.requiredEmail` passaram a receber a mensagem de erro completa (em vez de apenas o rótulo do campo), permitindo localização das mensagens
- Widgets `const` contendo texto localizado perderam o `const`; parâmetros com valor padrão não podem usar l10n (convertidos para nullable com fallback no build)

### Corrigido
- Strings hardcoded em português agora são exibidas conforme o idioma suportado do dispositivo
- Quebra de linha literal (`\n` visível) nos títulos do onboarding: o ARB usava `\\n` (escape duplo) em vez de `\n` nos arquivos pt e en (chave `onboardingComoUsarApp`)
- Idioma do app não acompanhava o idioma do dispositivo: removido o `locale` fixo em pt-BR no `MaterialApp`; o idioma agora é resolvido pelos `supportedLocales` (pt-BR, en-US, es, ru-RU) com fallback para pt-BR
- **Botão "Sair" na tela de 2FA** (`_DoisFatoresObrigatorio`) agora usa `l10n.commonSair`
- **Texto "Selecionar" no DateField** (`form_widgets.dart`) agora usa `l10n.commonSelecionar`
- **Rodapé de copyright na tela de login** (`login_page.dart`) agora usa `l10n.settingsVersaoApp`
- Nova chave de tradução `commonSelecionar` adicionada em pt, en, es, ru
- **Dashboard** (`dashboard_page.dart`): 9 strings hardcoded migradas para l10n:
  - "Atalhos" → `dashboardAtalhos`
  - "Visão geral" → `dashboardVisaoGeral`
  - "Ordens de serviço" / "Ver todas" → `dashboardOrdensDeServico` / `dashboardVerTodas`
  - "Nova OS" → `osNovaOs` (existente)
  - "Cliente" → `commonCliente` (existente)
  - "Agenda" → `navAgenda` (existente)
  - "Ordens" → `navOrdens` (existente)
  - "Nenhuma OS em aberto/andamento" → `dashboardNenhumaOsAberta` / `dashboardNenhumaOsAndamento`
  - "Estoque baixo" → `dashboardEstoqueBaixo`
  - "Sem estoque · mínimo X" / "X de Y (mínimo)" → `dashboardSemEstoque` / `dashboardEstoqueDeMinimo` (com placeholders)
  - "Digite um número de OS válido" → `dashboardDigiteNumeroOsValido`

## [v2.0.2] - 2025-06-09

### Corrigido
- Correção na action do pipeline de CI/CD

## [v2.0.1] - 2025-06-09

### Corrigido
- Correção na action do pipeline de CI/CD

## [v2.0.0] - 2025-06-04

### Adicionado
- Novos recursos visuais: drawables e valores de configuração
- `launch_background.xml` para tema de inicialização (drawable e drawable-v21)
- `styles.xml` para tema noturno (values-night)

### Alterado
- Atualização do `build_release.yml` e `build_debug.yml`
- Atualização do `AndroidManifest.xml`
- Atualização do `pubspec.yaml`
- Atualização da página de login (`login_page.dart`)
- Generalização no projeto
- Atualização do min SDK e AGP (Android Gradle Plugin)
- Remoção de diretórios legados do Android (res/values, drawable, build.gradle)

### Removido
- `pubspec.lock` do controle de versão
- Diretórios legados do Android não utilizados

## [debug-v1.1.0] - 2024-07-13

### Adicionado
- Pipeline do Fastlane para automação de deploy
- Refatoração do código

### Corrigido
- Correções no pipeline de CI/CD

### Alterado
- Atualizações na OS (Ordem de Serviço)
- Atualização do pacote `intl`
- Atualização da versão V2

## [1.1.0] - 2024-05-11

### Adicionado
- Nova Dashboard
- Sistema de temas com seleção de tema
- Correção no sistema de temas
- Adição de novas funcionalidades na OS

### Corrigido
- Correção na Base URL
- Nova versão 1.1.0

## [1.0.0] - 2024-03-30

### Adicionado
- Melhorias na OS e dashboard
- Atualização do JWT
- Adições diversas no sistema

### Alterado
- Atualização do README.md
- Commit final da versão beta v1

## [0.1.0Beta] - 2024-03-02

### Adicionado
- Menu lateral e rodapé
- Transições entre telas
- Melhorias no login
- Adição de telas iniciais

### Corrigido
- Correções de segurança (Security-FIX)
- Melhorias no código

### Segurança
- Atualização de segurança (PR #8)

---

## Legenda

- **Adicionado** para novas funcionalidades
- **Alterado** para mudanças em funcionalidades existentes
- **Corrigido** para correções de bugs
- **Removido** para funcionalidades removidas
- **Segurança** para correções de vulnerabilidades

# Changelog

Todas as mudanças notáveis neste projeto serão documentadas neste arquivo.

O formato é baseado em [Keep a Changelog](https://keepachangelog.com/pt-BR/1.1.0/),
e este projeto adere ao [Versionamento Semântico](https://semver.org/lang/pt-BR/).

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

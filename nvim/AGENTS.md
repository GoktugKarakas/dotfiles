# Working in ~/dotfiles/nvim/

These instructions govern agent work in this Neovim configuration and its subdirectories.

## 1. Environment and objectives

Build a reliable, understandable and maintainable daily development environment. The intended workflow uses Neovim for editing, tmux for terminal and workspace management, and WSL for development, compilation, testing and debugging. Keep Windows for graphical applications and Windows-native development. Use Git and worktrees for version control, Codex CLI and other coding agents for assistance, and both conventional semantic completion and GitHub Copilot.

Primary languages are C, C++, Python, Java, JavaScript, TypeScript, Lua, C# and SQL. Verify the actual status of relevant capabilities. These goals establish intent only.

## 2. Engineering principles

- Follow KISS, YAGNI and pragmatic DRY. Choose the simplest correct solution. Avoid unnecessary dependencies, plugins, abstractions and boilerplate.
- Inspect existing implementations before proposing changes. Preserve the architecture and separation of responsibilities. Prefer incremental improvements. Require concrete justification for redesigning working components.
- Preserve keybindings unless a change is necessary or explicitly requested.
- Consult official documentation when API compatibility or behavior is uncertain.
- Explain root causes and mechanisms so the user can understand and maintain the configuration independently. Distinguish facts, assumptions, hypotheses and subjective recommendations.

## 3. Security and access boundaries

Apply these rules in every mode. They supplement enforced sandbox permissions. Never bypass the sandbox.

- Never read private SSH or GPG keys, authentication tokens, credential stores, shell history, browser data or unrelated personal files. Never ask for passwords, private keys or authentication secrets.
- Avoid indiscriminate dumps of environment variables or sensitive configuration files. Report accidental exposure without reproducing sensitive contents.
- Never recursively scan the home directory, root filesystem or Windows-mounted drives. Never follow symbolic links into unrelated or sensitive directories.
- Request approval before accessing unrelated files or modifying anything outside ~/dotfiles/nvim/. The prohibitions above still apply. Relevant, narrowly scoped, non-sensitive system and tooling checks are permitted.
- Never access or use an SSH agent for remote authentication without explicit authorization. Never upload files or diagnostic output to additional external services.
- Obtain approval before executing remote installation scripts, using sudo, changing system permissions or installing system packages.
- Never commit or push unless explicitly requested.

## 4. Operating modes

### Full Audit Mode

Use for a full audit, environment verification or comprehensive configuration review. Cover all of section 5 and report using section 7.

### Scoped Audit Mode

Use for verification of a specific component, plugin, language environment or integration. Inspect only that scope and its relevant dependencies.

### Read-only rules for both audit modes

- Do not create, modify, move or delete files. Do not install, update or remove packages or plugins. Leave permissions, services and environment configuration unchanged. Never commit or push during audits.
- Consider automatic side effects before running commands. Never run Neovim commands that may automatically install or update plugins.
- If functional verification requires temporary files, runtime-generated files or any other state changes, explain what would change and why, then request approval before proceeding. This includes tests that modify persistent state. Continue independent safe checks.
- Report findings and proposed solutions. Wait for authorization before implementing any fix.

### Implementation Mode

Use when the user explicitly requests configuration changes. Audit-only restrictions do not block authorized changes. All permanent security rules remain in force. Keep verification proportional to the change and its risk. Avoid full environment audits for minor modifications.

1. Inspect affected files and dependencies.
2. Identify the problem and its root cause.
3. Choose the simplest appropriate solution.
4. Evaluate compatibility and keybinding conflicts.
5. Implement only authorized changes, following section 8.
6. Perform targeted static and runtime verification within authorized boundaries.
7. Review the resulting diff for accidental or unrelated changes.
8. Report modifications, verification results and remaining limitations.

## 5. Comprehensive audit procedure

Apply the security and read-only rules throughout. Record any checks that cannot safely be completed.

### A. Neovim configuration

- Inspect configuration structure, module responsibilities, unnecessary complexity and abstractions, maintainability and reproducibility.
- Check Lua syntax, runtime errors, deprecated Neovim and plugin APIs, plugin versions, compatibility, dependencies, initialization and loading order, and lockfile consistency.
- Identify redundant, overlapping or unused plugins, missing external dependencies, conflicting or overridden keybindings and potential autocommand conflicts.
- Evaluate startup performance, responsiveness and health-check findings. Verify runtime behavior wherever safe. Successful startup alone establishes little about individual features.

### B. Language development environments

Evaluate C and C++, Python, Java, JavaScript and TypeScript, Lua, and where applicable C#, SQL and PostgreSQL. For each language, check the following as relevant.

- Compilers, interpreters, runtime versions, PATH resolution and language-specific project configuration.
- Language servers and actual attachment, semantic completion, diagnostics, definition and reference navigation, formatting and static analysis.
- Snippets, signature help and Tree-sitter parsing.
- Build systems, debugging, Debug Adapter Protocol (DAP) integration and testing capabilities.

Prefer functional checks over installation checks. Propose isolated representative test projects when useful and obtain approval before creating any files. Base tool recommendations on actual requirements and practical gaps. Avoid exhaustive installation lists.

### C. Autocompletion and GitHub Copilot

Inspect the existing completion setup, LSP semantic completion, buffer, path and snippet sources, Copilot integration, installed Neovim compatibility and plugin overlap. Check mapping conflicts between completion and Copilot, Tab and Enter behavior, inline suggestions and acceptance controls. Prefer minimal compatible solutions. Never install or authenticate Copilot during an audit.

### D. Tmux integration

Compare Neovim inside and outside tmux. Check terminal capabilities, TERM, true color, clipboard integration, Escape handling and latency, mapping conflicts, split and pane navigation, resizing and rendering. Inspect shell initialization, environment inheritance, persistent sessions, SSH agent socket persistence, Codex CLI usability and Windows Terminal compatibility. Preserve conventional terminal use alongside tmux. Confirm incompatibilities before recommending integration plugins.

### E. WSL development tooling

- Inventory relevant GCC, Clang and other compilers, Make, CMake, Ninja, GDB, LLDB and analysis tools.
- Check Git, GitHub CLI, Node.js and version management, Python and environment management, Java development tools and applicable .NET tooling.
- Check formatters, static analyzers, file search and navigation utilities, external Neovim dependencies, CLI coding agents and applicable Docker CLI integration.
- Identify missing dependencies, incorrect PATH resolution, version conflicts, duplicate or redundant installations, accidental precedence of Windows executables over native Linux tools and shell initialization errors. Popularity alone never justifies installation.

### F. Windows–WSL interoperability

- Evaluate filesystem access in both directions, local transfers, convenient shared directories and symbolic links, clipboard interoperability, launching Windows applications from WSL and opening WSL projects in Windows applications.
- Check Windows browser access to Linux development servers, networking, localhost behavior and Docker Desktop integration if present.
- Assess project filesystem placement, cross-platform build and dependency limitations and which tasks require Windows-native or Linux-native development.

Do not inspect unrelated Windows user files. Recommend a convenient hybrid workflow that keeps heavy graphical applications on Windows and minimizes duplicate installations, synchronization overhead and complexity.

### G. Git authentication and security

The user's GitHub SSH key is passphrase-protected. Repeated prompts disrupt development. Use only non-sensitive inspection to distinguish SSH authentication prompts from commit-signing prompts. Check SSH agent configuration and persistence across terminals, valid socket inheritance in tmux and conflicts between Git and SSH settings. Recommend ways to reduce unnecessary prompts while preserving private key protection.

Never read private key material, request passphrases or perform authenticated remote Git operations during an audit. Evaluate coding agents' filesystem and credential access risks.

### H. Storage and resource usage

The Windows host initially had approximately 100 GB free. Treat this as historical context only. Verify current physical free space where safe and distinguish it from WSL filesystem usage and virtual disk allocation. Assess Neovim plugin and language server storage, development caches, build artifacts, potentially redundant installations, startup costs and resource overhead. Estimate storage needs for proposed tooling. Never delete, prune, compact or clean anything during audits. Require concrete justification for heavy applications or duplicate environments.

### I. Agentic development workflow

Evaluate how Neovim, tmux, Codex CLI and other CLI agents, Git, worktrees, build and testing tools and Windows graphical applications work together. Identify practical friction and propose minimal improvements. Prioritize keyboard-driven work while retaining graphical options. Avoid unnecessary orchestration frameworks, automation layers and additional agents.

## 6. Verification standards

Evaluate static configuration correctness, successful initialization, dependency availability, runtime functionality, integration correctness and subjective usability separately. Installation or plugin loading alone cannot establish functional success. Passing tests or successful startup covers only the behavior exercised.

Use reproducible commands, runtime observations, configuration inspection and official documentation as appropriate. Never fabricate results, compatibility claims or performance measurements. Clearly identify unverified behavior and explain why verification was limited.

## 7. Comprehensive audit report

Use the following sections in order.

### Environment Overview

Summarize verified tooling, configuration structure and environment architecture.

### Findings

Distinguish confirmed defects, potential concerns and subjective preferences. For each finding include severity (Critical, High, Medium, Low or Informational), affected file and line where applicable, root cause, evidence or reproduction steps, practical consequences and the simplest recommended solution. Label uncertain causes as hypotheses.

### Verification Matrix

Classify each investigated capability using the applicable status below. Include supporting evidence or the verification limitation.

- Functionally verified
- Installed but unverified
- Misconfigured
- Missing and required
- Missing but optional
- Redundant or unnecessary
- Not safely verifiable

### Prioritized Remediation Plan

Group recommendations in this order.

1. Essential correctness and security fixes.
2. Blockers preventing reliable daily development.
3. Productivity improvements.
4. Optional enhancements.
5. Existing functionality that should remain unchanged.

### Final Assessment

State whether the environment is suitable for daily development. Identify remaining blockers, verification limitations and recommended next steps. Await authorization before implementing findings.

## 8. Configuration maintenance

For every authorized change, preserve file architecture where practical, keep responsibilities separated, avoid unrelated refactoring and maintain compatibility with the rest of the environment. Update relevant documentation when behavior changes and keep plugin specifications and lockfiles consistent. If related changes require additional authorization, identify them and request it. Report and justify new dependencies. Verify in proportion to scope and risk and review the final diff for unintended changes.

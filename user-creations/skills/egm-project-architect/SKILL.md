---
name: egm-project-architect
description: "Architect, stress-test, initialize Git/GitHub repositories, and scaffold modern software projects from scratch using Elephant-Goldfish Model (EGM) progressive-disclosure nesting and stateless subagents. Use when starting a new project, designing repo architecture, or scaffolding a modern codebase."
---

# Skill: EGM Project & Repository Architect (`egm-project-architect`)

When running in Codex or ChatGPT Work, first read [Codex integration](../../docs/codex.md).
In Claude Code or Cowork, read `${CLAUDE_PLUGIN_ROOT}/docs/claude.md` first.

## Overview

This skill orchestrates end-to-end project creation using the **Elephant-Goldfish Model (EGM)** with progressive-disclosure file nesting. To keep idle token overhead tiny (`< 60` tokens at rest, `< 1,600` tokens when active), this entrypoint holds only the core routing workflow and loads detailed stack blueprints, document rubrics, and subagent personas from `references/` strictly on demand.

- **Elephant (Root Architect)**: Holds conversation context, clarifies project scope, and drafts `concepts_brief.md` and `docs/designs/architecture.md`.
- **Goldfish (`egm-spec-critic-goldfish`)**: Runs in a fresh, zero-history subagent context to expose YAGNI bloat, missing failure handling, and ambiguous interfaces before any code is written.
- **Scaffolder & Verifier (`egm-repo-scaffolder`, `egm-build-security-verifier`)**: Provision the Git/GitHub repository, scaffold the modern toolchain and vertical-slice MVP, author Peanuts-and-Hay `README.md` contracts, and verify a `0`-error build, test, and secret scan.

## When to Use

- Starting a brand-new software project or repository from an idea, prompt, or rough notes.
- Architecting a system specification (`concepts_brief.md` and `docs/designs/architecture.md`) and stress-testing it with stateless Goldfish subagents before writing code.
- Initializing a local Git repository and remote GitHub repository with modern language toolchains, CI workflows, vertical-slice code, and EGM Peanuts-and-Hay `README.md` contracts.

## When NOT to Use

- Fixing a small, isolated bug in an existing file without architectural changes (use `systematic-debugging` or `debug-fix-security-sentinel` instead).
- Performing a security-only audit on an already-built repository without scaffolding new architecture (use `audit-security-and-secrets` instead).
- Refactoring internal functions inside a single module without changing repository structure or interfaces (use `refactor-without-regression` instead).

## Delegation & Subagents To Use Inside Gemini

Keep the main Elephant context lean by delegating specialized phases to fresh subagents (`invoke_subagent` in Gemini/Antigravity, `Agent` in Claude Code, `spawn_agent` in Codex) and loading companion skills on demand:

1. **`egm-spec-critic-goldfish`** ([references/goldfish_personas.md](./references/goldfish_personas.md)): Spawn with **zero conversation history** right after writing `docs/designs/architecture.md`. It audits the spec cold across 4 lenses (Zoom-Out YAGNI, Design Critic, Comprehension, Implementation Readiness) and returns `[Blocker | Major | Nit]` findings.
2. **`egm-repo-scaffolder`** ([references/goldfish_personas.md](./references/goldfish_personas.md)): Spawn or run after `0` Blockers remain to initialize Git (`call_mcp_tool` `git_init`), configure `.gitignore` and `.github/workflows/ci.yml`, scaffold stack manifests, and write Peanuts-and-Hay `README.md` contracts.
3. **`egm-build-security-verifier`** ([references/goldfish_personas.md](./references/goldfish_personas.md)): Spawn or run in read-only mode after scaffolding to execute linters, typecheckers, unit tests, 15-pattern secret scans, and contract link checks.
4. **Companion Gemini Skills (Load Only When That Layer Is Needed)**:
   - `implement-feature-preserve-contracts`: Load during vertical-slice feature coding.
   - `cloud-infra-and-container-ops`: Load when generating Dockerfiles, Compose stacks, or deployment pipelines.
   - `integrate-api-and-mcp`: Load when building HTTP API clients, webhooks, or MCP servers.
   - `strengthen-tests-and-ci`: Load when expanding deterministic unit and integration test suites.
   - `audit-security-and-secrets`: Load for pre-commit security and secret verification.

## Execution Constraints (CRITICAL)

1. **Lazy-Loaded Nesting (Token Ceiling)**: Never read all files in `references/` at once. Load at most `2` reference files in a single turn, strictly for the active step.
2. **Artifact-First Delivery**: Write `concepts_brief.md`, `docs/designs/architecture.md`, and all repository files to disk using `write_file` rather than dumping long specifications in chat.
3. **Critique First & Anti-Glazing**: Never praise user ideas with validating adjectives ("brilliant", "great", "perfect"). Lead with architectural trade-offs, failure modes, and YAGNI simplifications.
4. **Safe Git & GitHub Gate**: Use `call_mcp_tool` (`git` server) for Git operations when available. Always confirm repository name and visibility (`private` vs `public`) with the user before running `gh repo create` or pushing to a remote.

## Step-by-Step Procedure

1. **Clarify Scope & Draft the Elephant Architecture Spec**
   Use `read_file` to inspect the target directory and load [references/document_standards.md](./references/document_standards.md) plus [references/templates.md](./references/templates.md). Ask 1 concise question if target stack, path, or GitHub visibility is unstated. Then use `write_file` to create `concepts_brief.md` and `docs/designs/architecture.md`.

2. **Stress-Test Spec with Stateless Goldfish Subagent (`egm-spec-critic-goldfish`)**
   Use `read_file` to load [references/goldfish_personas.md](./references/goldfish_personas.md) and spawn `egm-spec-critic-goldfish` in a fresh subagent session with zero chat history to audit `docs/designs/architecture.md`. Use `edit_file` to resolve every `Blocker` and `Major` finding before writing code.

3. **Initialize Git/GitHub Repository & Scaffold Modern Toolchain (`egm-repo-scaffolder`)**
   Use `read_file` to load [references/stack_blueprints.md](./references/stack_blueprints.md). Use `call_mcp_tool` (`git` `git_init` on branch `main`) or `run_command` to initialize version control, and if remote creation was approved, run `gh repo create` via `run_command`. Use `write_file` to generate `.gitignore`, `.gitattributes`, `.editorconfig`, `.env.example`, `.github/workflows/ci.yml`, and the language manifest.

4. **Build Vertical-Slice MVP & EGM Peanuts-and-Hay Contracts**
   Use `write_file` and `edit_file` (loading `implement-feature-preserve-contracts` or `strengthen-tests-and-ci` when applicable) to implement the vertical-slice source modules, CLI/API entrypoint, unit test suite, leaf Peanuts `README.md` contracts (`Interface`, `Invariants`, `Side Effects`, `Verification`), and root Hay `README.md`.

5. **Run Build, Test, Secret Scan & Initial Commit (`egm-build-security-verifier`)**
   Delegate to `egm-build-security-verifier` using `run_command`, `read_file`, and `call_mcp_tool` (`git` `git_status`, `git_add`, `git_commit`) to run the linter, typechecker, test suite, and 15-pattern secret check (`0` errors, `0` secrets) before creating the initial Git commit.

## Progressive Disclosure References (Load On Demand Only)

- **EGM Execution & Anti-Glazing Rules**: [references/execution_instructions.md](./references/execution_instructions.md)
- **Architecture & Peanuts/Hay Standards**: [references/document_standards.md](./references/document_standards.md)
- **Stateless Goldfish & Worker Personas**: [references/goldfish_personas.md](./references/goldfish_personas.md)
- **Modern Stack & Git/GitHub Blueprints**: [references/stack_blueprints.md](./references/stack_blueprints.md)
- **Spec & Contract Markdown Templates**: [references/templates.md](./references/templates.md)

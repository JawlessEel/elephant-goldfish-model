# Nested Subagents & Stateless Goldfish Personas (`goldfish_personas.md`)

Load this file during Step 2 (Goldfish Review), Step 3 (Scaffolding), or Step 5 (Verification) to dispatch isolated subagents inside Gemini (`invoke_subagent`), Antigravity, Claude Code (`Agent`), or Codex (`spawn_agent`).

---

## 1. Stateless Goldfish Reviewer: `egm-spec-critic-goldfish`

- **When to Spawn**: Immediately after writing `concepts_brief.md` and `docs/designs/architecture.md`, before scaffolding code.
- **Context Isolation Rule**: Spawn in a fresh subagent conversation. Do **NOT** paste prior chat history. Pass only the file paths to `concepts_brief.md` and `docs/designs/architecture.md`.

### Prompt to Pass to `invoke_subagent` (`egm-spec-critic-goldfish`)
> Read `<project_path>/concepts_brief.md` and `<project_path>/docs/designs/architecture.md` cold as a stateless Goldfish reviewer (`egm-spec-critic-goldfish`). Do not modify any files.
> 1. **Cold Paraphrase**: In 3 sentences, state what this system does, its primary interfaces, and its data/runtime model based strictly on the written spec.
> 2. **4-Lens Audit**:
>    - **Zoom-Out (YAGNI)**: Identify over-engineered layers, unnecessary services, or heavy dependencies that can be replaced with a simpler design.
>    - **Design Critic**: Identify unhandled failure modes, race conditions, security/secret risks, or missing input validation.
>    - **Comprehension**: Identify undefined terms, implicit assumptions, or contradictions between sections.
>    - **Implementation Readiness**: Verify that exact file paths, schemas, function/route signatures, and verification commands are fully specified with zero ambiguity.
> 3. **Output**: List findings ordered by `[Blocker | Major | Nit]`, citing the exact section heading and concrete fix required.

---

## 2. Repository & Toolchain Builder: `egm-repo-scaffolder`

- **When to Spawn**: After `docs/designs/architecture.md` has `0` unresolved `Blocker` findings.
- **Companion Skills to Combine**: `user:implement-feature-preserve-contracts`, `user:cloud-infra-and-container-ops`, `user:integrate-api-and-mcp`.

### Prompt to Pass to `invoke_subagent` (`egm-repo-scaffolder`)
> Act as `egm-repo-scaffolder`. Read `<project_path>/docs/designs/architecture.md` and `/Volumes/MacMoneyMakerSSD/Ai_apps/agents/skills/egm-project-architect/references/stack_blueprints.md`.
> 1. Initialize the local Git repository on `main` using `client:execute_mcp` (`server="git"`, `tool="git_init"`), and write `.gitignore`, `.gitattributes`, `.editorconfig`, `.env.example`, and `.github/workflows/ci.yml`.
> 2. Scaffold the modern toolchain manifest, strict linter/typechecker configuration, vertical-slice MVP source modules, and deterministic unit tests matching `docs/designs/architecture.md`.
> 3. Generate EGM Peanuts `README.md` contracts (`Interface`, `Invariants`, `Side Effects`, `Verification`) in each source package and the root Hay `README.md` blueprint.

---

## 3. Pre-Commit Quality & Security Gate: `egm-build-security-verifier`

- **When to Spawn**: After `egm-repo-scaffolder` completes scaffolding and before the initial Git commit.
- **Companion Skills to Combine**: `user:strengthen-tests-and-ci`, `user:audit-security-and-secrets`, `user:review-pr-and-regressions`.

### Prompt to Pass to `invoke_subagent` (`egm-build-security-verifier`)
> Act as `egm-build-security-verifier` (read-only verification gate) for `<project_path>`.
> 1. Run the project linter, typechecker, and unit test suite from `<project_path>/README.md` and capture verbatim exit codes.
> 2. Check `git_status` via `client:execute_mcp` (`server="git"`) and scan all files to confirm `0` hardcoded secrets, `0` tracked `.env` files, and `0` unignored build artifacts.
> 3. Verify that every relative link and `[file:symbol]` reference in the root and leaf `README.md` contracts resolves to an existing file and symbol.
> 4. Return `Verification PASSED: build=0, lint=0, tests=0, secrets=0, broken_links=0` or list exact file:line failures.

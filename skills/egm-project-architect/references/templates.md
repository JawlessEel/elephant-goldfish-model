# EGM Architecture & Contract Templates (`templates.md`)

Load this file during Step 1 (Drafting `concepts_brief.md` and `docs/designs/architecture.md`) and Step 4 (Writing Peanuts-and-Hay `README.md` contracts).

---

## Template 1: `concepts_brief.md`

```markdown
# Concept Brief: <Project Title>

## 1. Problem & Core Outcome
<2-3 sentences stating what problem this project solves, its target user/runtime, and its measurable output.>

## 2. In-Scope Goals (MVP Vertical Slice)
- **Goal 1**: <Concrete capability 1>
- **Goal 2**: <Concrete capability 2>
- **Goal 3**: <Concrete capability 3>

## 3. Explicit Non-Goals (YAGNI Exclusions)
- **Non-Goal 1**: <Excluded complexity 1>
- **Non-Goal 2**: <Excluded complexity 2>

## 4. Stack & Toolchain Decision
- **Language & Runtime**: <e.g., Python 3.12+ / TypeScript 5.7+ / Swift 6.0 / Rust 2024>
- **Package & Build Manager**: <e.g., uv + hatchling / pnpm / SwiftPM / Cargo>
- **Quality & Test Gate**: <e.g., ruff + mypy + pytest / biome + tsc + vitest>
- **Persistence / External I/O**: <e.g., SQLite WAL / local filesystem / stateless HTTP>

## 5. Primary Risks & Mitigations
| Risk | Failure Scenario | Mitigation in Architecture |
| :--- | :--- | :--- |
| <Risk 1> | <What fails> | <Concrete safeguard> |
| <Risk 2> | <What fails> | <Concrete safeguard> |
```

---

## Template 2: `docs/designs/architecture.md`

```markdown
# Architecture Specification: <Project Title>

## 1. System Topology & Data Flow
```text
[Entrypoint (CLI / HTTP / UI)] --> [Core Domain Service] --> [Storage / Adapter]
```

## 2. Repository Directory & File Manifest
- `README.md` - Root Hay Blueprint contract and quickstart
- `docs/designs/architecture.md` - Checked-in architecture specification
- `.github/workflows/ci.yml` - Automated lint, typecheck, and test workflow
- `src/<module>/README.md` - Leaf Peanut package contract
- `src/<module>/<file>` - Core implementation modules
- `tests/<test_file>` - Deterministic unit and integration test suite

## 3. Public Interfaces & Data Contracts
- **`[src/<module>/<file>:<symbol>]`**:
  - **Inputs**: `<typed parameters and validation constraints>`
  - **Outputs**: `<typed return payload>`
  - **Errors**: `<explicit error types raised on invalid input or I/O failure>`

## 4. Invariants & Security Boundaries
1. **Input Validation**: All external inputs are schema-validated at the boundary before reaching domain logic.
2. **Secret Hygiene**: Configuration reads credentials exclusively from environment variables documented in `.env.example`; `0` secrets are hardcoded.
3. **State Safety**: File or database writes are atomic or transactionally bounded.

## 5. Verification Commands
```bash
<exact lint command>
<exact typecheck command>
<exact test command>
```
```

---

## Template 3: Leaf Component Package Contract (`src/<module>/README.md` - Peanut)

```markdown
# Package Contract: `<module>`

## Overview
<1-2 sentences describing this package's exact responsibility within the system.>

## Interface
- `[<file>:<symbol>(<args>) -> <return>]`: <Concise contract description.>

## Invariants
- <Concrete data or execution invariant enforced by this package.>

## Side Effects
- <Filesystem, network, database, or environment mutations, or `None (pure module)`.>

## Verification
```bash
<exact test command covering this package>
```
```

---

## Template 4: Root Repository Blueprint (`README.md` - Hay)

```markdown
# <Project Title>

<Concise 2-sentence overview of the project and its architecture.>

## Architecture & Subsystem Contracts (EGM Peanuts & Hay)

| Subsystem | Responsibility | Key Exports | Contract |
| :--- | :--- | :--- | :--- |
| `src/<module>` | <Subsystem role> | `<primary symbols>` | [Contract](./src/<module>/README.md) |
| `docs/designs` | System specification | Architecture & boundaries | [Architecture Spec](./docs/designs/architecture.md) |

## Quickstart

```bash
<install dependencies command>
<run entrypoint command>
```

## Verification

```bash
<lint + typecheck + test command>
```
```

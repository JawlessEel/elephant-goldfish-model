# Document & Contract Quality Standards (`document_standards.md`)

Load this file during Step 1 (Drafting `concepts_brief.md` and `docs/designs/architecture.md`) and Step 4 (Authoring EGM Peanuts-and-Hay `README.md` contracts).

## 1. `concepts_brief.md` Rubric (Elephant Ideation Output)

Every project concept brief must be under `150` lines and define:

- **Problem & Core Value**: 2-3 sentences stating what the software does, who uses it, and what concrete output it produces.
- **In-Scope Goals (MVP Vertical Slice)**: 3-5 testable capabilities included in the initial scaffold and build.
- **Explicit Non-Goals (YAGNI Boundary)**: Features deferred out of the initial build to prevent scope creep.
- **Selected Stack & Toolchain**: Language version, package manager, linter, typechecker, test runner, and storage/runtime model with brief technical justification.
- **Key Risks & Mitigations**: Top 3 failure modes (concurrency, auth/secrets, external API failure, data corruption) and how the design prevents them.

## 2. `docs/designs/architecture.md` Rubric (Implementation-Ready Spec)

Before `egm-repo-scaffolder` writes any code, `docs/designs/architecture.md` must pass the **Implementation Readiness Standard** (`0` guesswork choices left to the implementer):

1. **System Topology & Data Flow**: ASCII or Mermaid component diagram showing synchronous vs. asynchronous calls, entrypoints, core domain logic, and persistence boundaries.
2. **Exact Directory & File Manifest**: Complete file tree listing every package, entrypoint, test file, and CI workflow to be scaffolded.
3. **Public Interfaces & Data Schemas**: Exact function signatures, CLI flags, HTTP routes, or database/JSON schemas with types and validation invariants.
4. **Error & Security Contract**: How invalid inputs, timeouts, and missing credentials fail fast without leaking stack traces or secrets.
5. **Verification Commands**: Exact shell commands for formatting, linting, typechecking, and unit/integration testing that must exit with code `0`.

## 3. EGM Peanuts-and-Hay `README.md` Contract Standard

Every scaffolded repository uses EGM hierarchical documentation so future AI sessions can navigate the repo with minimal tokens:

- **Peanuts (Leaf Package `src/<module>/README.md`)**:
  - `## Overview`: 1-2 sentences on the package's responsibility.
  - `## Interface`: Exact exported classes, functions, CLI commands, or routes (`[file.ext:symbol]`).
  - `## Invariants`: Data and state guarantees enforced by this package.
  - `## Side Effects`: Filesystem, network, database, or environment mutations (`None` if pure).
  - `## Verification`: Exact command to test this package.
- **Hay (Root Repository `README.md`)**:
  - Rolls up the project overview, quickstart setup, verification commands, and a **Subsystem Contracts Table** with relative links (`./src/<module>/README.md`) to every leaf Peanut contract.
  - Every relative link must resolve to an existing file on disk.

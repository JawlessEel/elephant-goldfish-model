# Modern Stack & Git/GitHub Scaffolding Blueprints (`stack_blueprints.md`)

Load this file only during Step 3 (Git/GitHub Repository Initialization & Modern Toolchain Scaffolding).

---

## 1. Universal Git & GitHub Provisioning

### 1.1 Local Git Initialization (Always via `git` MCP in Gemini)
Use `client:execute_mcp` with `server="git"`:
- `git_init`: `{"repo_path": "<project_path>", "initial_branch": "main"}`
- `git_status`: `{"repo_path": "<project_path>"}`
- `git_add`: `{"repo_path": "<project_path>", "paths": ["."]}`
- `git_commit`: `{"repo_path": "<project_path>", "message": "feat: initial architecture spec, modern scaffold, and EGM contracts"}`

### 1.2 Remote GitHub Creation (`gh` CLI - Requires Operator Confirmation)
Once the operator confirms repository name and visibility (`--private` default or `--public`):
```bash
gh repo create "<owner-or-repo-slug>" --private --source="<project_path>" --remote="origin" --description "<one-line-description>"
```

### 1.3 Baseline Repository Hygiene Files
Every scaffolded repository must include:
- **`.gitignore`**: Ignore `.env`, `.env.*` (except `!.env.example`), `.DS_Store`, `__pycache__/`, `.venv/`, `node_modules/`, `dist/`, `build/`, `.pytest_cache/`, `.ruff_cache/`, `.mypy_cache/`, `coverage/`, `*.log`.
- **`.gitattributes`**:
  ```gitattributes
  * text=auto eol=lf
  *.png binary
  *.jpg binary
  *.pdf binary
  ```
- **`.editorconfig`**:
  ```ini
  root = true

  [*]
  charset = utf-8
  end_of_line = lf
  insert_final_newline = true
  trim_trailing_whitespace = true
  indent_style = space
  indent_size = 2

  [*.{py,rs}]
  indent_size = 4

  [*.go]
  indent_style = tab
  ```
- **`.env.example`**: Document required environment variables with safe dummy values (`API_PORT=8000`, `LOG_LEVEL=INFO`) and zero real credentials.

---

## 2. Language Toolchain Blueprints

### 2.1 Python (`src/` Layout + `uv` / `hatchling` + `ruff` + `mypy` + `pytest`)
- **Directory Layout**:
  ```text
  <project-slug>/
  ├── pyproject.toml
  ├── README.md                  # Hay (Root Blueprint Contract)
  ├── docs/designs/architecture.md
  ├── .github/workflows/ci.yml
  ├── src/<pkg_name>/
  │   ├── __init__.py
  │   ├── README.md              # Peanut (Leaf Package Contract)
  │   ├── config.py
  │   ├── core.py
  │   └── cli.py
  └── tests/
      └── test_core.py
  ```
- **Verification Gate**:
  ```bash
  ruff check src tests && mypy src && pytest
  ```

### 2.2 TypeScript / Node / Web (`pnpm` + `tsconfig.json` strict + `biome` / `eslint` + `vitest`)
- **Directory Layout**:
  ```text
  <project-slug>/
  ├── package.json
  ├── tsconfig.json
  ├── biome.json
  ├── README.md                  # Hay (Root Blueprint Contract)
  ├── docs/designs/architecture.md
  ├── .github/workflows/ci.yml
  ├── src/
  │   ├── README.md              # Peanut (Leaf Package Contract)
  │   ├── index.ts
  │   └── core.ts
  └── tests/
      └── core.test.ts
  ```
- **Strict `tsconfig.json` Flags**: `"strict": true`, `"noUncheckedIndexedAccess": true`, `"exactOptionalPropertyTypes": true`, `"noImplicitReturns": true`.
- **Verification Gate**:
  ```bash
  pnpm run lint && pnpm run typecheck && pnpm test
  ```

### 2.3 Swift 6 macOS / iOS (`Package.swift` Strict Concurrency + `SwiftTesting`)
- Set `swift-tools-version: 6.0`, `.swiftLanguageMode(.v6)`, `@MainActor` UI isolation, and `Sendable` domain models.
- **Verification Gate**:
  ```bash
  swift build && swift test
  ```

### 2.4 Rust (`Cargo.toml` Edition 2024) & Go (`go.mod` 1.23+)
- **Rust Gate**: `cargo fmt --check && cargo clippy --all-targets -- -D warnings && cargo test`
- **Go Gate**: `go vet ./... && go test -race ./...`

---

## 3. GitHub Actions CI Blueprint (`.github/workflows/ci.yml`)

Always include a deterministic CI workflow matching the chosen stack's verification gate on `push` to `main` and `pull_request`:
```yaml
name: CI
on:
  push:
    branches: [main]
  pull_request:
    branches: [main]

permissions:
  contents: read

jobs:
  verify:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      # Stack setup + lint + typecheck + test steps matching README.md Verification
```

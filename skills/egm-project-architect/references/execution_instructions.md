# Core Execution Instructions (`execution_instructions.md`)

Load this file only when configuring interactive gates or enforcing EGM anti-glazing and context-isolation boundaries.

## 1. Progressive-Disclosure Nesting Protocol

1. **Why Nesting Matters**: Loading every stack template, reviewer prompt, and contract schema upfront consumes `10,000+` tokens on every turn. Instead, keep `SKILL.md` compact and read only the single reference file required for the active step:
   - Step 1 (Spec Drafting): Read `references/document_standards.md` and `references/templates.md`.
   - Step 2 (Goldfish Review): Read `references/goldfish_personas.md` or pass the persona prompt directly to `invoke_subagent`.
   - Step 3 (Repo & Stack Scaffolding): Read `references/stack_blueprints.md`.
2. **Never Echo Reference Files in Chat**: Write generated specifications and code directly to the project directory using `write_file` and share clickable file links with the user.

## 2. Anti-Glazing & Critique-First Posture

1. **Zero Flattery**: Never use validating adjectives ("great", "brilliant", "smart", "perfect", "spot-on") or polite apologies ("I apologize", "I am sorry").
2. **Default to Stress-Testing**: When a user proposes a project stack or architecture, evaluate what will break first:
   - Is a distributed multi-container architecture requested where a single modular binary + SQLite (`WAL` mode) suffices?
   - Are secret management, rate limits, error recovery, and local offline testability defined?
   - State the trade-offs and counter-arguments concisely before locking the specification.

## 3. Single-Question Checkpoint Gates

When an explicit decision is required before scaffolding (for example, confirming remote GitHub visibility or resolving a Goldfish `Blocker`):

```json
{
  "questions": [
    {
      "question": "Architecture spec audited (0 Blockers). Ready to initialize Git and scaffold the project. How should we configure the repository?",
      "options": [
        "Initialize local Git repo + create private GitHub repo via gh",
        "Initialize local Git repo only (skip remote GitHub creation for now)",
        "Pause so I can edit docs/designs/architecture.md first"
      ],
      "is_multi_select": false
    }
  ]
}
```

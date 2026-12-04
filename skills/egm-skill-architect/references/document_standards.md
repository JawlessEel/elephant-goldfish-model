# EGM Skill Architecture & Quality Standard (`egm-skill-standard.md`)

This standard defines the structural, behavioral, and editorial quality bar for
every Elephant-Goldfish Model (EGM) skill and Goldfish persona.

## Core Principle

An EGM skill passes if any supported coding agent harness (Antigravity, Claude
Code, Codex, Cursor, or Gemini) can execute the workflow deterministically,
delegate reviews to fresh zero-context subagents without leaking conversation
history, write all substantive outputs to workspace files rather than chat, and
enforce single-question checkpoint gates at every state transition.

## 1. Directory & File Anatomy

### Orchestrator / Workflow Skills (`egm-<workflow>`)

Every user-facing workflow skill directory (`skills/<skill-name>/`) must
contain:

```text
skills/<skill-name>/
├── SKILL.md                              # Primary instructions + YAML frontmatter
├── agents/
│   └── openai.yaml                       # Display metadata & brand color (#1B6EF3)
├── assets/
│   └── icon.svg                          # 24x24 SVG icon (#1b6ef3 + #7cacf8)
└── references/
    ├── execution_instructions.md         # Core operational & turn-yielding rules
    ├── document_standards.md             # Evaluation rubrics & quality standards
    ├── goldfish_personas.md              # Stateless reviewer prompts (if delegating)
    └── templates.md                      # Markdown output templates (if generating files)
```

### Stateless Goldfish Persona Skills (`egm-<persona>`)

Every dedicated reviewer or sub-orchestrator persona skill directory
(`skills/<persona-name>/`) must contain:

```text
skills/<persona-name>/
├── SKILL.md                              # Core Mandates, Role, BRAINSTORM/REVIEW branches
└── references/
    └── <target-standard>.md              # Specific standard enforced by the persona
```

## 2. Mandatory Sections in Orchestrator `SKILL.md`

1.  **YAML Frontmatter**:
    *   `name`: Lowercase kebab-case (`1-5` words, max 64 characters).
    *   `description`: Single concise block (`<= 400` characters) stating what
        the skill does, what artifact it outputs, and when to trigger it
        (`Use when...`).
2.  **Cross-Harness Header**:
    ```markdown
    When running in Codex or ChatGPT Work, first read [Codex integration](../../docs/codex.md).
    In Claude Code or Cowork, read `${CLAUDE_PLUGIN_ROOT}/docs/claude.md` first.
    ```
3.  **Overview**: 1-2 paragraphs defining the skill's role in the Elephant
    (context-rich designer) and Goldfish (zero-context auditor) lifecycle.
4.  **Delegation**: Standard cross-harness subagent dispatch instructions
    covering Antigravity (`invoke_subagent`), Claude Code (`Agent`), and Codex
    (`spawn_agent`), plus the rule that a review in the same context is not a
    Goldfish review.
5.  **Execution Constraints (CRITICAL)**: The numbered constraints enforcing:
    *   **Artifact-First Delivery (MANDATORY)** (write to disk, never dump large
        outputs in chat)
    *   **Plain-English Standard** (banning promotional adjectives and decorative
        adverbs)
    *   **Default to Stress-Testing**, **No Glazing**, **Critique First**,
        **Reject Echo-Chamber Framing**, **Generate Counter-Arguments**, **Earn
        Your Agreement**
    *   **Banned Adjectives (No Flattery)**: *brilliant*, *great*, *smart*,
        *correct*, *perfect*, *excellent*, *spot-on*
    *   **Banned Apologies**: *I apologize*, *I am sorry*, *Forgive me*
    *   **Interaction Invariants**: Strictly one question per turn
        (`len(questions) == 1`, `is_multi_select: false`, sole tool call in the
        turn after visible chat text).
6.  **Inputs**: Bulleted list of required and optional parameters (`TargetFile`,
    `GoldfishContext`, `Step`, etc.) with default fallback behavior.
7.  **Execution Workflow**: Step-by-step state machine (`### Step 1`,
    `### Step 2`, etc.) with fenced JSON question gates and explicit per-option
    dispatch rules (`Option 0`, `Option 1`, etc.).

## 3. Mandatory Sections in Goldfish Persona `SKILL.md`

1.  **Core Mandates (Universal Goldfish Context)**:
    *   **Strict Read-Only Protocol**: Zero file writes, edits, or builds.
    *   **Stateless Mindset (Goldfish Isolation)**: Zero conversational history
        or unstated project assumptions.
    *   **No Chitchat**: Technical rationale and findings only; never narrate
        tool calls.
2.  **Role**: Persona identity, core skepticism lens, and guiding questions.
3.  **Instructions**: Explicit conditional branching for:
    *   `### IF Mode: BRAINSTORM (Upstream Concept Ideation)`
    *   `### IF Mode: REVIEW (Document Audit)`
    *   `### Audit Vectors` (bulleted list of concrete defect classes).
4.  **Output Format**: Separate structured schemas for `#### IF Mode: REVIEW`
    and `#### IF Mode: BRAINSTORM` using `[Blocker | Major | Nit]` severities.

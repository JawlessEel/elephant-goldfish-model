---
name: egm-skill-architect
description: "Author, structure, and validate multi-file Elephant-Goldfish Model (EGM) skills and stateless Goldfish reviewer personas with cross-harness delegation, artifact-first delivery, and bundled references. Use when creating or upgrading skills to match the EGM style, layout, and strict anti-glazing execution rules."
---
# EGM Skill & Goldfish Persona Architect (`egm-skill-architect`)

When running in Codex or ChatGPT Work, first read [Codex integration](../../docs/codex.md).
In Claude Code or Cowork, read `${CLAUDE_PLUGIN_ROOT}/docs/claude.md` first.

## Overview

This skill enforces the directory layout, execution constraints, cross-harness subagent delegation rules, and bundled resource architecture used across the Elephant-Goldfish Model (EGM) skill suite. Every skill it builds adheres to either the **Orchestrator / Workflow Skill** layout (Elephant context) or the **Stateless Reviewer / Worker Persona** layout (Goldfish context).

## When to Use

- Creating a multi-file skill matching the structure, tone, and directory layout of existing EGM skills (`egm-brainstorm`, `egm-draft`, `egm-review`, `egm-resolve`, `egm-review-loop`, `egm-bootstrap`, `egm-drift-report`).
- Authoring a stateless Goldfish reviewer or worker persona (`egm-zoom-out`, `egm-design`, `egm-comprehension`, `egm-structural`, `egm-style`, `egm-implementation-readiness`, `egm-codebase-details`, `egm-synthesizer`).
- Converting a single-file skill into a self-contained EGM skill package with bundled `agents/openai.yaml`, `assets/icon.svg`, and `references/` files.

## When NOT to Use

- Executing an architectural design review on an application specification (use `egm-review` or `egm-review-loop` instead).
- Ideating or drafting a software feature specification (use `egm-brainstorm` or `egm-draft` instead).
- Generating repository `README.md` Peanuts and Hay contracts across a source tree (use `egm-bootstrap` instead).

## Delegation

A Goldfish runs in a fresh context with no conversation history. Spawn each
subagent with your harness's subagent tool (Antigravity: `invoke_subagent`; Claude Code: `Agent`; Codex: `spawn_agent`). Each subagent is defined in `agents/<file>.md`, and its
frontmatter `name` (for example `egm-zoom-out`) is the subagent type to request
where your harness registers named subagents. Otherwise spawn a general-purpose
subagent and tell it to read that persona file first. Pass the prompt verbatim
and wait for the report. If your harness cannot nest subagents,
use direct dispatch instead of the synthesizer. See `docs/harnesses.md`.
If your harness has no subagent tool, stop and tell the user: a review in the same context is not a Goldfish review.

## Execution Constraints (CRITICAL)

1.  **Artifact-First Delivery (MANDATORY)**: Never dump full skill files, reference bundles, or long templates into chat. Write all skill files to `skills/<slug>/` using your file-writing tool, persist them, and notify the user in chat.
2.  **Canonical Directory Layout**: Every Orchestrator / Workflow skill **MUST** include:
    *   `SKILL.md` (`<= 8,192` bytes, with `name` and single-block `description <= 400` characters)
    *   `agents/openai.yaml` (display metadata, short description, icon paths, and brand color `#1B6EF3`)
    *   `assets/icon.svg` (24x24 vector SVG icon)
    *   `references/execution_instructions.md` (Design-only scope, one-question-at-a-time, and contradiction auditing rules)
    *   `references/document_standards.md` (Rubrics and quality bars evaluated by the skill)
    *   `references/goldfish_personas.md` (Bundled Goldfish reviewer definitions for zero-context spawning)
    *   `references/templates.md` (Markdown artifact layouts produced by the skill)
3.  **Plain-English & Anti-Glazing Standard**: Write all skill instructions, descriptions, and templates in direct, jargon-free plain English. Eliminate sycophancy, lead with critique first, and never use validating flattery adjectives or polite apologies.
4.  **Interaction Invariants**: Every interactive checkpoint gate defined inside a generated skill MUST contain strictly one question (`len(questions) == 1`), set `is_multi_select: false`, be the sole tool call in the turn after emitting visible chat summary text, and omit `(Recommended)` prefixes on Option 0.
5.  **Strict Size & Hygiene Caps**: Keep `SKILL.md` under `8,192` bytes (`8 KB`) and under `500` lines, ensure `0` unpopulated placeholders in persisted files, and avoid em-dashes or en-dashes in YAML frontmatter.

## Inputs

*   **`SkillName`**: Kebab-case identifier (`^[a-z0-9]+(-[a-z0-9]+)*$`, e.g., `egm-security-audit`).
*   **`SkillArchetype`**: Either `orchestrator` (workflow skill in the primary Elephant context with `agents/openai.yaml`, `assets/icon.svg`, and `references/`) or `persona` (stateless read-only Goldfish reviewer with `Mode: BRAINSTORM` and `Mode: REVIEW` branches).
*   **`TargetArtifact`**: Primary Markdown file written by the skill or output schema returned to the orchestrator.

## Execution Workflow

### Step 1: Archetype & Boundary Classification

1.  **Check Existing Skills**: Confirm whether `<SkillName>` already exists. If it exists, stop and ask the user whether to update it or choose a new name.
2.  **Select Archetype Blueprint**: Read [references/templates.md](references/templates.md) to select the blueprint:
    *   **Archetype A (`orchestrator`)**: Cross-harness header, `## Overview`, `## Delegation`, `## Execution Constraints (CRITICAL)`, `## Inputs`, `## Execution Workflow` with numbered steps and JSON single-select gates, and `## Bundled References`.
    *   **Archetype B (`persona`)**: `# Core Mandates (Universal Goldfish Context)`, `# Role`, `# Instructions` (`### IF Mode: BRAINSTORM`, `### IF Mode: REVIEW`, `### Audit Vectors`), and `# Output Format` (`[Blocker | Major | Nit]`).

### Step 2: Scaffold Multi-File Skill Directory

Write the directory tree under `skills/<SkillName>/` using your file-writing tool:

1.  **Write `agents/openai.yaml`**: Populate `display_name`, `short_description` (`<= 60` chars), `icon_small: "./assets/icon.svg"`, `icon_large: "./assets/icon.svg"`, and `brand_color: "#1B6EF3"`.
2.  **Write `assets/icon.svg`**: Write a 24x24 two-tone blue SVG icon (`#1b6ef3` primary, `#7cacf8` accent).
3.  **Write Bundled `references/` Files**: Tailor `references/execution_instructions.md`, `references/document_standards.md`, `references/goldfish_personas.md`, and `references/templates.md`.

### Step 3: Author `SKILL.md` in Exact EGM Style

Write `skills/<SkillName>/SKILL.md` following [references/document_standards.md](references/document_standards.md):

1.  **Frontmatter**: Include `name: <SkillName>` and `description` (`<= 400` chars) stating what the skill does, what artifact it writes, and when to trigger it ("Use when...").
2.  **Cross-Harness Preamble & Delegation**: Place the Codex and Claude Code integration note beneath the H1 title and include the `## Delegation` block.
3.  **Deterministic Step Gates**: Use fenced JSON single-select specifications (`len(questions) == 1`, `is_multi_select: false`) and document how each option dispatches execution or yields the turn.

### Step 4: Validate & Persist Skill Package

1.  **Run Structural Audit**: Verify all referenced files exist in `skills/<SkillName>/`, `SKILL.md` is `<= 8,192` bytes and under 500 lines, and a blank line precedes every list.
2.  **Persist Across Repos & Skill Library**: Sync `skills/<SkillName>/` into `elephant-goldfish-model/skills/`, `Agents_Skills/skills/`, `Skill_Database/curated/skills/`, and `Skill_Library/sections/Bundle_26_Google_Elephant_Goldfish_Agent_System/<SkillName>.md`.

## Bundled References

*   **EGM Skill Layout & Blueprints**: [references/templates.md](references/templates.md)
*   **EGM Skill Quality Bar & Rubric**: [references/document_standards.md](references/document_standards.md)
*   **Core Execution Instructions**: [references/execution_instructions.md](references/execution_instructions.md)
*   **Goldfish Persona Catalog**: [references/goldfish_personas.md](references/goldfish_personas.md)

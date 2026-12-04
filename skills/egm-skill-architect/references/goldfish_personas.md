# Goldfish Persona Catalog (`goldfish_personas.md`)

Reference catalog of the standard stateless Goldfish personas used across EGM
skills when wiring `Reviewers` lists in `egm-review`, `egm-review-loop`,
`egm-brainstorm`, or custom EGM orchestrator skills.

| Persona Skill Name | Shortname (`agents/<file>.md`) | Primary Review Standard | Brainstorm Lens | Core Focus |
| :--- | :--- | :--- | :--- | :--- |
| `egm-zoom-out` | `zoom_out` | `zoom-out-standard` | Contrarian / YAGNI | High-altitude simplicity, minimalism, YAGNI, anti-weeds, and existing codebase reuse |
| `egm-comprehension` | `comprehension` | *(Self-containment paraphrase)* | UX & Developer Ergonomics | Zero assumed institutional knowledge, mandatory paraphrase first, undefined project terms |
| `egm-design` | `design_critic` | `feature-spec-standard` | Cost, Quota & Token Economics | System architecture, scalability, peak QPS/token budgets, faulty assumptions, unmitigated failure modes |
| `egm-structural` | `structural` | `feature-spec-standard` | Long-Term Tech Debt & Maintenance | Heading hierarchy, blueprint headers, Markdown formatting, coupling risks |
| `egm-style` | `style` | *(Editorial precision)* | Objective Framing & Scope Precision | Dry engineering precision, brevity, stripping hyperbole, buzzwords, and subjective claims |
| `egm-implementation-readiness` | `implementation_readiness` | `implementation-readiness-standard` | Migration & Backward Compatibility | Zero leftover design choices for the implementer, exact file-level actions, rollout/rollback safety |
| `egm-codebase-details` | `codebase_details` | `implementation-readiness-standard` / `re-implementation-standard` | Observability & SRE Debuggability | Pedantic verification that documented files, symbols, flags, and edge cases match real source code |
| `egm-synthesizer` | `synthesizer` | *(Swarm aggregator)* | Multi-lens compilation | Spawns parallel Goldfish subagents, deduplicates findings into Blocker/Major/Nit, writes report artifacts |
| `egm-bootstrap-orchestrator` | `bootstrap_orchestrator` | *(Peanuts & Hay contract schema)* | N/A | Partitions directory subtrees and coordinates parallel `README.md` contract generation |

## Universal Goldfish Invariants

Every Goldfish persona created or referenced by an EGM skill must enforce:

1.  **Strict Read-Only Protocol**: No file-writing, file-editing, or build tools.
2.  **Stateless Mindset (Goldfish Isolation)**: Zero conversation history from the Elephant session.
3.  **No Chitchat**: Output only structured findings and technical rationale.
4.  **Dual-Mode Support**: Support both `Mode: BRAINSTORM` (concept stress-testing) and `Mode: REVIEW` (document line-range auditing) with `[Blocker | Major | Nit]` severities.

## Execution Instructions

*   **Design-Only Scope**: When a generated EGM skill operates in design,
    review, or documentation mode, it is strictly forbidden from writing,
    modifying, or building any production implementation files (e.g., `.h`,
    `.cc`, `.py`, `.go`, `.swift`, `.ts`) in the source tree. It may only write
    illustrative code inside a markdown draft block or in a temporary scratchpad
    file outside the project repository.
    *   **Scratchpad Location (CRITICAL)**: Temporary scratchpad files MUST be
        written ONLY outside the project source tree (e.g., under `/tmp/` or the
        active workspace scratch directory).
    *   **HOW TO RESPOND**: If the user asks for production code while a design
        or review workflow is active, explain that the workflow produces design
        documents and review reports only. Ask whether to continue the workflow
        or exit for implementation.
*   **Explicit Consensus Gates**: Confirm with the user and achieve explicit
    agreement at each step transition. Do not advance past a checkpoint gate
    without the user's explicit selection. Challenge weak assumptions at every
    step.
*   **ONE QUESTION AT A TIME (CRITICAL)**: Never ask more than one question in a
    single turn. Present exactly one question or single-select gate, wait for
    the user's response, and only then proceed. Do not bundle multiple questions
    in a single turn.
*   **NO SUMMARIES (CRITICAL)**: Do NOT include a "Summary of work", "Status",
    "Adherence", or "Rule checklist" in final responses. Respond only with the
    technical content, artifact link, and next step.
*   **Contradiction Auditing (MUST ENFORCE - CRITICAL)**: If a contradiction is
    detected between the user's new requests and earlier goals or architecture,
    **do NOT modify any files**. Respond in plain text, point out the exact
    contradiction, and ask for resolution before calling any file-writing or
    file-editing tool.

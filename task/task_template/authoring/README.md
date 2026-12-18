# Private authoring record

## Scientific scope

- Research need and source: [What real research question is this based on, and why does it matter?]
- Core judgment: [What scientific inference, comparison or decision does this task assess?]
- Evidence and scope: [What supports that judgment within the provided data, tools and budget? What claims go beyond the available evidence?]
- Expert authoring prototype: [T01–T13 ID, if applicable]

## Versioned review evidence

- Task ID and version: [Commit SHA, package digest or equivalent]
- Target environment and reference run: [Environment and link or path to run artifacts]
- Verifier runs: [Links or paths and actual rewards for a valid submission, an empty submission and a well-formed scientific wrong answer. Include applicable tolerance, alternative-answer and shortcut checks.]
- Independent checks or review notes, if available: [Link or path, applicable conditions and uncertainty, and how discrepancies were resolved]

Use `provenance/` for source and licensing records and `rubric.yaml` for required checks. Store files used by the reference solution with the solution and files read by the verifier with the tests. Link evaluator-side records from their existing location. If a task changes, record which checks were affected and link the new evidence.

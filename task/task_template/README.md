# Submit a MatterMysteryBench task

Copy this directory to `task/<task-id>/`. Use the same stable ID in the directory name, `metadata.task_id` and `task.name` (as `mattermysterybench/<task-id>`). Replace the bracketed prompts and `REPLACE_...` values, and remove template instructions from the agent-facing files. Use one frozen task version for the problem, inputs, tool access, reference solution and scoring evidence.

| Path | What to submit | Who gets it |
| --- | --- | --- |
| `problem.md` | A self-contained scientific question, constraints and deliverable contract | Agent and evaluator |
| `environment/` | Available inputs, tools, usage instructions and resource limits | Agent and evaluator |
| `task.toml` | Task ID, catalog metadata, runtime settings and artifact paths | Evaluation harness |
| `solution/reference_solution.md` | The standard expert trajectory and resulting answer | Evaluator only |
| `solution/solve.sh` | The executable reference entry point | Evaluator only |
| `tests/` | Isolated verifier and any private reference fixtures it needs | Evaluator only |
| `authoring/` | Scientific rationale, sources, rubric and versioned validation evidence | Evaluator only |

## Define the scientific task

Start with a real materials or chemistry research question. State the scientific judgment the agent must make, the evidence available, and the scope within which the conclusion can be supported. Specify fixed conditions, constraints and budgets. Give the agent room to choose how to solve and validate the result. A fixed model or objective is appropriate when the agent still makes meaningful choices about modeling, computation, evidence or verification.

Choose deliverables that capture the scientific work. Use the task's own schema and file names, such as a JSON decision, a CSV prediction table, or structured results with supporting figures, structures or run artifacts. Specify which outputs are required, their paths, fields, units, ID rules, and the acceptance conditions that the agent needs to know.

Describe how the agent gets evidence. Fixed data need readable inputs and clear conditions. Simulations need runnable tools, relevant starting parameters and a feasible compute budget. Historical experimental replay needs a documented query interface, a per-run budget, private holdout results and evaluator-controlled query records. Name the evidence source accurately in the prompt.

## Classify the task

In `task.toml`, use the current MMB material and research-task codes. Assign every applicable label on each axis based on what the task actually studies or asks the agent to deliver.

- Materials: M1 all-inorganic discrete species, M2 discrete metal–organic compounds, M3 organometallic species, M4 organic small molecules, M5 polymers, M6 biomacromolecules, M7 inorganic extended solids, M8 organic extended solids, M9 metal–organic extended solids, M10 composites and hybrids, M11 material type unspecified.
- Research tasks: T1 composition and structure design, T2 synthesis routes and condition optimization, T3 processing and forming, T4 structural and compositional characterization, T5 property prediction and method evaluation, T6 mechanism and failure diagnosis, T7 structure–property relationships and testing general trends, T8 iterative optimization and closed-loop decisions, T9 application validation and in-service assessment.

If an expert authoring prototype applies, record its T01–T13 ID in `authoring/README.md`. These IDs refer to the authoring prototypes for evidence sources and task designs.

## Validate the evaluation package

Record the source for the expected results and link supporting outputs from the reference solution or the scoring rubric. Keep private files needed by the verifier in `tests/`. Evaluators can link review and run records from `authoring/README.md` or their private evaluation workspace. An extra directory for independent checks is optional when the task has files that need it.

1. Trace every required scientific result to the same-version reference solution and to evidence the verifier can check. Explain tolerances, equivalent results and any limits on interpretation in the rubric.
2. Build the agent and verifier environments, inspect the agent-visible files and mounts, and run the verifier in the target environment. Check that a credible reference submission receives `1`, an empty submission receives `0`, and a well-formed answer with a materially wrong scientific result receives `0`. Check applicable tolerance boundaries, valid alternatives and shortcuts. Retain the actual rewards and logs under the same task version in the evaluator's records.
3. Inspect the shortest route to a pass. Check for leaked answers in file names, source materials, logs, tools and visible mappings. Verify that plausible but unsupported claims cannot satisfy the required checks.
4. Keep the reference trajectory, hidden truth and review evidence private during evaluation. Stage the complete package for the evaluator using the repository's Harbor build command. Distribute only the agent-facing files and approved resources to solvers.

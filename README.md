# MatterMysteryBench task template

This repository contains a **blank authoring template**, one engineering pilot (`task_example_01`), and five proposed examples (`task_example_02`–`task_example_06`). The five proposed examples follow the directory schema but are **not yet validated scientific evaluation tasks**. Their audit and release gates are recorded in `docs/examples_02_06_audit.md`.

The worked example has a published `answer.json` contract, a hidden correct answer, an executable oracle, and an independent objective verifier for its engineering pilot. It does **not** answer the original research question. `task/task_example_01/authoring/scientific_brief.md` preserves that question; `task/task_example_01/authoring/evidence/fc4_gap.md` records the missing fourth-order data and the resulting scientific acceptance gap. Simulated run records illustrate the historical pilot.

## Layout and access

| Path | Purpose | Agent access |
| --- | --- | --- |
| `task/task_template/task.toml` | Harbor metadata and resource limits | Harness |
| `task/task_template/problem.md` | The sole, open-ended scientific problem description | Yes |
| `task/task_template/environment/` | Per-task reproducible compute environment, data, tools, and optional skills | Yes |
| `task/task_template/solution/` | Standard expert trajectory and executable reference solution | No during evaluation |
| `task/task_template/tests/` | Isolated, objective verification | No during evaluation |
| `task/task_template/authoring/` | Rubric, provenance and validation evidence | Never |
| `task/task_example_01/` | Worked scientific task with eight NIMS source datasets and a reference investigation | Role-dependent, as above |
| `task/task_example_02_*/` through `task/task_example_06_*/` | Proposed examples for five additional discovery types; see the scientific audit before evaluation | Role-dependent, as above |
| `initial_submit/initial_submit_template/` | Initial proposal: one-question description, input data inventory, and oracle | Authors only |
| `runs/` | Agent trajectories and run artifacts | Evaluation pipeline |

The task template directories and `runs/` have READMEs describing their intended contents. Directory READMEs are authoring documentation; mount only the materials authorized for the agent.

The `initial_submit/initial_submit_template/` folder intentionally contains **only three files**: `problem.md`, `input_data_description.md`, and `solve.sh`. Copy this folder for an initial proposal before expanding it into a full task.

## Authoring a task

Use the [full submission template](task/task_template/README.md) to package a task with its scientific question, agent environment, same-version expert reference trajectory and independent verifier. The template specifies task-dependent deliverables and the evidence required to validate binary scoring.

The shell entry points deliberately fail until a real task is authored.

## Harbor integration

Harbor currently expects an `instruction.md` file for its standard task loader, whereas this MMB schema has one source of truth named `problem.md`. At packaging time, generate `instruction.md` from `problem.md` in a build/staging directory. The repository already contains Harbor's `solution/solve.sh`. The `task.toml` uses Harbor configuration keys plus free-form MMB metadata. Validate it against the installed Harbor version before an evaluation run. The blank-template `tests/test.sh` writes zero reward and exits nonzero until replaced.

## Publication boundary

For a live benchmark, keep `solution/`, `tests/`, and `authoring/` private until the intended evaluation release; a public GitHub repository cannot enforce the runtime access boundary.

Harbor references: [task creation guide](https://github.com/harbor-framework/docs/blob/main/guides/creating-tasks.mdx), [configuration example](https://github.com/harbor-framework/terminal-bench/blob/main/docs/task-template.toml).

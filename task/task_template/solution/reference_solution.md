# Reference solution

[Record the frozen task version, the agent-visible inputs used, the tools and versions actually available for that run, and the runtime or query budget. Produce this solution with the same problem, data access and tools available to the agent.]

## Standard expert trajectory

List the steps in execution order. Split steps where an observation changes the next analysis or decision. Reference the actual input and output artifacts so a reviewer can follow the evidence.

| Step | Tool, command or operation | Input and analysis performed | Result or evidence and what it supports |
| --- | --- | --- | --- |
| 1 | [Tool and invocation, or manual analysis] | [Visible inputs, parameters, and scientific reasoning] | [Observable result, output path and interpretation] |

## Final result

[Give the expected answer in the task's deliverable format or link to the generated artifact. Connect each required result to the trajectory and state the scope and uncertainty of the conclusion. Record equivalent answers or alternative valid evidence when relevant.]

[Give the reproduction entry point and record the linked run artifacts, elapsed time and observed reward. For a long run, document the inputs, provenance and revalidation procedure for any retained outputs. Keep verifier-only labels and fixtures out of the expert's solve path.]

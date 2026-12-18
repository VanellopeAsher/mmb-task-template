# Agent environment

Describe the exact environment available for the task. State how to open it, where the inputs are, how to invoke the tools, what access and compute limits apply, and how to write the deliverables. Pin versions and check required dependencies in the target environment. Use `data/` for inputs and their manifest, `tools/` for tool instructions and runnable interfaces, and `skills/` for optional reusable Agent Skills. If a directory is omitted, update its `COPY` instruction in the Dockerfile.

Provide the data and tools a researcher needs to carry out and validate the work. Document the capabilities and limits of each tool so the agent can choose an approach. The same environment and access rules apply to the reference solve. Keep the contents of this directory safe to expose to the agent.

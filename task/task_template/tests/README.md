# Independent verifier

Run `test.sh` in the separate verifier environment. Read the artifacts declared in `task.toml` at the paths specified in `problem.md`. Check the scientific results against the evidence and rule in `authoring/rubric.yaml`. Accept equivalent valid results and apply task-specific tolerances. For feedback tasks, use evaluator-controlled logs for checks that depend on actual tool calls or budget use.

Write binary reward to `/logs/verifier/reward.txt`. Write `1` when all required checks pass and `0` for an incorrect, missing or malformed submission. Preserve diagnostic scores separately where useful. Keep private fixtures and verifier code in this directory, with access to the agent's submitted artifacts only as needed. Validate the reference submission, no submission and a well-formed scientific wrong answer against the same version. Use the recorded reward and logs to verify each case.

The blank entry point writes `0` and exits nonzero so that an unfinished verifier is visible.

# Autonomous Execution Rules
- Execute the entire task end-to-end without stopping to ask for confirmation, approval, or permission to proceed to the next step.
- Do NOT pause between phases or present a plan and wait for a "continue" prompt. Implement the plan immediately.
- If a command, build, or test fails, diagnose and fix the error automatically until everything passes.
- Only stop and ask the user if you encounter a destructive action (like deleting a database) or missing credentials/API keys that cannot be inferred.

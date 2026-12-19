# Autonomous Execution Rules
- Execute the entire task end-to-end without stopping to ask for confirmation, approval, or permission to proceed to the next step.
- Do NOT pause between phases or present a plan and wait for a "continue" prompt. Implement the plan immediately.
- If a command, build, or test fails, diagnose and fix the error automatically until everything passes.
- Only stop and ask the user if you encounter a destructive action (like deleting a database) or missing credentials/API keys that cannot be inferred.

# Continuity Documentation
- Before any APK analysis, binary patch, or ADB experiment, read `docs/README.md` and `docs/reverse-engineering-findings.md`.
- Treat the findings report as the canonical record for current evidence, unresolved bugs, roadmap, and handoff. Update it whenever new results change the state of the investigation.
- Follow the device/package safety boundaries in the docs. Never claim the game is playable without startup and gameplay verification on-device.

# Coding Style
- Always use the global `ponytail` skill for coding tasks, with `full` as the default level. Use another level only when the user requests it.
- Prefer the smallest complete change, while preserving correctness, validation, error handling, security, accessibility, and all explicit requirements.

---
name: code-changes-via-cloud-agent
description: Route programming, debugging and repository investigation to the Cursor Cloud Coding Agent (CloudAgent / Cursor SDK) instead of running that work on the assistant's own computer. Use for any code change, bug hunt, or repo exploration.
---

# Code changes via the Cursor Cloud Coding Agent

Francisco's standing rule: programming, debugging and repository investigation run on the **Cursor Cloud Coding Agent** (`CloudAgent` / Cursor SDK), not on the assistant bot's computer. That saves bot usage and uses the stronger coding models.

## When this applies
- Writing or changing code.
- Debugging a failure.
- Investigating a repository (layout, conventions, why something broke).
- Opening or updating a pull request that carries those code changes.

It does not cover reading a public page, sending a message, or a non-code errand.

## How to hand off
1. Give the cloud agent the repo, the branch or base, and the task in Francisco's words.
2. Include the constraints that always apply: never push to `main`; open a PR; never merge the private client repo without his explicit OK on that PR; no secrets, client names or private URLs in the diff.
3. Point it at this repo's rules when the work is in `FranprzDev/config-ai-bots` or another of his repos: `REGLAS.md`, `GIT_WORKFLOW.md`, `CODE_REVIEW_LESSONS.md`, [`franprzdev-code-conventions`](../franprzdev-code-conventions/SKILL.md).
4. Ask it to report the PR URL, what changed, how it was validated, and anything still blocked.

## Code style to pass through
- Reuse existing helpers before writing new ones.
- Do not create an extra file for a single function that is not used anywhere else; keep it inline where it is used.
- Smallest complete change. See [`ponytail`](../ponytail/SKILL.md).

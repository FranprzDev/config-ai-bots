# PR checklist

The 16 checks I run before opening or updating a pull request, in my own repos and in contributions to other people's repos. A project's own `CONTRIBUTING.md`, `AGENTS.md` or `CLAUDE.md` wins over this list when it is stricter. Companion docs: `GIT_WORKFLOW.md` (how work reaches the repo) and `CODE_REVIEW_LESSONS.md` (code conventions).

## Choosing the work

1. **Right base branch.** Open against the branch the repo names (`main`, `develop`): in Git Flow projects features go to `develop`. Branch off that same base.
2. **No duplicates.** Search open and merged pull requests, and issues, for the same fix before writing code. If it exists, extend that PR or comment on it instead of opening another.
3. **The repo takes outside contributions.** Check recent merged PRs for `author_association: NONE`. If only maintainers get merged, do not open.
4. **AI policy.** Read `AGENTS.md`, `CONTRIBUTING.md` and `SECURITY.md`. If the repo asks contributors to declare AI use, declare it in the PR body. If it forbids AI work, skip the repo.

## The change

5. **The bug is real and reproduced.** A failing test, or a real run, that shows the bug before the fix. No speculative "improvements" and no change nobody asked for.
6. **One test per behaviour that changes.** The new test fails without the fix and passes with it.
7. **No filler tests.** No tests that assert the mock, restate the implementation or cover code the PR does not touch. If the repo has no test suite, do not introduce one.
8. **Small diff.** Around 100 lines is the target, 300 is the ceiling. If it grows, cut scope or split the PR.
9. **One concern per PR.** No drive-by refactors, formatting, renames or dependency bumps riding along.
10. **Follow the maintainer's corrections literally.** Apply exactly what the reviewer asks, where they ask it. Do not reinterpret it and do not "improve" around it.

## Before pushing

11. **Repo checks locally.** Run the project's tests, lint, typecheck and build, and paste the commands with their result under Validation.
12. **Mergeable at all times.** Rebase onto the base branch when it moves: no conflicts, no merge commits, no stale branch.
13. **PR body with What / Why / Impact / Validation**, referencing the issue when there is one.
14. **Ready for review, not draft.** A draft only while the work is unfinished and the PR is a checkpoint. Title short and descriptive.
15. **Commits in English**, `type: description`, no comments added to code, nothing unrelated staged.
16. **Nothing private.** No secrets, tokens, client names, emails, phone numbers, private URLs or internal paths, in the diff or in the PR text.

## After the review

- Answer every review comment in the thread it was raised in, in one commit that names what it resolves.
- Rebase and re-check mergeability after each merge to the base branch.
- Once the PR is clean and green, merge it pinned to the reviewed head. In a client's private repo, never merge without the owner's explicit OK on that PR.

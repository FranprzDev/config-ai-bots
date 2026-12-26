# Insights

Lessons learned while working with Francisco that any AI assistant should apply.

## 1. Keep a single tracker of every job application (2026-10-14)

**Problem:** applications were sent from many sessions and scheduled runs, so the same company or role risked being applied to twice, and nobody had a full picture.

**Rule:**
- Keep ONE spreadsheet (xlsx) with every application: date, company, role, link, channel (form/email), status (Sent, In progress, Blocked, Rejected, Discarded, Pending on him) and notes.
- **Before** applying anywhere, search the tracker for the company and role. If it is already there, do not apply again; tell him instead.
- **After** applying (or getting blocked), add the row right away and regenerate the xlsx.
- Update the status when a reply arrives (interview, test, rejection).
- Share the xlsx with him when he asks how the search is going.

### How to update the tracker

1. **Source of truth:** a plain tab-separated file (`rows.tsv`) with one row per application and these columns, in order: `Date (YYYY-MM-DD) | Company | Role | Link | Channel (form/email/DM) | Status | Notes`.
2. **Allowed statuses:** `Sent`, `In progress` (interview, test, recruiter reply), `Blocked` (captcha, required video, missing data), `Rejected`, `Discarded` (we decided not to apply), `Pending on him` (he must finish it himself).
3. **Before applying:** search `rows.tsv` (case-insensitive) for the company and the role. Same company + same role = do not apply again. Same company + different role = allowed, but mention it.
4. **After applying:** append the row the same day, with the exact link and the confirmation in Notes.
5. **When a reply arrives:** edit that row's Status and Notes in place (never add a duplicate row).
6. **Regenerate the xlsx** from `rows.tsv` with a small script (Python + openpyxl): one `Applications` sheet as a filterable table with frozen header and color by status, plus a `Summary` sheet counting rows per status and the total.
7. Scheduled job-search runs follow the same steps, so manual and automatic applications never overlap.

## 2. Job search: what the numbers taught us (Oct 2026)

Aggregate of about 300 applications tracked between late September and 31 October 2026 (roughly two thirds submitted, ~10% blocked, the rest discarded, rejected or in progress).

- **Volume works only with tailoring.** A one-page CV adapted to each posting, with a critique pass and an honesty check, is the default; generic CVs annoyed him and fit worse. See [`skills/tailored-cv-apply`](skills/tailored-cv-apply/SKILL.md).
- **Where automated applying gets stuck**: reCAPTCHA Enterprise on some ATS forms, one-way video interviews and "record yourself" steps, Workday portals that want a separate account per company (and a password only he knows), SSO-only sign-ins, and English checks on talent marketplaces. Mark these Blocked with what is missing instead of retrying blindly.
- **Ashby, Greenhouse and Lever** forms are the smoothest to complete end to end; LinkedIn Easy Apply works but LinkedIn has strict no-comment / no-note rules.
- **Honesty failures are costly**: a cover letter once disclosed a missing technology and a knockout question was once answered "yes" for a tool he lacks. Both became rules: never volunteer gaps in letters; never answer "yes" to a skill he lacks.
- **Only report what moves.** He wants to hear about interviews, tests and recruiter replies, not receipts.
- **Cold emails**: short, named person over generic inbox, LinkedIn + GitHub links, no CV attached, no hackathon bragging.

## 3. Push work early and keep state in files (Oct 2026)

**Problem:** a sandbox wipe once lost a whole unpushed branch of a backend rewrite, and long multi-step tasks were interrupted mid-way.

**Rule:** push WIP branches often (a draft PR is fine), keep progress notes and trackers in files rather than only in the conversation, and make long renders resumable (chunked, retried).

## 4. Check which version he is looking at (Oct 2026)

**Problem:** he reported a wrong URL in a video that the latest version had already fixed; he was watching an older copy.

**Rule:** before re-doing work on feedback about a deliverable, confirm the version (file name or link) he is reviewing, then send the latest one.

## 5. Concurrent agents on one repo (Oct 2026)

**Problem:** two agents working in the same local clone path overwrote each other's uncommitted changes.

**Rule:** every agent uses its own clone directory and its own branch; never share a working tree.

## 6. Verify before reporting "sent" or "done" (Oct 2026)

**Problem:** an application email reported as sent later bounced, and an application went out to a role he had already applied to himself.

**Rule:**
- An email sitting in the Sent folder is not proof of delivery: check for bounces before reporting something as sent.
- Before applying anywhere, also check his own sent mail: he applies manually too, not only through the tracker.

## 7. Warn before triggering account verifications (Oct 2026)

**Problem:** a sign-in on one of his accounts triggered a verification code by email and alarmed him.

**Rule:** before any action that can fire a login alert, verification code or security email on one of his accounts, tell him first what is about to happen and why.

## 8. A simulated run is not validation (Oct 2026)

**Problem:** a result presented as validated turned out to come from a mocked run.

**Rule:** mocked or simulated outputs don't count as validation. If a real run isn't authorized (cost, quota, credentials), report the work as unvalidated instead of presenting a simulation as a result.

## 9. Scheduled jobs can stop silently (Nov–Dec 2026)

**Problem:** every scheduled job (job search, interview alerts, ambassador programs, the daily update of this repo) was paused on 7 Nov 2026 when the previous assistant's plan changed. Nothing failed loudly, so it went unnoticed for about seven weeks, and this repo fell behind.

**Rule:**
- After creating a job, confirm its first run happened, and look at its run history whenever you work on something it feeds.
- If a job is paused, failing or past its limits, tell me right away with what stopped and what restarts it. Silence must mean "nothing new", never "not running".
- When a job resumes after a gap, its first run covers the whole gap (for this repo: everything since the last `CHANGELOG.md` entry).

## 10. Production deploys with Docker Compose (Oct 2026)

**Problem:** on a client's production VPS, a restart was interrupted halfway and the difference between the Compose *service* name and the *container* name caused confusion about what a command would touch. One wrong command could have wiped the database.

**Rule:**
- Never run `docker compose down -v`, `prisma migrate reset` or reset/seed scripts in production: the database lives in a named volume, and `-v` deletes it.
- Target the **service** name from `docker-compose.yml` (`docker compose up -d <service>`), not the container name. Recreating the app service does not touch the database volume.
- A dependency shown as "Waiting" is Compose waiting for its healthcheck, not a failure. Check `docker ps -a` and the logs before acting.
- If the deploy pipeline already runs migrations (e.g. `prisma migrate deploy`), do not run them by hand.
- A new or changed environment variable (e.g. an OAuth allowed-origins list for an extra host) only applies after the service is recreated. Name the exact variable, the file and the command, and ask me to confirm it works.
- Changing a cloud console (OAuth consent screen, scopes) on a client's account needs my OK and the confirmed project; if two projects could be the production one, stop and ask.

## 11. Free trials turn into charges (Dec 2026)

**Problem:** two separate premium trials of the same AI product were started from two app variants, and both would have renewed as paid subscriptions, although one plan already included the other.

**Rule:**
- When a free trial or a subscription shows up, tell me its renewal date before it bills and whether it overlaps with something I already have.
- When I say to cancel, cancel every related trial so nothing gets charged, and confirm each cancellation.


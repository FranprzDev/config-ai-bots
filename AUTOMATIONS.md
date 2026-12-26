# Recurring automations

Active routines as of 26 Dec 2026, after usage optimization. Times are Argentina time (America/Argentina/Tucuman, UTC-3). Private inputs (contact details, salary numbers, account logins, tracker locations) are given to the assistant privately, never stored here.

Common rules for every job:
- Message me **only when there is something new**, in short Rioplatense Spanish. Silence otherwise.
- Never reply to emails or recruiters on my behalf from a scheduled run unless the job says so; offer to reply.
- Honesty limits from `REGLAS.md` §1 and §8 always apply.
- Prefer event-driven triggers (e.g. Gmail listeners) over polling crons. When daily freshness is not essential, use a coarse schedule (e.g. Mon/Wed/Fri) instead of daily.

Older cadences (job search 5×/day, interview alerts every 3 hours, daily ambassador checks, daily contest mail, daily repo update, daily Shorts) are no longer the active set.

## 1. Daily remote job hunt (5 tracks)
- **Schedule**: Mon/Wed/Fri ~10:00 ART, flexible ±30 min. Reduced from daily to save usage. Stops when I say I found a job.
- **Tracks**: Applied AI, Forward Deployed Engineer, Backend, Frontend, Fullstack. CVs: https://franprz.vercel.app/cv.
- **Search** new remote postings since the last run: programmer, AI / LLM / forward deployed, full-stack, backend and frontend roles open to Argentina/LatAm. Sources: LinkedIn Jobs, Greenhouse, Lever, Ashby, Workable, Teamtailor, Get on Board, Himalayas, company career pages.
- **Filter out**: data engineering / ML pipelines, roles requiring residency, citizenship or a visa I don't have (without sponsorship), Go as main language, Silver.dev, scams, roles clearly paying below my floor, anything already in the tracker.
- **Apply directly, without asking** (my rule): fill the whole form from what you know about me, upload a **one-page CV tailored to that posting** ([`skills/tailored-cv-apply`](skills/tailored-cv-apply/SKILL.md)). Salary: my private ask level, or my range when a range is allowed. Availability: full-time remote on US and EU hours, **1 week notice**. English: intermediate (B1). Never claim tools or years I don't have; in cover letters don't volunteer gaps. Never say I live near an office: I live in Tucumán, open to relocating to Europe after graduating (Dec 2027), with visa sponsorship. If a form needs something only I can give (my own video, references), mark it Blocked and ask me.
- **LinkedIn**: only apply (Easy Apply or the external link). Never comment on posts, never add notes to connection requests.
- **Log** every application (or block) in the single tracker before/after applying (see `INSIGHTS.md` §1).
- **Notify**: only applications that advance (interview, screening, challenge, recruiter reply), plus steps I still have to do myself. Do not report routine submissions from this hunt.

## 2. Fully funded 2027 international programs hunt
- **Schedule**: every 3 days ~11:00 ART, flexible ±30 min.
- **Look for** international internships, fellowships, research programs and tech/AI conferences for 2027 that match `REGLAS.md` §11: free to apply (no application fee), and fully funded — or at least accommodation/stipend-funded so I only cover airfare.
- Skip anything with an application fee, and skip programs that are not open to applicants from Argentina.
- **Notify** only with new matching programs: name, funding, deadline, link, and what you need from me. Do not submit a form until I say OK, unless a standing rule already covers that program.

## 3. Instinct ban follow-up
- **Trigger**: Gmail event listener on incoming mail from `instinct.com`. This replaced weekday scheduled follow-ups to save usage.
- When a reply arrives: summarize it for me in short Rioplatense Spanish. Do not reply on your own.
- After summarizing the reply, delete this routine.

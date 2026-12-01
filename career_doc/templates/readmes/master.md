---
summary: The master resume - the superset every tailored resume is cut down from.
---

# master/

Holds `<candidate_slug>_resume_master_v<n>.md`: every usable job, project and bullet.
**It has no page limit**, and it is not a document anyone sends.

**Everything here is gitignored, including this README.**

## Why it exists

Tailoring is mostly **deletion and reordering**, not rewriting. Writing fresh prose for each
application is how the same job ends up described three different ways, and how "roughly a third"
drifts to "35%" without anyone deciding to change it.

If a bullet needs a real rewrite, change it in the master first, then cut from that version. That
keeps the improvement for later applications. Small wording changes to match an ad can stay in the
tailored resume (AGENTS.md section 8).

## Creating and updating it

Fill in `resources/` first. Then build `v1` from `templates/master_resume.md`.

Any relevant change to `resources/`, including a correction or removal, needs a new version.
Earlier versions stay, but are never reused. The master is not evidence. See AGENTS.md
sections 6 and 9.

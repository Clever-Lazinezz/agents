---
summary: One folder per company, then per role, then per doc type.
---

# applications/

**Everything here is gitignored, including this README.**

```
applications/<company_slug>/<role_slug>/
├── application.md      # status, evidence mapping, log, outcome
├── job_posting.md      # the ad, verbatim, with URL and capture date
├── resume/
│   └── <candidate_slug>_resume_<company_slug>_v<n>.md  (+ .docx)
└── cover_letter/
    └── <candidate_slug>_cover_letter_<company_slug>_v<n>.md  (+ .docx)
```

The role folder always exists, even for the only application to a company. Version numbers are per
role, so a second role at the same company starts again at `v1`.

Full rules are in `AGENTS.md`, sections 2 and 3.

---
summary: Roll-up of every application and its current status. Regenerated from application.md files.
---

# Application index

This table is a **view**, not a source. It is regenerated from the front matter of every
`applications/*/*/application.md` whenever one of them changes. If the two ever disagree,
`application.md` wins.

| Company | Role | Status | Found | Submitted | Resume | Cover letter | Folder |
|---|---|---|---|---|---|---|---|
| _no applications yet_ | | | | | | | |

## Columns

| Column | Source | Notes |
|---|---|---|
| Company | `company` | As the company writes it, not the slug |
| Role | `role` | Advertised title |
| Status | `status` | One of the values in AGENTS.md section 10 |
| Found | `date_found` | `YYYY-MM-DD` |
| Submitted | `date_submitted` | Blank until it is sent |
| Resume | `submitted_versions.resume` | Version actually sent, e.g. `v2` |
| Cover letter | `submitted_versions.cover_letter` | Version actually sent |
| Folder | path | Relative link to the role folder |

Sort newest `date_found` first. Keep closed applications in the table - the history is the point.

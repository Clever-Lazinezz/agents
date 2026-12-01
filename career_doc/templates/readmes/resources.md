---
summary: What lives in resources/, and how to add to it.
---

# resources/

**This is the only source of truth in the workspace.** Nothing about you reaches a document
unless it is in an evidence file here first. AGENTS.md section 4 lists which files count.

**Everything here is gitignored, including this README.** The setup script copied it here.

| File or folder | Holds |
|---|---|
| `profile.md` | Name, contact details, and application logistics |
| `preferences.md` | Filename slug, target roles, locale, limits, and personal rules. **Not evidence** |
| `skills.md` | Skills with evidence, languages, and the vocabulary map |
| `certifications.md` | Certifications, licenses and training |
| `education.md` | Formal education |
| `additional.md` | Awards, publications, volunteering, memberships, and breaks |
| `linkedin.md` | LinkedIn text. **Not evidence** |
| `referees.md` | Referee details, stored with their permission. **Not evidence** |
| `jobs/<employer_slug>.md` | One file per employer |
| `work_projects/<project_slug>.md` | One file per significant work project |
| `personal_projects/<project_slug>.md` | Personal, academic and volunteer projects |
| `source_docs/` | Old resumes and other raw documents. **Not evidence** |
| `interview/` | Interview progress and handoffs. **Not evidence** |
| `reference.docx` | Optional. Your own Word styles for exports |

The setup script creates the single Markdown files and `interview/progress.md`. The interview in
`INTERVIEW.md` fills them in.

## Adding a job or project

Copy the template rather than starting from a blank file. Check that the new file does not exist
first, because a copy can replace it.

- Jobs: `templates/resource_job.md`
- All projects: `templates/resource_project.md`

Leave a field blank if it does not apply. Write `unknown` if a fact is missing, and `declined` if
you would rather not say. None of these reach a document.

## The rule that makes this work

Write down the **real** number, even when it is unimpressive or approximate. "Cut processing time
by roughly a third" is usable. Having nothing written down is what creates pressure to invent
"reduced processing time 35%" later, under deadline.

When a job ad asks for something missing here, the answer is added **here** before the draft
continues. The same question never needs to be asked twice.

## Confidentiality

Keep `confidential: true` on a project unless you are sure its details may be shared. Only its
approved wording can then reach a document. Achievements in job files need `Can be shared: yes`,
or approved wording.

Use `## Not for resume` for neutral notes about what to leave out. Do not store secrets or
anything you are not allowed to share with an AI tool, because agents can read these files. See
AGENTS.md section 11.

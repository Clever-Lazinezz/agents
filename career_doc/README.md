# Career docs workspace

A private workspace for creating tailored resumes and cover letters with an AI agent, using only
facts you have confirmed.

1. **An interview** records your experience in structured files.
2. **A master resume** brings all the usable material together.
3. **Each application** gets a resume and cover letter matched to the job ad. The agent asks you
   about gaps instead of making something up.

It works for any field and career stage. This project is blank and contains no one's details.

## What you need

- An AI coding agent that can read and edit files in a folder. Claude Code reads `CLAUDE.md`
  automatically, and many others read `AGENTS.md`. If yours does not, tell it to read `AGENTS.md`.
- [Pandoc](https://pandoc.org/installing.html), to export Word files.
- Word, or another app that opens `.docx` files, to check the result.
- [Git](https://git-scm.com/), only if you want to track or share changes to the blank project.

You can fill in the files without an AI agent. See [INTERVIEW.md](INTERVIEW.md).

## Get started

1. **Copy this project** to a folder on your computer, then open a terminal in that folder.

2. **Run the setup script.** It creates your private files. It is safe to run again, because it
   never overwrites a file that already exists.

   Windows:

   ```powershell
   powershell -ExecutionPolicy Bypass -File .\setup.ps1
   ```

   macOS or Linux:

   ```sh
   sh setup.sh
   ```

3. **If you use Git, check that your files are private.** This should print both paths:

   ```
   git check-ignore resources/profile.md INDEX.md
   ```

4. **Do the interview.** Read "Before you share anything" in [INTERVIEW.md](INTERVIEW.md). Then
   open this folder in your agent and paste the starting prompt from that file.

5. **Build your master resume and start an application.** The prompts are in
   [After the interview](INTERVIEW.md#after-the-interview).

## What is private

| Private, ignored by Git | Shared, tracked by Git |
|---|---|
| Everything in `resources/` | `README.md`, `AGENTS.md`, `CLAUDE.md`, `INTERVIEW.md` |
| Everything in `master/` | The blank files in `templates/` |
| Everything in `applications/` | `setup.ps1` and `setup.sh` |
| `INDEX.md`, which lists your applications | `.gitignore` and `.gitattributes` |
| Any other file, unless `.gitignore` names it | `LICENSE`, if you add one |

Git ignores everything except the shared files named in `.gitignore`. If you add a new shared file,
follow the instructions there. The private folders do not exist until you run setup.

**Ignoring a file has limits:**

- **It only affects Git.** It does not encrypt files. It does not stop cloud sync, backups, AI
  tools, or people who use your computer from reading them.
- **It does not apply to zip files or copied folders.** To share this project, share a fresh copy
  or a Git clone. Never zip a folder you have filled in.
- **It does not affect files Git already tracks.** Never use `git add -f` here. If you commit
  something private, deleting it later does not remove it from the history.
- **Another `.gitignore` can weaken it.** Never add one to this project, especially directly
  inside `templates/`.
- **It cannot see inside shared files.** It also cannot stop you from saving private notes under a
  shared file's name. Never put personal information in a shared file, and check `git status` and
  `git diff --cached` before each commit.
- **Git adds your name and email to each commit.** Check `git config user.name` and
  `git config user.email` before you publish. Many hosts offer a private email address.

**Back up your private files.** They are not in Git, so Git cannot restore them. Regularly copy
`resources/`, `master/`, `applications/` and `INDEX.md` to an encrypted backup you trust.

**AI tools can read these files.** Check your provider's privacy settings. Do not store anything
you are not allowed to share with it.

## Make it yours

Put personal settings in `resources/preferences.md`. This includes target roles, language, page
limit, tone and extra rules. Leave `AGENTS.md` generic.

To change the fonts, margins or paper size, copy `templates/reference.docx` to
`resources/reference.docx` and edit the copy. **Do not edit the original in Word.** Word saves
your name inside the file, and the original is shared.

The template's margins are 1 inch and its paper size is US Letter. For A4, change the page size in
your copy.

## Project layout

```
.
├── README.md          # this guide
├── INTERVIEW.md       # the interview that fills resources/
├── AGENTS.md          # the rules agents follow
├── CLAUDE.md          # points Claude Code to AGENTS.md
├── setup.ps1          # setup for Windows
├── setup.sh           # setup for macOS and Linux
├── templates/         # blank forms, document templates and export settings
│   ├── readmes/       # folder guides copied by the setup script
│   └── resources/     # blank forms copied by the setup script
├── resources/         # PRIVATE: your career information, created by setup
├── master/            # PRIVATE: your master resume, created by setup
├── applications/      # PRIVATE: your job applications, created by setup
└── INDEX.md           # PRIVATE: your application list, created by setup
```

## Before you send a document

- Check that every statement is true and that you could explain it in an interview.
- Check that nothing is confidential.
- Open the `.docx` file. Check its layout, page count, contact details and company name.
- Check the document properties, including custom properties, for names or workspace details.
- Record the version you sent in `application.md`.

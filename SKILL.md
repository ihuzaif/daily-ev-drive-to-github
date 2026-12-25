---
name: daily-ev-drive-to-github
description: Sync daily EV Content reports from Google Drive ("EV Intelligence and Content Machine") to GitHub by archiving the daily brief and updating the user's GitHub profile README with the latest Market Pulse Summary. Use when the user asks to run their daily EV GitHub commit, sync Drive EV reports to GitHub, or update their profile with today's EV intelligence.
---

# Daily EV Drive-to-GitHub Sync

Automate meaningful daily GitHub commits by pulling the latest `EV Content report - YYYY-MM-DD.md` from Google Drive and publishing a clean summary to GitHub.

## Prerequisites
- **Google Drive plugin** (`gdrive` CLI) connected to the user's account.
- **GitHub plugin** (`gh` CLI) connected to the user's GitHub account (default: `ihuzaif`).

## Configuration (Customize for Your Account)
- **GitHub Owner:** `ihuzaif` (replace with your GitHub username)
- **Archive Repo:** `the-ev-network` (replace with your target repo)
- **Drive Report Prefix:** `EV Content report -`

## Workflow

1. **Locate today's report on Google Drive**
   Search for the latest daily markdown report (replace `YYYY-MM-DD` with today's date, or omit the date to find the most recent report):
   ```powershell
   gdrive readonly search --name-contains "EV Content report -"
   ```
   Pick the newest `.md` file (or Google Doc if `.md` is absent) for the target date.

2. **Download / Export the report**
   Download `.md` files directly, or export Google Docs as Markdown into a temporary/scratch folder:
   ```powershell
   gdrive readonly download <FILE_ID> --out "<scratch_dir>\ev-report-YYYY-MM-DD.md"
   # Or for Google Docs:
   # gdrive readonly export <FILE_ID> "<scratch_dir>\ev-report-YYYY-MM-DD.md" --format md
   ```

3. **Extract clean intelligence**
   From the downloaded report, extract:
   - **Title & Date** from YAML frontmatter
   - **Market Pulse Summary** (the 3–4 core bullets with verified numbers and source links)
   - **Quantitative Formulations** (key metrics/multiples)
   - **Do not** copy raw internal vault wikilinks (`[[...]]`) verbatim into public GitHub files; convert or omit them cleanly.

4. **Publish to GitHub via `gh api`**
   - **Archive the daily brief** in `<owner>/<archive_repo>` at `daily-briefs/YYYY-MM-DD.md` (create or update via `gh api -X PUT repos/<owner>/<archive_repo>/contents/daily-briefs/YYYY-MM-DD.md`).
   - **Update `<owner>/<owner>` `README.md`**: Replace the `## ⚡ Latest Daily EV Intelligence (...)` section with today's date and Market Pulse Summary bullets.
   - Always fetch the target file's current `sha` first (`gh api repos/<owner>/<repo>/contents/<path> --jq '.sha'`) before calling `PUT`.

5. **Verify**
   Confirm both commits succeeded and print the commit URLs and summary of what was published.

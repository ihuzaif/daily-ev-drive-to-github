# ⚡ `daily-ev-drive-to-github`

An **Antigravity AI Agent Skill** + standalone sync script that turns daily **Google Drive** intelligence reports into clean, structured **GitHub** commits—archiving daily briefs and keeping your GitHub profile `README.md` automatically up to date.

---

## 🧭 How It Works

```mermaid
flowchart LR
    A["Google Drive<br/>Daily Markdown / Doc Reports"] --> B["Antigravity Skill / Script<br/>Extract Market Pulse & Metrics"]
    B --> C["GitHub Archive Repo<br/>daily-briefs/YYYY-MM-DD.md"]
    B --> D["GitHub Profile README<br/>Latest Daily Intelligence"]
```

---

## ✨ What It Does

1. **Searches Google Drive** for the latest daily report (`EV Content report - YYYY-MM-DD.md` or Google Doc).
2. **Extracts clean highlights** (YAML title/date, Market Pulse Summary bullets, and quantitative metrics) while stripping internal Obsidian `[[wikilinks]]`.
3. **Archives the brief** into `<owner>/<repo>/daily-briefs/YYYY-MM-DD.md` via `gh api`.
4. **Updates your GitHub Profile `README.md`** (`<owner>/<owner>`) with the latest date and summary bullets.

---

## 🚀 Quick Install (For Others)

### Windows (PowerShell)
```powershell
irm https://raw.githubusercontent.com/ihuzaif/daily-ev-drive-to-github/main/install.ps1 | iex
```

### macOS / Linux (Bash)
```bash
curl -fsSL https://raw.githubusercontent.com/ihuzaif/daily-ev-drive-to-github/main/install.sh | bash
```

This installs `SKILL.md` into `~/.gemini/config/skills/daily-ev-drive-to-github/SKILL.md` so Antigravity automatically discovers it.

---

## 🛠️ Prerequisites

- **[Antigravity](https://antigravity.google/)** with:
  - **GitHub** plugin (`gh` CLI authenticated)
  - **Google Drive** plugin (`gdrive` CLI authenticated)
- A Google Drive folder containing daily markdown/doc reports (e.g., `EV Content report - YYYY-MM-DD.md`).

---

## 📜 Standalone PowerShell Script (No Agent Required)

If you want to run the sync directly from PowerShell or Windows Task Scheduler, use [`scripts/sync-daily-ev.ps1`](./scripts/sync-daily-ev.ps1):

```powershell
.\scripts\sync-daily-ev.ps1 -Owner "ihuzaif" -ArchiveRepo "the-ev-network" -ReportPrefix "EV Content report -"
```

### Parameters
| Parameter | Default | Description |
| :--- | :--- | :--- |
| `-Owner` | `ihuzaif` | Your GitHub username |
| `-ArchiveRepo` | `the-ev-network` | Repo where `daily-briefs/YYYY-MM-DD.md` is archived |
| `-ReportPrefix` | `EV Content report -` | Prefix to search in Google Drive |
| `-Date` | Today (`yyyy-MM-dd`) | Target report date |

---

## 🔧 Customizing for Your Own Workflow

After installing `SKILL.md`, edit `~/.gemini/config/skills/daily-ev-drive-to-github/SKILL.md` to match:
- Your Drive report naming pattern (e.g., `"Daily AI Brief -"` instead of `"EV Content report -"`)
- Your GitHub username and target archive repository
- Which section of your profile `README.md` to refresh

You can also pair this skill with `/schedule` in Antigravity to run automatically every day.

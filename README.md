# Developer Ecosystem Portfolio

Capstone project by **Ashwin Baghel** (Roll No. 2601010049), B.Tech Computer Science, K.R. Mangalam University, Batch 2026-2030.

- **Live site:** https://ashwinb2248-rgb.github.io/DeveloperPortfolio/
- **GitHub:** https://github.com/ashwinb2248-rgb
- **LinkedIn:** https://www.linkedin.com/in/ashwin-baghel-5a6a00430/

## Structure
| Folder / file | Contents |
|---------------|----------|
| `Linux/` | `system_profile.md`, `commands_output.txt` |
| `ShellScripts/` | `sysinfo.sh` (system report), `backup.sh` (compressed folder backup), `run_all.sh` (helper) |
| `API/` | `fetch_github.py`, `github_profile.json`, `sample_posts.json`, `api_summary.md` |
| `Portfolio/` | `resume.pdf`, `LEARNING_ROADMAP.md`, LinkedIn screenshot |
| `Screenshots/` | Supporting screenshots for all sections |
| `index.html` | Portfolio website (GitHub Pages) |

## How to run
```bash
chmod +x ShellScripts/*.sh
./ShellScripts/sysinfo.sh
./ShellScripts/backup.sh          # backs up this repo to ~/backups
```
Requires Linux or WSL with `curl` and `jq` installed.

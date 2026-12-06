# Q2 — CO2 | Bash Automation Scripts

This directory contains working Bash automation scripts demonstrating shell scripting, argument validation, error handling (`set -euo pipefail`), and file/system automation.

## Scripts Included
1. [`system_info.sh`](./system_info.sh) — Prints (or saves) a system diagnostic report including OS, kernel, uptime, disk usage, and available developer tools.
2. [`backup_directory.sh`](./backup_directory.sh) — Creates a timestamped `.tar.gz` archive of any target directory.
3. [`repo_health_check.sh`](./repo_health_check.sh) — Audits the `DeveloperPortfolio` folder structure, counts files per section, and reports Git status.

## Usage
Make scripts executable (already set in Git) and run them from the repository root:

```bash
chmod +x ShellScripts/*.sh

# 1. Print system diagnostic report
./ShellScripts/system_info.sh

# 2. Check repository structure & git status
./ShellScripts/repo_health_check.sh

# 3. Create a backup of the Linux/ folder into /tmp/backups
./ShellScripts/backup_directory.sh ./Linux /tmp/backups
```

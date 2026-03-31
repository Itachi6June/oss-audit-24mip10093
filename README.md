# oss-audit-24MIP10093
## Open Source Audit — VLC Media Player
### Capstone Project | Open Source Software (OSS NGMC Course)

---

**Student Name:** Aaditya Bisht
**Registration Number:** 24MIP10093
**Chosen Software:** VLC Media Player
**License Audited:** LGPL v2.1 / GPL v2
**Linux Environment:** Ubuntu 22.04 LTS

---

## About This Project

This repository contains the shell scripts for the Open Source Audit capstone project. The project involves a structured audit of **VLC Media Player** — one of the most widely used open-source multimedia players in the world, originally created by students at École Centrale Paris in 2001.

The audit covers VLC's origin story, its LGPL/GPL licensing model, its Linux footprint, its place in the FOSS ecosystem, and a critical comparison with proprietary alternatives.

---

## Repository Structure

```
oss-audit-[rollnumber]/
├── script1_system_identity.sh          # System Identity Report
├── script2_package_inspector.sh        # FOSS Package Inspector
├── script3_disk_permission_auditor.sh  # Disk and Permission Auditor
├── script4_log_analyzer.sh             # Log File Analyzer
├── script5_manifesto_generator.sh      # Open Source Manifesto Generator
└── README.md                           # This file
```

---

## Scripts Overview

### Script 1 — System Identity Report
**File:** `script1_system_identity.sh`

Displays a formatted welcome screen showing the Linux distribution name, kernel version, current user, home directory, system uptime, date/time, and the open-source license covering the operating system.

**Concepts used:** Variables, `echo`, command substitution `$()`, `uname`, `whoami`, `uptime`, `date`, `lsb_release`

---

### Script 2 — FOSS Package Inspector
**File:** `script2_package_inspector.sh`

Checks whether VLC (or any named package) is installed using `dpkg`. Displays version and package metadata. Uses a `case` statement to print a philosophy note based on the package name.

**Concepts used:** `if-then-else`, `case` statement, `dpkg -l`, `apt-cache show`, pipe with `grep`, `awk`

---

### Script 3 — Disk and Permission Auditor
**File:** `script3_disk_permission_auditor.sh`

Loops through key system directories and reports permissions, owner, group, and disk usage. Also specifically checks VLC's config directory and binary location.

**Concepts used:** Arrays, `for` loop, `ls -ld`, `du -sh`, `awk`, `cut`, `which`, conditional directory checks

---

### Script 4 — Log File Analyzer
**File:** `script4_log_analyzer.sh`

Reads a log file line by line, counts keyword occurrences (default: `error`), and prints the last 5 matching lines. Includes retry logic with fallback if the file is empty.

**Concepts used:** Command-line arguments (`$1`, `$2`), `while read` loop, `if-then`, counter variables, `grep`, `tail`, retry/fallback logic

---

### Script 5 — Open Source Manifesto Generator
**File:** `script5_manifesto_generator.sh`

Interactively asks the user three questions, composes a personalised open source philosophy statement via string concatenation, and saves it to a `.txt` file.

**Concepts used:** `read` for user input, string concatenation, writing to file with `>` and `>>`, `date`, alias concept (demonstrated in comments), `cat`

---

## How to Run the Scripts

### Prerequisites

- Ubuntu 22.04 LTS (or any Debian-based Linux)
- Bash shell (pre-installed)
- VLC installed: `sudo apt install vlc`

### Step 1 — Clone the Repository

```bash
git clone https://github.com/[your-username]/oss-audit-[rollnumber].git
cd oss-audit-[rollnumber]
```

### Step 2 — Make All Scripts Executable

```bash
chmod +x *.sh
```

### Step 3 — Run Each Script

#### Script 1 — System Identity Report
```bash
./script1_system_identity.sh
```

#### Script 2 — FOSS Package Inspector
```bash
./script2_package_inspector.sh
```

#### Script 3 — Disk and Permission Auditor
```bash
./script3_disk_permission_auditor.sh
```

#### Script 4 — Log File Analyzer
```bash
# Default keyword 'error':
./script4_log_analyzer.sh /var/log/syslog

# Custom keyword:
./script4_log_analyzer.sh /var/log/syslog warning
```

#### Script 5 — Manifesto Generator
```bash
./script5_manifesto_generator.sh
```
Interactive — prompts three questions. Saves manifesto to `manifesto_[username].txt`.

---

## Dependencies

| Dependency | Purpose | Install |
|-----------|---------|---------|
| `bash` | Shell interpreter | Pre-installed |
| `vlc` | Package inspected in Scripts 2 & 3 | `sudo apt install vlc` |
| `lsb-release` | Distro detection in Script 1 | `sudo apt install lsb-release` |
| `coreutils` | `date`, `whoami`, `uptime` etc. | Pre-installed |
| `dpkg` / `apt` | Package management in Script 2 | Pre-installed on Ubuntu |

---

## Notes

- All scripts target **Ubuntu/Debian** and use `apt`/`dpkg`.
- Replace `[Your Name]` and `[Your Roll Number]` inside Script 1 before submission.
- The manifesto `.txt` output file is generated at runtime and is not tracked in this repository.

---

## License

These scripts are shared under the **MIT License** — in the spirit of open source.
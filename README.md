# Open Source Software Scripts

This folder contains five Bash shell scripts created for an Open Source Software course project by Hardik Pichholiya. Each script demonstrates a different Linux-related audit or utility task, including system reporting, package inspection, permission auditing, log analysis, and interactive manifesto generation.

## Contents

- `Script1.sh` - System Identity Report
- `Script2.sh` - FOSS Package Inspector
- `Script3.sh` - Disk and Permission Auditor
- `Script4.sh` - Log File Analyzer
- `Script5.sh` - Open Source Manifesto Generator

## Prerequisites

- Linux-based environment (or WSL on Windows)
- Bash shell
- Standard utilities: `uname`, `whoami`, `uptime`, `date`, `dpkg`, `ls`, `du`, `grep`, `awk`, `sed`

> Note: `Script2.sh` currently uses `dpkg` and is designed for Debian/Ubuntu-based systems.

## How to use

Make the scripts executable before running them:

```bash
chmod +x Script1.sh Script2.sh Script3.sh Script4.sh Script5.sh
```

Run each script with the appropriate command:

```bash
./Script1.sh
./Script2.sh
./Script3.sh
./Script4.sh /path/to/logfile [keyword]
./Script5.sh
```

## Script details

### `Script1.sh` — System Identity Report

Generates a system identity summary for a Linux host.

- Displays student name and software choice
- Shows Linux distribution, kernel version, username, home directory, uptime, and current date/time
- Includes a short license note referencing GPL

### `Script2.sh` — FOSS Package Inspector

Checks whether a specified package is installed and prints package metadata.

- Default package is set to `git`
- Prints installation status and package details
- Includes package-specific commentary for selected software names
- For non-listed packages, prints a generic open-source ecosystem message

> Optional improvement: Accept a real command line argument instead of using the hard-coded `PACKAGE` variable.

### `Script3.sh` — Disk and Permission Auditor

Audits a list of common system directories and reports permissions and size.

- Checks directories: `/etc`, `/var/log`, `/home`, `/usr/bin`, `/tmp`
- Prints each directory's permissions, owner, group, and size
- Checks whether `/etc/apache2` exists and reports its permissions

### `Script4.sh` — Log File Analyzer

Analyzes a log file for a keyword and summarizes the results.

- Accepts a log file path as the first argument
- Uses `error` as the default keyword when none is provided
- Handles empty files with retry logic
- Counts matching lines and displays the last 5 matches

Usage example:

```bash
./Script4.sh /var/log/syslog
./Script4.sh /var/log/syslog warning
```

### `Script5.sh` — Open Source Manifesto Generator

Interactive script that prompts the user for input and generates a manifesto text file.

- Asks for an open source tool, a one-word definition of freedom, and a project idea
- Writes a manifesto to `manifesto_<username>.txt`
- Prints the generated manifesto to the terminal

## Notes

- These scripts are educational examples and assume they run on a standard Linux system.
- Some scripts depend on system directories and packages that may not exist on every machine.
- `Script2.sh` is tuned for Debian-style package management (`dpkg`).

## License

This repository does not include a formal license file. Treat the contents as sample scripts for learning and demonstration purposes.

<div align="center">

# 🔌 CommandBridge

**Remote Script Executor GUI**

Run PowerShell commands on several remote Windows devices at once, with connection checks, live status, and a log of each run.

[![Mode](https://img.shields.io/badge/Mode-CLI-334155?style=for-the-badge)](#-usage)
[![PowerShell](https://img.shields.io/badge/PowerShell-5.1%2B-5391FE?style=for-the-badge&logo=powershell&logoColor=white)](https://learn.microsoft.com/en-us/powershell/)
[![Platform](https://img.shields.io/badge/Platform-Windows%2010%2F11-0F172A?style=for-the-badge)](#%EF%B8%8F-requirements)
[![UI](https://img.shields.io/badge/UI-WPF%20Tailwind%20Slate-3B82F6?style=for-the-badge&logo=windows&logoColor=white)](#%EF%B8%8F-usage)
[![License](https://img.shields.io/badge/License-MIT-F59E0B?style=for-the-badge)](#-license)
[![Version](https://img.shields.io/badge/Version-2.0-334155?style=for-the-badge)](#-overview)

[Overview](#-overview) • [Features](#-core-features) • [Usage](#-usage) • [Requirements](#%EF%B8%8F-requirements) • [Troubleshooting](#-troubleshooting) • [License](#-license)

</div>

---

# 📖 Overview

CommandBridge is a WPF window for running PowerShell commands on remote Windows machines. You can check whether targets are reachable before a run, supply alternate credentials, watch each device change state, and keep the command output.

---

## 🖼️ Screenshots

![CommandBridge main window with the device list, command box, and Message Center](Screenshot.png)

*Main window with the target grid, the command box, and the color-coded Message Center.*

---

# ✨ Core Features

### 🔹 Core Execution
* Run a PowerShell command on several targets at the same time
* Set the number of concurrent jobs, from 1 to 32
* Optional Ping and WinRM checks before each run
* Use domain or local credentials other than the signed-in user
* Stop a run partway through; pending jobs are dropped and running pipelines are interrupted

### 🔹 Smart UI / UX
* A WPF window with a live, color-coded Message Center
* A device grid showing Queued, Running, Success, Failed, or Cancelled for each target
* A progress bar with the completed task count
* Add targets one at a time, paste a separated list, or import a CSV. The CSV reader looks for Computer, Device, Name, Hostname, or Target columns
* Export results to CSV, or save each device's command output to a text file

### 🔹 Safety & Reliability
* Each remote command has a 2-minute timeout, so a hung job cannot block the run
* The script restarts itself in STA mode, which WPF needs
* Only one run can be active at a time
* Targets that fail the Ping or WSMan check are marked Failed without a command being sent

### 🔹 Logging
* Each step goes to a timestamped file at `C:\ProgramData\CommandBridge\Logs\CommandBridge_YYYYMMDD_HHmmss.log`
* Per-device output can be saved to text files
* You can copy the full console output to the clipboard or clear the Message Center

---

# 📂 Project Structure

```text
CommandBridge/
│
├── CommandBridge.ps1      # WPF application source
├── CommandBridge.exe      # Packaged executable
├── Screenshot.png         # Documentation screenshot
└── README.md
```

---

# 🚀 Usage

### Launch

**Option 1 — PowerShell script:**

```powershell
Set-ExecutionPolicy Bypass -Scope Process -Force
.\CommandBridge.ps1
```

The script restarts in STA mode if it needs to.

**Option 2 — Packaged EXE (self-signed with PSWrap):**

```text
CommandBridge.exe
```

The EXE was compiled and self-signed with [PSWrap](https://github.com/mabdulkadr/PSWrap), so it runs without a PowerShell console.

### Typical Workflow

1. Add target computers by typing them, pasting a list, or importing a CSV
2. Check or uncheck the devices you want to target. All are checked by default
3. Type the command into the Execution Command box
4. Set the options: Ping check, WSMan check, alternate credentials, per-device output, and thread count (8 by default)
5. Click **Run Execution** and watch the log and status grid
6. When the run finishes, use **Export CSV** or **Copy Output**

### Example Command

```powershell
Get-Process | Sort-Object -Property CPU -Descending | Select-Object -First 5
```

This returns the five processes using the most CPU on each remote machine.

---

# ⚙️ Requirements

| Requirement | Details |
|-------------|---------|
| **Operating System** | Windows 10 / 11 |
| **PowerShell** | Windows PowerShell 5.1 |
| **Network** | Access to the WinRM ports on the target devices |
| **Permissions** | The signed-in user or alternate credentials need WinRM rights on the targets. Run `Enable-PSRemoting -Force` on a target if needed |

### Data & Logs

Created on the first run:

```text
C:\ProgramData\CommandBridge\
├── Logs\
│   ├── CommandBridge_YYYYMMDD_HHmmss.log
│   └── Outputs\          # saved command outputs (if enabled)
└── Temp\                 # internal temporary files
```

---

# 🔍 Troubleshooting

| Symptom | Likely Cause | Fix |
|---------|--------------|-----|
| Script doesn't launch | PowerShell not in STA mode | The script restarts in STA itself; if that fails, run `powershell -STA` manually |
| Cannot connect to target | WinRM not enabled on the target | Run `Enable-PSRemoting -Force` on the target |
| "Access denied" on remote | Insufficient WinRM or admin permissions | Use alternate credentials or check domain rights |
| Ping check fails | Target unreachable or ICMP blocked | Check connectivity, or turn off the Ping check |
| Jobs timeout | Target too slow or hung | Check the target. The 2-minute limit is deliberate |

---

# 🛡 Operational Notes

* Only run commands on machines you are allowed to administer. Remote execution without consent can break policy or law
* Use alternate credentials with the least access the task needs. Domain admin should not be the default
* Leave WinRM enabled only where you need it, and restrict it with firewall rules
* Try a command on one pilot device first. A bad command reaches every target at once
* Logs and per-device output under `C:\ProgramData\CommandBridge\` are your record of what ran. Keep them according to your organization's policy

---

## 👤 Author

**Mohammad Abdelkader Omar**  
GitHub: [@mabdulkadr](https://github.com/mabdulkadr)  
Website: [momar.tech](https://momar.tech)  

---

## 📜 License

This project is licensed under the [MIT License](LICENSE).

---

## ⚠ Disclaimer

This skill and every script it generates are provided as-is with no warranty
of any kind. Test generated tools in a staging environment before deploying to
production. The authors assume no liability for any damage or data loss
resulting from their use.

## Running the GUI and building an EXE

This repository ships source scripts only. Run `Run-GUI.bat` from File Explorer, or start the `.ps1` file from an elevated PowerShell session. If you need a standalone executable, convert the script with [PSWrap](https://github.com/mabdulkadr/PSWrap) and re-sign the result on your own machine. Prebuilt EXEs are no longer committed.

---
---
<div align="center">

⭐ **If this tool saves you time, star the repo — it helps others find it.**

[Report an Issue](../../issues) · [momar.tech](https://momar.tech)

[![Buy Me A Coffee](https://img.shields.io/badge/Buy%20Me%20A%20Coffee-FFDD00?style=for-the-badge&logo=buy-me-a-coffee&logoColor=black)](https://www.buymeacoffee.com/mabdulkadrx)

Built with [**PowerShell Enterprise Admin**](https://github.com/mabdulkadr/powershell-enterprise-admin)

</div>

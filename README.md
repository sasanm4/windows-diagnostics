# Windows Diagnostics

Read-only PowerShell diagnostics for Windows support: gather facts first, change nothing, and produce a report you can share in writing.

## Scripts

| File | Purpose |
|---|---|
| `Get-SystemSnapshot.ps1` | OS/build, CPU/RAM, disks and free space, uptime, recent critical events |
| `Test-NetworkBasics.ps1` | Adapters, IP/DNS, gateway and DNS reachability checks |
| `checklist.md` | Structured troubleshooting checklist (slow PC, updates, Wi-Fi, boot) |

## Usage

```powershell
powershell -ExecutionPolicy Bypass -File .\Get-SystemSnapshot.ps1
powershell -ExecutionPolicy Bypass -File .\Test-NetworkBasics.ps1
```

Both scripts are read-only: they query and print, they do not modify settings, delete files, or install anything. Review output before sharing — it may contain your computer name and IP addresses.

Part of the portfolio of [Sasan M](https://github.com/sasanm4) — Written Geek Help Delivered.

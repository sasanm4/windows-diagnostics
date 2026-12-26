<#
.SYNOPSIS
  Read-only Windows system snapshot for support reports.
.DESCRIPTION
  Prints OS/build, CPU, RAM, disks, uptime and recent critical events.
  Changes nothing. Review output before sharing.
#>
[CmdletBinding()]
param()

$os = Get-CimInstance Win32_OperatingSystem
$cs = Get-CimInstance Win32_ComputerSystem
$cpu = Get-CimInstance Win32_Processor | Select-Object -First 1

"=== System snapshot $(Get-Date -Format 'yyyy-MM-dd HH:mm') ==="
"Computer : $env:COMPUTERNAME"
"OS       : $($os.Caption) $($os.Version) (build $($os.BuildNumber))"
"CPU      : $($cpu.Name)"
"RAM (GB) : $([math]::Round($cs.TotalPhysicalMemory / 1GB, 1))"
"Uptime   : $([math]::Round(((Get-Date) - $os.LastBootUpTime).TotalHours, 1)) hours"
""
"=== Disks ==="
Get-CimInstance Win32_LogicalDisk -Filter 'DriveType=3' | ForEach-Object {
  "{0} {1:N1} GB free of {2:N1} GB" -f $_.DeviceID, ($_.FreeSpace/1GB), ($_.Size/1GB)
}
""
"=== Top processes by memory ==="
Get-Process | Sort-Object WorkingSet64 -Descending | Select-Object -First 10 |
  ForEach-Object { "{0,-25} {1,8:N0} MB" -f $_.ProcessName, ($_.WorkingSet64/1MB) }
""
"=== Recent critical/error events (System, last 7 days, max 10) ==="
try {
  Get-WinEvent -FilterHashtable @{LogName='System'; Level=1,2; StartTime=(Get-Date).AddDays(-7)} -MaxEvents 10 -ErrorAction Stop |
    ForEach-Object { "$($_.TimeCreated) [$($_.ProviderName)] $($_.Id)" }
} catch { "Could not read event log: $($_.Exception.Message)" }

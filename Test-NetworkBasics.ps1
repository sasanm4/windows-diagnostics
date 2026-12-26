<#
.SYNOPSIS
  Read-only network basics check for Windows support.
.DESCRIPTION
  Lists adapters/IP/DNS and tests gateway, DNS server, and name
  resolution. Changes nothing.
#>
[CmdletBinding()]
param([string]$TestHost = 'www.microsoft.com')

"=== Adapters (up) ==="
Get-NetAdapter | Where-Object Status -eq 'Up' |
  ForEach-Object { "$($_.Name)  $($_.LinkSpeed)  $($_.MacAddress)" }
""
"=== IP configuration ==="
Get-NetIPConfiguration | ForEach-Object {
  "$($_.InterfaceAlias): IPv4=$($_.IPv4Address.IPAddress) Gateway=$($_.IPv4DefaultGateway.NextHop) DNS=$($_.DNSServer.ServerAddresses -join ',')"
}
""
"=== Reachability ==="
$gateway = (Get-NetIPConfiguration | Where-Object IPv4DefaultGateway | Select-Object -First 1).IPv4DefaultGateway.NextHop
foreach ($target in @($gateway, '1.1.1.1') | Where-Object { $_ }) {
  $ok = Test-Connection -ComputerName $target -Count 2 -Quiet -ErrorAction SilentlyContinue
  "$target reachable: $ok"
}
try {
  $dns = Resolve-DnsName $TestHost -ErrorAction Stop | Select-Object -First 1
  "DNS $TestHost -> $($dns.IPAddress)"
} catch { "DNS resolution failed for ${TestHost}: $($_.Exception.Message)" }

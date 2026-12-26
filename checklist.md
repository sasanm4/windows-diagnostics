# Windows Troubleshooting Checklist

Use with `Get-SystemSnapshot.ps1` and `Test-NetworkBasics.ps1`. Change one thing at a time and note the result.

## Intake
- [ ] Exact symptom and error text/screenshot
- [ ] When it started; what changed before that (update, install, hardware)
- [ ] Windows edition/build, device model
- [ ] Backup status verified before destructive steps

## Slow PC
- [ ] Free disk space (snapshot) — investigate under 15% free
- [ ] Top CPU/RAM processes; startup apps review
- [ ] Pending Windows/driver updates; restart fully (not sleep)
- [ ] Malware scan with built-in security

## Update failures
- [ ] Error code recorded; free space; date/time correct
- [ ] Retry after restart; check update history
- [ ] Official Microsoft guidance for that error code only

## Wi-Fi / network
- [ ] Other devices on same network affected?
- [ ] Run `Test-NetworkBasics.ps1`; note gateway/DNS results
- [ ] Forget/rejoin network; driver from device maker

## Boot / blue screen
- [ ] Stop code recorded; recent hardware/driver changes
- [ ] Safe mode test; restore point availability
- [ ] Disk health check before reinstall decisions

## Close-out
- [ ] Fix verified with the user
- [ ] Written summary: cause, steps, what to watch for

# PowerShell Host Monitor

A simple PowerShell script that monitors a computer and plays an audible alert when it becomes reachable.

Useful for system administrators, desktop support technicians, incident responders, digital forensics analysts, and authorized penetration testers who need to know when a system comes back online.

## Requirements

- Windows with PowerShell and an interactive console.
- Network access to the target computer and a target that responds to ping (ICMP).
- Audio enabled for the alert.

## Usage

Run the script from a PowerShell console:

```powershell
.\Watch-Computer.ps1 -Computer "COMPUTERNAME"
```

You can use a hostname or IP address:

```powershell
.\Watch-Computer.ps1 -Computer "192.168.1.100"
```

## How it works

- Checks the target using `Test-Connection`.
- Waits five seconds between unsuccessful checks.
- Plays a repeating beep when the target responds.
- Press any key during the alert to acknowledge it. The alert will not repeat until the target goes offline and comes back online.
- Press Ctrl+C to stop the script.

## Notes

- If the target is already reachable when the script starts, the alert begins immediately.
- An unsuccessful ping does not necessarily mean the computer is powered off. ICMP may be blocked by a firewall or network policy.
- A successful ping confirms network reachability, not that services or remote administration are available.
- Monitor only systems you are authorized to access.

## License

Licensed under the [MIT License](LICENSE).

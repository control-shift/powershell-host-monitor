param (
    [Parameter(Mandatory = $true)]
    [string]$Computer
)

Write-Host "Monitoring $Computer..."

while ($true) {

    # Wait until the computer is online
    do {
        $pingResult = Test-Connection $Computer -Quiet -Count 1 -ErrorAction SilentlyContinue
        if (-not $pingResult) {
            Start-Sleep -Seconds 5
        }
    } until ($pingResult)

    Write-Host "$Computer is online!"
    Write-Host "Beeping... (press any key or wait for it to go offline)"

    # Beep loop while online
    while ($true) {

        # If it goes offline, stop beeping and resume monitoring
        if (-not (Test-Connection $Computer -Quiet -Count 1 -ErrorAction SilentlyContinue)) {
            Write-Host "$Computer went offline again. Stopping alert."
            break
        }

        # If a key is pressed, stop beeping until the computer goes offline
        if ([Console]::KeyAvailable) {
            [Console]::ReadKey($true) | Out-Null
            Write-Host "Alert acknowledged. Waiting for $Computer to go offline..."

            while (Test-Connection $Computer -Quiet -Count 1 -ErrorAction SilentlyContinue) {
                Start-Sleep -Seconds 5
            }

            Write-Host "$Computer went offline again. Resuming monitoring."
            break
        }

        [System.Media.SystemSounds]::Beep.Play()
        Start-Sleep -Milliseconds 800
    }

    # Small delay before restarting monitoring loop
    Start-Sleep -Seconds 2
}

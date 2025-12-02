## Utility to remind user to take study breaks on a set interval

function playAlarm{
    [console]::beep(1500, 750)
    Start-Sleep -Seconds 1
    [console]::beep(1500, 750)
    Start-Sleep -Seconds 1
    [console]::beep(1500, 750)
}

Write-Output "How long would you like your study sessions to be?"
$studyTime = Read-Host -prompt "Enter study time in minutes"

$studyTime = [int]$studyTime * 60

Write-Output "How long would you like your study breaks to be?"
$breakTime = Read-Host -prompt "Enter break time in minutes"
$breakTime = [int]$breakTime * 60

while ($true){
    Clear-Host

    Write-Host "Use CTRL+C to exit at any time"
    $startTime = Get-Date
    for ($i = $studyTime; $i -ge 0; $i--){
        $elapsed = (Get-Date) - $startTime
        $elapsedSeconds = [int]$elapsed.TotalSeconds
    
        $percent = (($elapsedSeconds) / $studyTime) * 100
        if ($percent -gt 100){ $percent = 100}

        Write-Progress -Activity "Study Timer Countdown" -Status "Time left: $([math]::Round($i/60, 2)) minutes" -PercentComplete $percent

        Start-Sleep -Seconds 1
    }

    playAlarm
    Clear-Host
    Write-Host "Study timer complete! Time to take a break"
    Read-Host "Press Enter to start break"
    Clear-Host

    Write-Host "Use CTRL+C to exit at any time"
    $startTime = Get-Date
    for ($i = $breakTime; $i -ge 0; $i--){
        $elapsed = (Get-Date) - $startTime
        $elapsedSeconds = [int]$elapsed.TotalSeconds
    
        $percent = (($elapsedSeconds) / $breakTime) * 100
        if ($percent -gt 100){ $percent = 100}

        Write-Progress -Activity "Break Timer Countdown" -Status "Time left: $([math]::Round($i/60, 2)) minutes" -PercentComplete $percent

        Start-Sleep -Seconds 1
    }

playAlarm
Clear-Host
Write-Host "Break timer complete! Time to get back to studying!"
Read-Host "Press Enter to start studying"
Clear-Host
}
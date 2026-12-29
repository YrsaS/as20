# Retrieve the four most recent matching events from the Windows Defender log
$events = Get-WinEvent -FilterHashtable @{
    LogName = 'Microsoft-Windows-Windows Defender/Operational'
    Id      = 1116, 1117
} -MaxEvents 4 -ErrorAction SilentlyContinue

Write-Host "=== Windows Defender Telemetry: Event IDs 1116 and 1117 ===" -ForegroundColor Cyan

if ($events) {
    $events |
        Select-Object TimeCreated, Id, Message |
        Format-List
}
else {
    Write-Host "No matching events were found in the Windows Defender log." -ForegroundColor Yellow
    Write-Host "Check that the log is available and that a test event was actually recorded."
}


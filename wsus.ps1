Get-WinEvent -FilterHashtable @{
    LogName = 'Application'
    StartTime = (Get-Date).AddHours(-6)
    Level = 2,3
} | Where-Object {
    $_.ProviderName -match 'ASP.NET|\.NET Runtime|IIS|Windows Server Update'
} | Select-Object TimeCreated,ProviderName,Id,Message |
Format-List

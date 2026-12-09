Get-ChildItem "C:\inetpub\logs\LogFiles" -Recurse -Filter "*.log" |
Select-String "ReportingWebService.asmx" |
Select-Object -Last 30

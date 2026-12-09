Import-Module WebAdministration

Get-Website |
Select-Object Name,ID,State,PhysicalPath,
@{Name="LogDirectory";Expression={$_.logFile.directory}}



$yMd_Hms_str_for_outputFilename = (Get-Date).ToString("yyyyMMdd_HHmmss")
Get-WinEvent -FilterHashtable @{
  LogName = 'System'
  ID = @(12, 13, 1, 42)
  ProviderName = @(
      'Microsoft-Windows-Kernel-Power'
    , 'Microsoft-Windows-Kernel-General'
    , 'Microsoft-Windows-Power-Troubleshooter' 
    )
  StartTime = (Get-Date).AddDays(-180)
} |   ForEach-Object {   
  $_.Message= ($_.Message -replace "[\r\n]", "<br>") 
  $_ } | `
Where-Object { $_.Message -match '^(?!.*(?:システム時刻が|変更されました))' } | Export-Csv -Path (Join-Path -Path "$env:userprofile" -ChildPath ( "Documents\eventlogexport_5211_WindowsShutdownStart" + $yMd_Hms_str_for_outputFilename + ".tsv.txt" )) -Delimiter "`t" -Encoding UTF8 -NoTypeInformation
$documentFolder = [Environment]::GetFolderPath('MyDocuments')
& explorer $documentFolder
Read-Host


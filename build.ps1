$ErrorActionPreference = 'Stop'
$Version = '1.0.4'
$root = $PSScriptRoot

# Пути к исходникам в папке src
$mainPath = Join-Path $root 'src\main.ps1'
$downloadPath = Join-Path $root 'src\download.ps1'
$outPath = Join-Path $root 's.ps1'

if (-not (Test-Path $mainPath)) { throw "main.ps1 не найден в папке src" }
if (-not (Test-Path $downloadPath)) { throw "download.ps1 не найден в папке src" }

$main = [IO.File]::ReadAllText($mainPath, [Text.Encoding]::UTF8)
$download = [IO.File]::ReadAllText($downloadPath, [Text.Encoding]::UTF8)

if ($download -match "(?m)^'@") {
    throw "download.ps1 cannot be embedded"
}

$bundle = @(
    "# Root-Flow Downloader v$Version | built $(Get-Date -Format 'yyyy-MM-dd HH:mm')"
    "`$EmbeddedScript = @'"
    $download.TrimEnd()
    "'@"
    ""
    $main.TrimStart()
) -join "`r`n"

[IO.File]::WriteAllText($outPath, $bundle, [System.Text.UTF8Encoding]::new($true))
Write-Host "Успешно собран s.ps1" -ForegroundColor Green
$RootPath = $PSScriptRoot
$SrcPath = Join-Path -Path $RootPath -ChildPath "src"
$OutputFile = Join-Path -Path $RootPath -ChildPath "s.ps1"

$DownloadContent = Get-Content -Path (Join-Path -Path $SrcPath -ChildPath "download.ps1") -Raw -Encoding UTF8
$MainContent = Get-Content -Path (Join-Path -Path $SrcPath -ChildPath "main.ps1") -Raw -Encoding UTF8

$CompiledScript = $DownloadContent + "`r`n`r`n" + $MainContent

$Utf8NoBom = New-Object System.Text.UTF8Encoding $false
[System.IO.File]::WriteAllText($OutputFile, $CompiledScript, $Utf8NoBom)
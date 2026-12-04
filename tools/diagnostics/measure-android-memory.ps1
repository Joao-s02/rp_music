param(
    [ValidateRange(1,3600)][int]$Samples = 30,
    [ValidateRange(1,600)][int]$Seconds = 5,
    [string]$Package = 'com.example.rp_music',
    [string]$Adb = 'adb'
)
$ErrorActionPreference = 'Stop'
if ($Adb -eq 'adb' -and !(Get-Command adb -ErrorAction SilentlyContinue)) {
    $Adb = Join-Path $env:LOCALAPPDATA 'Android\Sdk\platform-tools\adb.exe'
}
$folder = Join-Path (Split-Path -Parent (Split-Path -Parent $PSScriptRoot)) 'dist\memory'
New-Item -ItemType Directory -Force -Path $folder | Out-Null
$file = Join-Path $folder ("android-{0}.csv" -f (Get-Date -Format 'yyyyMMdd-HHmmss-fff'))
for ($i = 1; $i -le $Samples; $i++) {
    $report = (& $Adb shell dumpsys meminfo $Package) -join "`n"
    if ($LASTEXITCODE -ne 0 -or $report -notmatch 'TOTAL PSS:\s*([0-9,]+)') {
        throw 'No se pudo medir PSS. Comprueba adb devices y abre RP Music.'
    }
    $pss = [long]($Matches[1] -replace ',', '')
    $row = [pscustomobject]@{
        UTC = [datetime]::UtcNow.ToString('o')
        Sample = $i
        PSS_KiB = $pss
    }
    $row | Export-Csv -LiteralPath $file -NoTypeInformation -Append -Encoding UTF8
    Write-Host ("{0}/{1}   {2:N1} MiB PSS" -f $i,$Samples,($pss/1024))
    if ($i -lt $Samples) { Start-Sleep -Seconds $Seconds }
}
Write-Host $file

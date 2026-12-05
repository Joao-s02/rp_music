# Run while RP Music is playing. A fixed PID avoids merging separate sessions.
param(
  [ValidateRange(1,86400)][int]$Samples = 721,
  [ValidateRange(1,3600)][int]$Seconds = 5,
  [int]$ProcessId = 0,
  [string]$OutputDirectory = (Join-Path $PSScriptRoot '../../dist/memory')
)
$ErrorActionPreference = 'Stop'
if (!$ProcessId) {
  $apps = @(Get-Process -Name rp_music -ErrorAction SilentlyContinue)
  if ($apps.Count -ne 1) { throw 'Open RP Music or specify -ProcessId.' }
  $ProcessId = $apps[0].Id
}
$process = Get-Process -Id $ProcessId
$null = New-Item -ItemType Directory -Path $OutputDirectory -Force
$file = Join-Path $OutputDirectory ("windows-{0}-{1}.csv" -f $ProcessId,(Get-Date -Format yyyyMMdd-HHmmss-fff))
$clock = [Diagnostics.Stopwatch]::StartNew()
for ($i=0; $i -lt $Samples; $i++) {
  $process.Refresh()
  if ($process.HasExited) { break }
  [pscustomobject]@{
    UTC = [DateTime]::UtcNow.ToString('o')
    ElapsedSeconds = [math]::Round($clock.Elapsed.TotalSeconds,2)
    WorkingSetMiB = [math]::Round($process.WorkingSet64 / 1MB,2)
    PrivateCommittedMiB = [math]::Round($process.PrivateMemorySize64 / 1MB,2)
    CpuSeconds = [math]::Round($process.TotalProcessorTime.TotalSeconds,2)
    Handles = $process.HandleCount
  } | Export-Csv -Path $file -Append -NoTypeInformation -Encoding UTF8
  if ($i+1 -lt $Samples) { Start-Sleep -Seconds $Seconds }
}
Write-Output $file

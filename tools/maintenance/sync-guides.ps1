$ErrorActionPreference = 'Stop'
Set-Location (Split-Path -Parent (Split-Path -Parent $PSScriptRoot))
$root = (Get-Location).Path
$backup = Join-Path $root ('dist\archivo\skills-' + [guid]::NewGuid())
$guides = @(Get-ChildItem docs\skills\rp-music-*\SKILL.md -File)
if ($guides.Count -ne 11) { throw 'Revisar inventario de guias' }
foreach ($name in (@($guides.Directory.Name) + @('rp-music-extensions','rp-music-sources'))) {
    $dir = Join-Path $root ".agents\skills\$name"
    $file = Join-Path $dir 'SKILL.md'
    if (Test-Path -LiteralPath $file) {
        if ((Get-Item $dir).LinkType -or (Get-Item $file).LinkType) { throw $file }
        New-Item -ItemType Directory -Force -Path "$backup\$name" | Out-Null
        Move-Item -LiteralPath $file -Destination "$backup\$name\SKILL.md"
    }
    $src = "docs\skills\$name\SKILL.md"
    if (Test-Path $src) {
        New-Item -ItemType Directory -Force -Path $dir | Out-Null
        Copy-Item -LiteralPath $src -Destination $file
        if ((Get-FileHash $src).Hash -ne (Get-FileHash $file).Hash) { throw $file }
    }
}
if (Test-Path .atl\.skill-registry.cache.json) {
    Move-Item -LiteralPath .atl\.skill-registry.cache.json -Destination "$backup\registry.json"
}
Write-Host "Guias sincronizadas. Respaldo en $backup. Actualiza el indice con /skill-registry:refresh si usas Gentle Pi."

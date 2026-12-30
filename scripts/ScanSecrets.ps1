<#
.SYNOPSIS
  Looks for secret-like strings in the files git tracks. Prints file:line only,
  never the value. Exit 1 on a hit.
#>
param([string]$Path = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path)
[Console]::OutputEncoding = [Text.Encoding]::UTF8
$pattern = '(?<![A-Za-z0-9])sk-[A-Za-z0-9_-]{20,}|AKIA[0-9A-Z]{16}|ghp_[A-Za-z0-9]{36}|github_pat_[A-Za-z0-9_]{40,}|-----BEGIN [A-Z ]*PRIVATE KEY-----|xox[baprs]-[A-Za-z0-9-]{10,}|AIza[0-9A-Za-z_-]{35}'
$hits = @()
foreach ($f in (git -C $Path ls-files)) {
    $full = Join-Path $Path $f
    if (-not (Test-Path $full -PathType Leaf)) { continue }
    $found = Select-String -Path $full -Pattern $pattern -CaseSensitive -ErrorAction SilentlyContinue
    foreach ($m in $found) { $hits += "${f}:$($m.LineNumber)" }
}
if ($hits) {
    Write-Host '✗ Possíveis segredos encontrados (valores ocultos):'
    $hits | Sort-Object -Unique | ForEach-Object { Write-Host "  $_" }
    exit 1
}
Write-Host '✓ Nenhum segredo encontrado nos arquivos rastreados.'
exit 0

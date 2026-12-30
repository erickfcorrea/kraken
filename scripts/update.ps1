<#
.SYNOPSIS
  Updates Kraken itself, the projects in vendor/ and the Claude Code plugins.
#>
param([switch]$DryRun)
[Console]::OutputEncoding = [Text.Encoding]::UTF8
$Root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
Import-Module (Join-Path $PSScriptRoot 'lib/Steps.psm1') -Force
Set-KrakenDryRun $DryRun.IsPresent
Set-Location $Root
Write-Step 1 4 'Kraken'
if ($DryRun) { Write-Host '  [dry-run] git pull --ff-only' }
else {
    git rev-parse -q --verify '@{upstream}' *> $null
    if ($LASTEXITCODE -ne 0) { Write-Info 'esta cópia não segue uma branch do GitHub: Kraken não atualizado' }
    else {
        git pull --ff-only *>> $Log
        if ($LASTEXITCODE -eq 0) { Write-Ok "Kraken atualizado ($(git log -1 --format='%h, %cs'))" }
        else { Write-Ko 'Kraken não atualizado' "sem internet ou com mudanças suas nesta pasta; nada foi perdido · peça ao Claude para ver o log: $Log" }
    }
}
Write-Step 2 4 'Projetos em vendor/'
Invoke-Step 'submodules atualizados' 'git' @('submodule', 'update', '--remote', '--merge') | Out-Null
Write-Step 3 4 'Plugins do Claude Code'
Invoke-ClaudeStep 'marketplaces' @('plugin', 'marketplace', 'update') | Out-Null
foreach ($p in 'superpowers', 'hyperframes', 'diagram-design', 'taste-skill', 'ui-ux-pro-max', 'kraken') { Invoke-ClaudeStep "plugin $p" @('plugin', 'update', $p) | Out-Null }
Write-Step 4 4 'O que mudou'
if ($DryRun) { Write-Host '  [dry-run] git submodule summary' } else { git submodule summary }
Write-Host 'Reinicie o Claude Code para carregar as versões novas dos plugins.'
Write-Host "Para guardar as novas versões no Kraken: git add vendor && git commit -m 'chore: update vendor'"
Write-Summary
exit (Get-KrakenFails)

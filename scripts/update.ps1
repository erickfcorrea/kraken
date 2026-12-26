<#
.SYNOPSIS
  Updates the six projects and the Claude Code plugins.
#>
param([switch]$DryRun)
[Console]::OutputEncoding = [Text.Encoding]::UTF8
$Root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
Import-Module (Join-Path $PSScriptRoot 'lib/Steps.psm1') -Force
Set-KrakenDryRun $DryRun.IsPresent
Set-Location $Root
Write-Step 1 3 'Projetos em vendor/'
Invoke-Step 'submodules atualizados' 'git' @('submodule', 'update', '--remote', '--merge') | Out-Null
Write-Step 2 3 'Plugins do Claude Code'
Invoke-ClaudeStep 'marketplaces' @('plugin', 'marketplace', 'update') | Out-Null
foreach ($p in 'superpowers', 'hyperframes', 'diagram-design', 'taste-skill', 'ui-ux-pro-max', 'kraken') { Invoke-ClaudeStep "plugin $p" @('plugin', 'update', $p) | Out-Null }
Write-Step 3 3 'O que mudou'
if ($DryRun) { Write-Host '  [dry-run] git submodule summary' } else { git submodule summary }
Write-Host 'Reinicie o Claude Code para carregar as versões novas dos plugins.'
Write-Host "Para guardar as novas versões no Kraken: git add vendor && git commit -m 'chore: update vendor'"
Write-Summary
exit (Get-KrakenFails)

<#
.SYNOPSIS
  Checks that every Kraken tool is ready. Exit code = number of problems.
#>
[Console]::OutputEncoding = [Text.Encoding]::UTF8
$Root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
Import-Module (Join-Path $PSScriptRoot 'lib/Steps.psm1') -Force
Set-Location $Root
Write-Host "Kraken doctor — pasta: $Root"

Write-Step 1 6 'Pré-requisitos'
if (Test-Tool git) { Write-Ok 'git' } else { Write-Ko 'git' 'winget install Git.Git' }
if ((Test-Tool node) -and ([version](node -v).TrimStart('v') -ge [version]'24.11.0')) { Write-Ok "node $(node -v)" } else { Write-Ko 'node ≥ 24.11' 'winget install OpenJS.NodeJS' }
$Py = Get-PythonBin
if ($Py) { Write-Ok "python $(& $Py -c 'import platform;print(platform.python_version())')" } else { Write-Ko 'python ≥ 3.10' 'winget install Python.Python.3.12' }
if (Test-Tool ffmpeg) { Write-Ok 'ffmpeg' } else { Write-Ko 'ffmpeg' 'winget install Gyan.FFmpeg' }
$kh = if ($env:KRAKEN_HOME) { $env:KRAKEN_HOME } else { [Environment]::GetEnvironmentVariable('KRAKEN_HOME', 'User') }
if ($kh) { Write-Ok "KRAKEN_HOME=$kh" } else { Write-Ko 'KRAKEN_HOME não definido' 'rode o setup e abra um terminal novo' }

Write-Step 2 6 'Submodules'
foreach ($s in 'superpowers', 'hyperframes', 'openmontage', 'paperclip', 'diagram-design', 'yt-dlp', 'taste-skill', 'ui-ux-pro-max', 'awesome-claude-design', 'design-motion-principles', 'design-md-chrome') {
    if (Test-Path (Join-Path $Root "vendor/$s/.git")) { Write-Ok "submodule $s" } else { Write-Ko "submodule $s" 'git submodule update --init --recursive' }
}

Write-Step 3 6 'Plugins do Claude Code'
$plugs = @()
if (Test-ClaudeOk) {
    $plugs = Get-ClaudeJson @('plugin', 'list', '--json')
    foreach ($p in 'superpowers', 'hyperframes', 'diagram-design', 'taste-skill', 'ui-ux-pro-max', 'kraken') {
        if ($plugs | Where-Object { $_.id -like "$p@*" }) { Write-Ok "plugin $p" } else { Write-Ko "plugin $p" 'rode o setup (etapa 3)' }
    }
}
# Plugins known to override the Kraken/Superpowers flow (a note, not a failure).
$vercel = $plugs | Where-Object { $_.id -like 'vercel@*' } | Select-Object -First 1
if ($vercel) {
    Write-Info "plugin $($vercel.id): em pasta vazia ele manda `"começar a programar imediatamente`", passando por cima do Kraken"
    Write-Info "  sem usar a Vercel agora? claude plugin disable $($vercel.id) (volte com: claude plugin enable $($vercel.id))"
}

Write-Step 4 6 'Ferramentas de vídeo'
$light = $env:KRAKEN_SKIP_HEAVY -eq '1'
$tpy = Join-Path $Root '.tools-venv/Scripts/python.exe'
if (-not (Test-Path $tpy)) { $tpy = Join-Path $Root '.tools-venv/bin/python' }
$ytOk = $false; if (Test-Path $tpy) { & $tpy -m yt_dlp --version *> $null; $ytOk = ($LASTEXITCODE -eq 0) }
if ($ytOk) { Write-Ok 'yt-dlp (.tools-venv)' } else { Write-Ko 'yt-dlp' 'rode o setup (etapa 4)' }
$vpy = Join-Path $Root 'vendor/openmontage/.venv/Scripts/python.exe'
if (-not (Test-Path $vpy)) { $vpy = Join-Path $Root 'vendor/openmontage/.venv/bin/python' }
$omOk = $false; if (Test-Path $vpy) { & $vpy -c 'import yaml' *> $null; $omOk = ($LASTEXITCODE -eq 0) }
if ($omOk) { Write-Ok 'OpenMontage (.venv)' } elseif ($light) { Write-Info 'OpenMontage pulado (instalação leve)' } else { Write-Ko 'OpenMontage (.venv)' 'rode o setup sem -SemPesados' }
npx --no-install hyperframes --version *> $null
if ($LASTEXITCODE -eq 0) { Write-Ok 'HyperFrames CLI' } else { Write-Ko 'HyperFrames CLI' 'npx --yes hyperframes --version' }

Write-Step 5 6 'Paperclip'
$pcHome = Get-PaperclipHome
if (Test-Path (Join-Path $pcHome 'instances/default/config.json')) { Write-Ok "Paperclip configurado ($pcHome)" }
elseif ($light) { Write-Info 'Paperclip pulado (instalação leve)' }
else { Write-Ko 'Paperclip não configurado' 'rode o setup sem -SemPesados' }

Write-Step 6 6 'Segurança'
& pwsh -NoProfile -File (Join-Path $PSScriptRoot 'ScanSecrets.ps1') $Root *> $null
if ($LASTEXITCODE -eq 0) { Write-Ok 'nenhum segredo nos arquivos rastreados' } else { Write-Ko 'possíveis segredos rastreados' 'pwsh -File scripts/ScanSecrets.ps1' }

Write-Summary
exit (Get-KrakenFails)

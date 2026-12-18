<#
.SYNOPSIS
  Kraken setup for Windows (PowerShell 7+).
.EXAMPLE
  pwsh -File scripts/setup.ps1            # instalação completa
  pwsh -File scripts/setup.ps1 -SemPesados
  pwsh -File scripts/setup.ps1 -DryRun    # mostra o que faria
.NOTES
  Exit code = number of steps that failed (0 = success).
#>
param([switch]$DryRun, [switch]$SemPesados)
$ErrorActionPreference = 'Continue'
[Console]::OutputEncoding = [Text.Encoding]::UTF8
$Root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
Import-Module (Join-Path $PSScriptRoot 'lib/Steps.psm1') -Force
Set-KrakenDryRun $DryRun.IsPresent
Set-Content -Path (Join-Path ([IO.Path]::GetTempPath()) 'kraken-setup.log') -Value '' -ErrorAction SilentlyContinue
Set-Location $Root
$N = 8
Write-Host "Kraken setup — pasta: $Root"
if ($DryRun) { Write-Host '(modo dry-run: nada será executado)' }

# 1. Prerequisites
Write-Step 1 $N 'Pré-requisitos'
if (Test-Tool git) { Write-Ok 'git' } else { Write-Ko 'git' 'winget install Git.Git' }
if (Test-Tool node) {
    $v = (node -v).TrimStart('v')
    if ([version]$v -ge [version]'24.11.0') { Write-Ok "node $v" } else { Write-Ko "node $v (precisa ≥ 24.11)" 'winget install OpenJS.NodeJS' }
} else { Write-Ko 'node' 'winget install OpenJS.NodeJS' }
$Py = Get-PythonBin
if ($Py) {
    $v = & $Py -c 'import sys;print("%d.%d.%d"%sys.version_info[:3])'
    if ([version]$v -ge [version]'3.10.0') { Write-Ok "python $v" } else { Write-Ko "python $v (precisa ≥ 3.10)" 'winget install Python.Python.3.12'; $Py = $null }
} else { Write-Ko 'python' 'winget install Python.Python.3.12' }
if (Test-Tool ffmpeg) { Write-Ok 'ffmpeg' } else { Write-Ko 'ffmpeg' 'winget install Gyan.FFmpeg' }
if (Test-Tool pnpm) { Write-Ok 'pnpm' } else { Write-Info 'pnpm ausente (opcional; para instalar: npm install -g pnpm)' }
if ($DryRun) { Write-Host "  [dry-run] definir KRAKEN_HOME=$Root" }
else {
    [Environment]::SetEnvironmentVariable('KRAKEN_HOME', $Root, 'User')
    $env:KRAKEN_HOME = $Root
    Write-Ok "KRAKEN_HOME=$Root"
}

# 2. Submodules
Write-Step 2 $N 'Submodules'
Invoke-Step '6 projetos em vendor/' 'git' @('submodule', 'update', '--init', '--recursive') | Out-Null

# 3. Claude Code plugins
Write-Step 3 $N 'Plugins do Claude Code'
if (Test-ClaudeAvailable) {
    $mkts = Get-ClaudeJson @('plugin', 'marketplace', 'list', '--json')
    $plugs = Get-ClaudeJson @('plugin', 'list', '--json')
    $wanted = @(
        @('superpowers', 'superpowers-dev', (Join-Path $Root 'vendor/superpowers')),
        @('hyperframes', 'hyperframes', 'heygen-com/hyperframes'),
        @('diagram-design', 'diagram-design', 'cathrynlavery/diagram-design'),
        @('taste-skill', 'taste-skill', (Join-Path $Root 'vendor/taste-skill')),
        @('ui-ux-pro-max', 'ui-ux-pro-max-skill', (Join-Path $Root 'vendor/ui-ux-pro-max')),
        @('kraken', 'kraken', $Root)
    )
    foreach ($w in $wanted) {
        $plugin, $mkt, $src = $w
        $cur = $plugs | Where-Object { $_.id -like "$plugin@*" } | Select-Object -First 1
        if ($cur) {
            Write-Ok "$plugin já instalado ($($cur.id))"
            if ($cur.id -ne "$plugin@$mkt") { Write-Info "para usar a versão que vem com o Kraken: claude plugin uninstall $($cur.id) e rode o setup de novo" }
            continue
        }
        if (-not ($mkts | Where-Object { $_.name -eq $mkt })) {
            if (-not (Invoke-ClaudeStep "marketplace $mkt" @('plugin', 'marketplace', 'add', $src))) { continue }
        }
        Invoke-ClaudeStep "plugin $plugin" @('plugin', 'install', "$plugin@$mkt") | Out-Null
    }
} else { Write-Ko 'claude CLI não encontrado' 'instale o Claude Code: https://claude.com/claude-code' }

# 4. yt-dlp
Write-Step 4 $N 'yt-dlp'
if ($Py -or $DryRun) {
    $p = if ($Py) { $Py } else { 'python' }
    # Kraken's own venv: works on PEP 668 ("externally managed") Pythons too.
    $tools = Join-Path $Root '.tools-venv'
    if (-not (Test-Path $tools)) { Invoke-Step 'ambiente de ferramentas (.tools-venv)' $p @('-m', 'venv', $tools) | Out-Null }
    $tpy = Join-Path $tools 'Scripts/python.exe'
    if (-not (Test-Path $tpy) -and (Test-Path (Join-Path $tools 'bin/python'))) { $tpy = Join-Path $tools 'bin/python' }
    if (Invoke-Step 'yt-dlp instalado' $tpy @('-m', 'pip', 'install', '-U', 'yt-dlp')) {
        Invoke-Step 'yt-dlp responde' $tpy @('-m', 'yt_dlp', '--version') | Out-Null
    }
} else { Write-Ko 'yt-dlp (sem Python)' }

# 5. OpenMontage
$Om = Join-Path $Root 'vendor/openmontage'
if ($SemPesados) { Write-Step 5 $N 'OpenMontage (pulado: -SemPesados)' }
else {
    Write-Step 5 $N 'OpenMontage'
    if ($Py -or $DryRun) {
        $p = if ($Py) { $Py } else { 'python' }
        if (-not (Test-Path (Join-Path $Om '.venv'))) { Invoke-Step 'venv' $p @('-m', 'venv', (Join-Path $Om '.venv')) | Out-Null }
        $vpy = Join-Path $Om '.venv/Scripts/python.exe'
        if (-not (Test-Path $vpy)) { $vpy = Join-Path $Om '.venv/bin/python' }
        Invoke-Step 'dependências Python (requirements.txt)' $vpy @('-m', 'pip', 'install', '-r', (Join-Path $Om 'requirements.txt')) | Out-Null
        Invoke-OptionalStep 'Piper TTS gratuito (sem ele a narração usa provedores na nuvem)' $vpy @('-m', 'pip', 'install', 'piper-tts')
        Invoke-Step 'Remotion composer (npm ci)' 'npm' @('--prefix', (Join-Path $Om 'remotion-composer'), 'ci') | Out-Null
        $envFile = Join-Path $Om '.env'
        if (Test-Path $envFile) { Write-Ok '.env já existe' }
        elseif ($DryRun) { Write-Host "  [dry-run] copiar .env.example para $envFile" }
        else { Copy-Item (Join-Path $Om '.env.example') $envFile; Write-Ok '.env criado a partir do exemplo (sem chaves)' }
    } else { Write-Ko 'OpenMontage (sem Python)' }
}

# 6. Paperclip
if ($SemPesados) { Write-Step 6 $N 'Paperclip (pulado: -SemPesados)' }
else {
    Write-Step 6 $N 'Paperclip'
    $pcHome = Get-PaperclipHome
    if (Test-Path (Join-Path $pcHome 'instances/default/config.json')) { Write-Ok "Paperclip já configurado ($pcHome)" }
    elseif ($DryRun) {
        Write-Host '  [dry-run] npx --yes paperclipai@latest onboard --yes --no-install-service'
        Write-Host '  [dry-run] esperar o servidor ficar pronto e parar o servidor (o Kraken só o liga quando precisar)'
    } else {
        # onboard --yes saves the config and then serves in the foreground: wait
        # for the ready line, then stop the server we started.
        $plog = Join-Path ([IO.Path]::GetTempPath()) 'kraken-paperclip-onboard.log'
        $perr = "$plog.err"
        $npx = Get-NpxPath
        $pcArgs = @('--yes', 'paperclipai@latest', 'onboard', '--yes', '--no-install-service')
        if ($env:KRAKEN_PAPERCLIP_HOME) { $pcArgs += @('--data-dir', "`"$pcHome`"") }
        $p = Start-Process -FilePath $npx -ArgumentList $pcArgs `
            -RedirectStandardOutput $plog -RedirectStandardError $perr -NoNewWindow -PassThru
        $ready = $false
        for ($i = 0; $i -lt 600 -and -not $p.HasExited; $i++) {
            $text = (Get-Content $plog, $perr -Raw -ErrorAction SilentlyContinue) -join ''
            if ($text -match 'startup recovery complete|Server listening') { $ready = $true; break }
            Start-Sleep -Seconds 1
        }
        if (-not $p.HasExited) { & taskkill /PID $p.Id /T /F *> $null }
        if ($ready) { Write-Ok 'instância local configurada e testada (servidor desligado)' }
        else { Write-Ko 'Paperclip não ficou pronto' "veja o log: $plog" }
    }
}

# 7. HyperFrames
Write-Step 7 $N 'HyperFrames'
Invoke-Step 'CLI em cache (npx hyperframes --version)' 'npx' @('--yes', 'hyperframes', '--version') | Out-Null

# 8. Doctor
Write-Step 8 $N 'Doctor'
$doctor = Join-Path $Root 'scripts/doctor.ps1'
if ($DryRun) { Write-Host "  [dry-run] pwsh -File $doctor" }
elseif (Test-Path $doctor) {
    $env:KRAKEN_SKIP_HEAVY = if ($SemPesados) { '1' } else { '0' }
    & pwsh -NoProfile -File $doctor; if ($LASTEXITCODE -ne 0) { Write-Ko 'doctor encontrou problemas' }
}
else { Write-Info 'doctor ainda não disponível' }

Write-Summary
if (-not $DryRun) { Write-Host "Log completo: $(Join-Path ([IO.Path]::GetTempPath()) 'kraken-setup.log')" }
exit (Get-KrakenFails)

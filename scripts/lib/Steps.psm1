# Shared helpers for Kraken's PowerShell scripts (setup, doctor, update).
# Every step prints ✓/✗ and the run continues; $script:Fails counts the ✗.
$script:Fails = 0
$script:FailedList = [System.Collections.Generic.List[string]]::new()
$script:DryRun = $false
$script:Log = Join-Path ([IO.Path]::GetTempPath()) 'kraken-setup.log'

function Set-KrakenDryRun([bool]$Value) { $script:DryRun = $Value }
function Get-KrakenFails { $script:Fails }
function Write-Step([int]$N, [int]$Total, [string]$Name) { Write-Host ''; Write-Host "== [$N/$Total] $Name" }
function Write-Ok([string]$Msg) { Write-Host "  ✓ $Msg" }
function Write-Info([string]$Msg) { Write-Host "  · $Msg" }
function Write-Ko([string]$Msg, [string]$Hint = '') {
    Write-Host "  ✗ $Msg"
    if ($Hint) { Write-Host "    → $Hint" }
    $script:Fails++
    $script:FailedList.Add($Msg)
}

# Test-Tool: on PATH and not listed in KRAKEN_FAKE_MISSING (tests).
function Test-Tool([string]$Name) {
    $fake = if ($Name -in 'python3', 'py') { 'python' } else { $Name }
    $missing = ($env:KRAKEN_FAKE_MISSING -split '[, ]') | Where-Object { $_ }
    if ($missing -contains $fake) { return $false }
    [bool](Get-Command $Name -ErrorAction SilentlyContinue)
}

# Invoke-Step: run a command (or print it in dry-run); ✓/✗ by exit code.
function Invoke-Step([string]$Desc, [string]$Exe, [string[]]$Arguments = @()) {
    if ($script:DryRun) { Write-Host "  [dry-run] $Exe $($Arguments -join ' ')"; return $true }
    try {
        & $Exe @Arguments *>> $script:Log
        if ($LASTEXITCODE -eq 0 -or $null -eq $LASTEXITCODE) { Write-Ok $Desc; return $true }
    } catch { Add-Content -Path $script:Log -Value $_ }
    Write-Ko $Desc "veja o log: $script:Log"
    return $false
}

# Invoke-OptionalStep: like Invoke-Step, but a failure is only a note.
function Invoke-OptionalStep([string]$Desc, [string]$Exe, [string[]]$Arguments = @()) {
    if ($script:DryRun) { Write-Host "  [dry-run] $Exe $($Arguments -join ' ')"; return }
    try { & $Exe @Arguments *>> $script:Log } catch { Add-Content -Path $script:Log -Value $_ }
    if ($LASTEXITCODE -eq 0) { Write-Ok $Desc } else { Write-Info "${Desc}: não instalado (opcional)" }
}

# Claude CLI; a test stub without extension runs through bash.
function Invoke-Claude([string[]]$Arguments) {
    $bin = if ($env:KRAKEN_CLAUDE_BIN) { $env:KRAKEN_CLAUDE_BIN } else { 'claude' }
    if ((Test-Path $bin) -and -not [IO.Path]::GetExtension($bin)) { & bash $bin @Arguments } else { & $bin @Arguments }
}
function Get-ClaudeBin { if ($env:KRAKEN_CLAUDE_BIN) { $env:KRAKEN_CLAUDE_BIN } else { 'claude' } }
function Get-ClaudeJson([string[]]$Arguments) {
    try { $raw = (Invoke-Claude $Arguments 2>$null) -join "`n"; if ($raw) { return @($raw | ConvertFrom-Json) } } catch { }
    return @()
}
function Test-ClaudeAvailable {
    $bin = Get-ClaudeBin
    (Test-Path $bin) -or [bool](Get-Command $bin -ErrorAction SilentlyContinue)
}
function Invoke-ClaudeStep([string]$Desc, [string[]]$Arguments) {
    if ($script:DryRun) { Write-Host "  [dry-run] claude $($Arguments -join ' ')"; return $true }
    Invoke-Claude $Arguments *>> $script:Log
    if ($LASTEXITCODE -eq 0) { Write-Ok $Desc; return $true }
    Write-Ko $Desc "veja o log: $script:Log"; return $false
}

# Test-ClaudeOk: the command exists and opens (npm 12 can leave it without its binary). Says why when not.
function Test-ClaudeOk {
    if (-not (Test-ClaudeAvailable)) { Write-Ko 'claude CLI não encontrado' 'instale o Claude Code: https://claude.com/claude-code'; return $false }
    Invoke-Claude @('--version') *> $null
    if ($LASTEXITCODE -eq 0) { return $true }
    Write-Ko 'claude CLI instalado, mas não abre' 'instalou por npm? rode: node "$(npm root -g)/@anthropic-ai/claude-code/install.cjs" · ou reinstale: https://claude.com/claude-code'
    return $false
}

# Install-Venv: a venv is good only if its pip runs; one left halfway or orphaned by a Python upgrade is rebuilt.
function Install-Venv([string]$Desc, [string]$Python, [string]$Dir) {
    if (Test-Path $Dir) {
        if ($script:DryRun) { return $true }
        $exe = Join-Path $Dir 'Scripts/python.exe'
        if (-not (Test-Path $exe)) { $exe = Join-Path $Dir 'bin/python' }
        if (Test-Path $exe) {
            & $exe -m pip --version *> $null
            if ($LASTEXITCODE -eq 0) { return $true }
        }
        Write-Info "${Desc}: a cópia anterior não funciona, criando de novo"
        Remove-Item -Recurse -Force $Dir
    }
    if (Invoke-Step $Desc $Python @('-m', 'venv', $Dir)) { return $true }
    if (Test-Path $Dir) { Remove-Item -Recurse -Force $Dir }
    return $false
}

function Get-PythonBin {
    foreach ($p in 'python3', 'python', 'py') {
        if (Test-Tool $p) {
            & $p -c 'import sys' 2>$null
            if ($LASTEXITCODE -eq 0) { return $p }
        }
    }
    return $null
}

# Get-NpxPath: a file Start-Process can launch (npx.cmd on Windows, not npx.ps1).
function Get-NpxPath {
    $cmd = Get-Command npx.cmd -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
    if (-not $cmd) { $cmd = Get-Command npx -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1 }
    if ($cmd) { $cmd.Source } else { $null }
}

# Get-PaperclipHome: where Paperclip keeps its instances.
function Get-PaperclipHome { if ($env:KRAKEN_PAPERCLIP_HOME) { $env:KRAKEN_PAPERCLIP_HOME } else { Join-Path $HOME '.paperclip' } }

function Write-Summary {
    Write-Host ''
    Write-Host '== Resumo'
    if ($script:Fails -eq 0) { Write-Host '  ✓ Tudo certo.' }
    else {
        Write-Host "  ✗ $script:Fails etapa(s) com problema:"
        $script:FailedList | ForEach-Object { Write-Host "  - $_" }
    }
}

Export-ModuleMember -Function * -Variable Log

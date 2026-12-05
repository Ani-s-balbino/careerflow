<#
.SYNOPSIS
  Instala as skills do projeto CareerFlow (careerflow e careerflow-plan), copiando cada pasta de skill/ para o diretório do agente escolhido.

.DESCRIPTION
  Não usa links simbólicos, não instala dependências e não sobrescreve sem confirmação.
  Ao atualizar, cria backup da instalação anterior (careerflow.backup-AAAAMMDD-HHMMSS) ao lado dela.

.PARAMETER Agent
  claude | codex | gemini | copilot | all

.PARAMETER Scope
  user (pasta pessoal) | workspace (pasta de um projeto; exige -Workspace)

.PARAMETER Workspace
  Caminho do projeto quando -Scope workspace.

.PARAMETER GeminiDir
  agents (padrão, ~/.agents/skills, compartilhado com Codex) | gemini (~/.gemini/skills)

.PARAMETER Skill
  careerflow | careerflow-plan | all (padrão: instala as duas skills do projeto)

.PARAMETER Force
  Atualiza instalações existentes sem perguntar (o backup continua sendo feito).

.PARAMETER DryRun
  Mostra o que seria feito, sem copiar nada.

.EXAMPLE
  .\install\install.ps1 -Agent claude -Scope user
.EXAMPLE
  .\install\install.ps1 -Agent all -Scope workspace -Workspace "C:\meus projetos\app" -DryRun
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)][ValidateSet('claude', 'codex', 'gemini', 'copilot', 'all')][string]$Agent,
    [ValidateSet('user', 'workspace')][string]$Scope = 'user',
    [string]$Workspace,
    [ValidateSet('agents', 'gemini')][string]$GeminiDir = 'agents',
    [ValidateSet('careerflow', 'careerflow-plan', 'all')][string]$Skill = 'all',
    [switch]$Force,
    [switch]$DryRun
)

$ErrorActionPreference = 'Stop'
$Root = Split-Path -Parent $PSScriptRoot
$SkillNames = if ($Skill -eq 'all') { @('careerflow', 'careerflow-plan') } else { @($Skill) }
$Required = @('SKILL.md', 'references')

function Write-Info($msg) { Write-Host $msg }
function Fail($msg) { Write-Host "ERRO: $msg" -ForegroundColor Red; exit 1 }

foreach ($sn in $SkillNames) {
    foreach ($item in $Required) {
        if (-not (Test-Path -LiteralPath (Join-Path $Root "skill\$sn\$item"))) { Fail "pacote incompleto: falta '$item' em skill\$sn" }
    }
}

if ($Scope -eq 'workspace') {
    if (-not $Workspace) { Fail "-Scope workspace exige -Workspace <caminho do projeto>." }
    if (-not (Test-Path -LiteralPath $Workspace -PathType Container)) { Fail "pasta do projeto não existe: $Workspace" }
    $Base = (Resolve-Path -LiteralPath $Workspace).Path
} else {
    $Base = $HOME
}

function Get-Target([string]$name) {
    if ($Scope -eq 'user') {
        switch ($name) {
            'claude'  { return Join-Path $Base '.claude\skills' }
            'codex'   { return Join-Path $Base '.agents\skills' }
            'gemini'  { if ($GeminiDir -eq 'gemini') { return Join-Path $Base '.gemini\skills' } else { return Join-Path $Base '.agents\skills' } }
            'copilot' { return Join-Path $Base '.copilot\skills' }
        }
    } else {
        switch ($name) {
            'claude'  { return Join-Path $Base '.claude\skills' }
            'codex'   { return Join-Path $Base '.agents\skills' }
            'gemini'  { if ($GeminiDir -eq 'gemini') { return Join-Path $Base '.gemini\skills' } else { return Join-Path $Base '.agents\skills' } }
            'copilot' { return Join-Path $Base '.github\skills' }
        }
    }
}

$agents = if ($Agent -eq 'all') { @('claude', 'codex', 'gemini', 'copilot') } else { @($Agent) }
$failures = 0
foreach ($SkillName in $SkillNames) {
$Source = Join-Path $Root "skill\$SkillName"
# Codex e Gemini podem apontar para a mesma pasta (~/.agents/skills); instala uma vez só.
$targets = [ordered]@{}
foreach ($a in $agents) {
    $dir = Join-Path (Get-Target $a) $SkillName
    if ($targets.Contains($dir)) { $targets[$dir] += ", $a" } else { $targets[$dir] = $a }
}

Write-Info ""
Write-Info "== Skill: $SkillName =="
Write-Info "Origem: $Source"
foreach ($dest in $targets.Keys) {
    Write-Info ""
    Write-Info "Destino ($($targets[$dest])): $dest"
    if (Test-Path -LiteralPath $dest) {
        if (-not (Test-Path -LiteralPath (Join-Path $dest 'SKILL.md'))) {
            Write-Host "  A pasta existe mas não contém SKILL.md. Não vou mexer nela. Verifique manualmente." -ForegroundColor Yellow
            $failures++; continue
        }
        $head = Get-Content -LiteralPath (Join-Path $dest 'SKILL.md') -TotalCount 5 -Encoding UTF8
        if (-not ($head -match "^name:\s*$([regex]::Escape($SkillName))\s*$")) {
            Write-Host "  Já existe outra skill nesta pasta (name diferente de $SkillName). Não vou sobrescrever." -ForegroundColor Yellow
            $failures++; continue
        }
        if (-not $Force -and -not $DryRun) {
            $answer = Read-Host "  Já existe $SkillName instalada aqui. Atualizar (com backup)? [s/N]"
            if ($answer -notmatch '^(s|sim|y|yes)$') { Write-Info "  Ignorado."; continue }
        }
        $backup = "$dest.backup-$(Get-Date -Format 'yyyyMMdd-HHmmss')"
        if ($DryRun) {
            Write-Info "  [simulação] moveria a instalação atual para $backup e copiaria a nova versão."
            continue
        }
        Move-Item -LiteralPath $dest -Destination $backup
        Write-Info "  Backup criado: $backup"
    } elseif ($DryRun) {
        Write-Info "  [simulação] criaria a pasta e copiaria a skill."
        continue
    }
    try {
        New-Item -ItemType Directory -Force -Path (Split-Path -Parent $dest) | Out-Null
        Copy-Item -LiteralPath $Source -Destination $dest -Recurse
        if (-not (Test-Path -LiteralPath (Join-Path $dest 'SKILL.md'))) { throw "SKILL.md não apareceu no destino" }
        Write-Host "  Instalada." -ForegroundColor Green
    } catch {
        Write-Host "  Falhou: $_" -ForegroundColor Red
        $failures++
    }
}
}

Write-Info ""
if ($failures -gt 0) { Write-Host "Concluído com $failures problema(s)." -ForegroundColor Yellow; exit 1 }
Write-Info "Concluído. Recarregue ou reinicie o agente para ver as skills (veja o README)."
exit 0

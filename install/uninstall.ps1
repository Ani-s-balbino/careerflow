<#
.SYNOPSIS
  Remove somente as pastas careerflow e careerflow-plan do diretório de skills do agente escolhido.

.DESCRIPTION
  Mostra o caminho exato e pede confirmação. Só apaga a pasta se o SKILL.md dela
  tiver o name esperado. Nunca apaga a pasta skills/ nem nada fora de careerflow/ e careerflow-plan/.
  Backups criados pelo instalador (careerflow.backup-*) não são apagados.

.EXAMPLE
  .\install\uninstall.ps1 -Agent claude -Scope user
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)][ValidateSet('claude', 'codex', 'gemini', 'copilot', 'all')][string]$Agent,
    [ValidateSet('user', 'workspace')][string]$Scope = 'user',
    [string]$Workspace,
    [ValidateSet('agents', 'gemini')][string]$GeminiDir = 'agents',
    [ValidateSet('careerflow', 'careerflow-plan', 'all')][string]$Skill = 'all',
    [switch]$Yes,
    [switch]$DryRun
)

$ErrorActionPreference = 'Stop'
$SkillNames = if ($Skill -eq 'all') { @('careerflow', 'careerflow-plan') } else { @($Skill) }

if ($Scope -eq 'workspace') {
    if (-not $Workspace) { Write-Host "ERRO: -Scope workspace exige -Workspace." -ForegroundColor Red; exit 1 }
    $Base = (Resolve-Path -LiteralPath $Workspace).Path
} else { $Base = $HOME }

function Get-Target([string]$name) {
    $copilot = if ($Scope -eq 'user') { '.copilot\skills' } else { '.github\skills' }
    switch ($name) {
        'claude'  { return Join-Path $Base '.claude\skills' }
        'codex'   { return Join-Path $Base '.agents\skills' }
        'gemini'  { if ($GeminiDir -eq 'gemini') { return Join-Path $Base '.gemini\skills' } else { return Join-Path $Base '.agents\skills' } }
        'copilot' { return Join-Path $Base $copilot }
    }
}

$agents = if ($Agent -eq 'all') { @('claude', 'codex', 'gemini', 'copilot') } else { @($Agent) }
$dirs = @(foreach ($sn in $SkillNames) { foreach ($a in $agents) { Join-Path (Get-Target $a) $sn } }) | Select-Object -Unique
$failures = 0
foreach ($dest in $dirs) {
    Write-Host ""
    Write-Host "Pasta: $dest"
    if (-not (Test-Path -LiteralPath $dest)) { Write-Host "  Não instalada aqui."; continue }
    $SkillName = Split-Path -Leaf $dest
    if ($SkillNames -notcontains $SkillName) { Write-Host "  Caminho inesperado. Nada feito." -ForegroundColor Red; $failures++; continue }
    $skillMd = Join-Path $dest 'SKILL.md'
    if (-not (Test-Path -LiteralPath $skillMd) -or -not ((Get-Content -LiteralPath $skillMd -TotalCount 5 -Encoding UTF8) -match "^name:\s*$([regex]::Escape($SkillName))\s*$")) {
        Write-Host "  A pasta não parece ser uma skill do projeto. Nada feito." -ForegroundColor Yellow; $failures++; continue
    }
    if ($DryRun) { Write-Host "  [simulação] removeria esta pasta."; continue }
    if (-not $Yes) {
        $answer = Read-Host "  Remover esta pasta? [s/N]"
        if ($answer -notmatch '^(s|sim|y|yes)$') { Write-Host "  Mantida."; continue }
    }
    Remove-Item -LiteralPath $dest -Recurse -Force
    Write-Host "  Removida." -ForegroundColor Green
}
if ($failures -gt 0) { exit 1 }
exit 0

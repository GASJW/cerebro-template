param(
    [string]$Root = (Split-Path $PSScriptRoot -Parent)
)

$ErrorActionPreference = 'Stop'
$failures = [System.Collections.Generic.List[string]]::new()

function Require-File([string]$RelativePath) {
    if (-not (Test-Path -LiteralPath (Join-Path $Root $RelativePath) -PathType Leaf)) {
        $failures.Add("Arquivo ausente: $RelativePath")
    }
}

$required = @(
    'AGENTS.md','README.md','SETUP.md','.agents/README.md','.agents/AGENTS.md','.agents/gotchas.md',
    'docs/plano-implementacao.md','docs/auditoria-origem.md','docs/validacao.md',
    'docs/integrations/codex.md','docs/integrations/claude.md','docs/integrations/antigravity.md',
    '04_Sistema_Nervoso/MCP_Config/README.md'
)
$agents = @('maestro','farol','alfaiate','ferreiro','cetico','sentinela','cirurgiao')
$skills = @('bootstrap-context','load-context','think','navalha','deploy')
$packs = @('global','stack','projeto','agent','session')

foreach ($path in $required) { Require-File $path }
foreach ($name in $agents) { Require-File ".agents/agents/$name.md" }
foreach ($name in $skills) { Require-File ".agents/skills/$name/SKILL.md" }
foreach ($name in $packs) { Require-File "04_Sistema_Nervoso/Skills_Proprias/ctx-$name.template.md" }
foreach ($name in $packs) { Require-File "tests/fixtures/projeto-exemplo/context/ctx-$name.md" }

$agentSections = @(
    @{ Name = 'missao'; Pattern = '(?m)^## Miss.o$' },
    @{ Name = 'acionamento'; Pattern = '(?m)^## Acionamento$' },
    @{ Name = 'entradas'; Pattern = '(?m)^## Entradas$' },
    @{ Name = 'permissoes'; Pattern = '(?m)^## Permiss.es$' },
    @{ Name = 'fluxo'; Pattern = '(?m)^## Fluxo$' },
    @{ Name = 'saida'; Pattern = '(?m)^## Sa.da$' },
    @{ Name = 'limites'; Pattern = '(?m)^## Limites$' }
)
foreach ($name in $agents) {
    $path = Join-Path $Root ".agents/agents/$name.md"
    if (Test-Path -LiteralPath $path) {
        $content = Get-Content -Raw -Encoding utf8 $path
        foreach ($section in $agentSections) {
            if ($content -notmatch $section.Pattern) { $failures.Add("$name sem secao: $($section.Name)") }
        }
        if ($content -notmatch '\*\*Escrita: (sim|n.o)') { $failures.Add("$name sem permissao explicita") }
    }
}

$bootstrap = Join-Path $Root '.agents/skills/bootstrap-context/SKILL.md'
if (Test-Path $bootstrap) {
    $content = Get-Content -Raw -Encoding utf8 $bootstrap
    foreach ($term in @('AGENTS.md','.agents/README.md','ctx-global','ctx-stack','ctx-projeto','ctx-agent','ctx-session','autoriza')) {
        if (-not $content.Contains($term)) { $failures.Add("bootstrap sem contrato: $term") }
    }
}

$loadContext = Join-Path $Root '.agents/skills/load-context/SKILL.md'
if (Test-Path $loadContext) {
    $content = Get-Content -Raw -Encoding utf8 $loadContext
    if ($content -notmatch 'N.o cria packs') { $failures.Add('load-context nao limita inicializacao') }
}

if (Test-Path $Root) {
    $coreFiles = Get-ChildItem -LiteralPath $Root -Recurse -File -Filter '*.md' |
        Where-Object { $_.FullName -notlike "*docs$([IO.Path]::DirectorySeparatorChar)integrations*" }
    $forbidden = '(?i)([\w.+-]+@[\w.-]+\.[a-z]{2,}|https?://|[a-z]:\\|\\\\|/(users|home)/|password\s*[:=]|secret\s*[:=]|token\s*[:=]|<(personal-name|company-name|real-project-name|personal-path)>)'
    foreach ($file in $coreFiles) {
        $hits = Select-String -LiteralPath $file.FullName -Pattern $forbidden -Encoding utf8
        foreach ($hit in $hits) { $failures.Add("Referência proibida em $($file.FullName.Substring($Root.Length + 1)):$($hit.LineNumber)") }
    }
}

if ($failures.Count -gt 0) {
    Write-Host "FAIL: $($failures.Count) problema(s)."
    $failures | ForEach-Object { Write-Host "- $_" }
    exit 1
}

Write-Host "PASS: estrutura, 7 agentes, 5 skills, 5 packs, fixture e portabilidade validados."
exit 0

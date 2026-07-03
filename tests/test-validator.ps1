$ErrorActionPreference = 'Stop'
$testsRoot = $PSScriptRoot
$templateRoot = Split-Path $testsRoot -Parent
$validator = Join-Path $testsRoot 'validate-template.ps1'

if (-not (Test-Path -LiteralPath $validator)) {
    throw 'RED esperado: validate-template.ps1 ainda não existe.'
}

& powershell -NoProfile -ExecutionPolicy Bypass -File $validator -Root $templateRoot
if ($LASTEXITCODE -ne 0) { throw 'O template válido deveria passar.' }

$invalidRoot = Join-Path ([System.IO.Path]::GetTempPath()) ('cerebro-template-invalid-' + [guid]::NewGuid())
New-Item -ItemType Directory -Path $invalidRoot | Out-Null
try {
    & powershell -NoProfile -ExecutionPolicy Bypass -File $validator -Root $invalidRoot
    if ($LASTEXITCODE -eq 0) { throw 'Um diretório vazio deveria falhar.' }
} finally {
    Remove-Item -LiteralPath $invalidRoot -Recurse -Force
}

Write-Host 'PASS: contrato do validador.'

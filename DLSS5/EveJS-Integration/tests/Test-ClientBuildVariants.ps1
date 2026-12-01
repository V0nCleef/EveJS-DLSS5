[CmdletBinding()]
param()
Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'
$integration=Split-Path -Parent $PSScriptRoot
$manager=Join-Path $integration 'Manage-EveJSDLSS5.ps1'
$tokens=$null; $parseErrors=$null
$ast=[Management.Automation.Language.Parser]::ParseFile($manager,[ref]$tokens,[ref]$parseErrors)
if ($parseErrors.Count) { throw 'Manager parse errors' }
foreach ($definition in @($ast.EndBlock.Statements | Where-Object { $_ -is [Management.Automation.Language.FunctionDefinitionAst] })) {
    . ([scriptblock]::Create($definition.Extent.Text))
}
$script:IntegrationRoot=$integration
$script:Utf8NoBom=New-Object Text.UTF8Encoding($false)
. (Join-Path $integration 'Public-Payload.ps1')
$count=0
function Assert-Equal($Actual,$Expected) { if ($Actual -cne $Expected) { throw "Expected '$Expected', got '$Actual'." }; $script:count++ }
function Assert-Fails([scriptblock]$Body,[string]$Pattern) {
    try { & $Body } catch { if ($_.Exception.Message -match $Pattern) { $script:count++; return }; throw }
    throw "Expected rejection: $Pattern"
}
$publicHash='2AAF7A9A8DFCDE85E4ADB50C1ECCD3756A4D29AEB854DFE69629846BA56EE979'
$sharedHash='5A26F6B9838963D6B687D433F4B11CB28BD1CF3A1670AD691D2DF394C88CD575'
Assert-Equal (Get-ReviewedClientVariant '3396210' $publicHash) 'public3396210'
Assert-Equal (Get-ReviewedClientVariant '3396210' $sharedHash) 'evejs129'
Assert-Equal (Get-ReviewedClientVariant '3724492' $sharedHash) 'build3724492'
Assert-Equal (Get-ReviewedClientVariant '3724492' $publicHash) $null
Assert-Equal (Get-ReviewedClientVariant '9999999' $sharedHash) $null
Assert-Equal (Get-ReviewedClientVariant '3724492' ('0'*64)) $null
Assert-Equal (Get-LiteralClientBuild "build=3724492`r`nserver=127.0.0.1`r`n") '3724492'
Assert-Equal (Get-LiteralClientBuild "build=3396210`r`nbuild=3724492`r`n") $null
Assert-Equal (Get-LiteralClientBuild "build=3724492`r`nbuild=3724492`r`n") $null
Assert-Equal (Get-LiteralClientBuild 'build=3724492 & echo unsafe') $null
Assert-Equal (Get-LiteralClientBuild 'build=%UNRESOLVED%') $null
Assert-Equal (Get-LiteralClientBuild '') $null
$managerText=[IO.File]::ReadAllText($manager)
foreach ($row in @(
    @{name='payload-manifest.json';pin='ExpectedPayloadManifestSha256';build=3396210},
    @{name='payload-manifest-evejs129.json';pin='AlternatePayloadManifestSha256';build=3396210},
    @{name='payload-manifest-3724492.json';pin='Build3724492PayloadManifestSha256';build=3724492}
)) {
    $matches=[Regex]::Matches($managerText,'(?m)^\$script:'+ $row.pin +' = "([A-F0-9]{64})"$')
    Assert-Equal $matches.Count 1
    $script:PayloadManifestPath=Join-Path $integration $row.name
    $script:ExpectedPayloadManifestSha256=$matches[0].Groups[1].Value
    $manifest=Read-PayloadManifest
    Assert-Equal $manifest.clientBuild $row.build
    Assert-Equal $manifest.integrationVersion '0.5.17'
    $mixed=[IO.File]::ReadAllText($script:PayloadManifestPath) | ConvertFrom-Json
    $mixed.clientBuild=if ($row.build -eq 3396210) { 3724492 } else { 3396210 }
    Assert-Fails { Assert-PublicPayloadManifestContract $mixed } 'intermediate archive'
    $wrongPublisher=[IO.File]::ReadAllText($script:PayloadManifestPath) | ConvertFrom-Json
    $wrongPublisher.generator.pythonRuntime.authenticode.publisher=if ($row.build -eq 3724492) { 'CCP ehf.' } else { 'Fenris Creations hf.' }
    Assert-Fails { Assert-PublicPayloadManifestContract $wrongPublisher } 'publisher for its exact client build'
}
$manifest=[IO.File]::ReadAllText((Join-Path $integration 'payload-manifest-3724492.json')) | ConvertFrom-Json
$manifest.generator.startupPatch.originalPycSha256='924F5050A7476845B8DBBB4CC96032A14C7773FF18373D707B605A75821A6F61'
Assert-Fails { Assert-PublicPayloadManifestContract $manifest } 'startup PYC contract'
Write-Host "PASS $count build/executable, literal build, authenticated manifest and cross-build rejection checks. No client or installation was run."

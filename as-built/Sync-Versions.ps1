[CmdletBinding()]
param([switch]$Write)

$ErrorActionPreference = 'Stop'
$template = Join-Path $PSScriptRoot 'versions.tf.template'
$expected = (Get-FileHash -LiteralPath $template).Hash
$roots = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'docs/roots.json') -Raw | ConvertFrom-Json
foreach ($root in $roots) {
    if ($root -notmatch '^(environments/(dev|qa|prod)/(ap-south-1|us-east-1)|shared/((ap-south-1|us-east-1)/(network|ecr|platform)|global/(identity|dns-edge)))$') {
        throw "Unknown root $root"
    }
    $target = Join-Path (Join-Path $PSScriptRoot $root) 'versions.tf'
    if ($Write) {
        Copy-Item -LiteralPath $template -Destination $target
    }
    if ((Get-FileHash -LiteralPath $target).Hash -ne $expected) {
        throw "Version mismatch in $root"
    }
}

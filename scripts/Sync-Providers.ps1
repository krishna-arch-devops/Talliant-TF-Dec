[CmdletBinding()]
param([switch]$Write)

$ErrorActionPreference = 'Stop'
$repository = Split-Path -Parent $PSScriptRoot
$roots = Get-Content -LiteralPath (Join-Path $repository 'roots.json') -Raw | ConvertFrom-Json
$provider = Get-Content -LiteralPath (Join-Path $repository 'providers.tf.template') -Raw
$versions = Get-Content -LiteralPath (Join-Path $repository 'versions.tf.template') -Raw
$utf8 = [System.Text.UTF8Encoding]::new($false)
$differences = @()

foreach ($root in $roots) {
    if ($root -notmatch '^(environments/(dev|qa|prod)/(ap-south-1|us-east-1)|shared/((ap-south-1|us-east-1)/(network|ecr|platform)|global/(identity|dns-edge)))$') {
        throw "Unknown root $root"
    }
    # Both global roots use the existing US East provider.
    $region = if ($root.StartsWith('shared/global/')) { 'us-east-1' }
              elseif ($root.StartsWith('shared/')) { $root.Split('/')[1] }
              else { $root.Split('/')[2] }

    $files = @{
        'providers.tf' = $provider.Replace('__AWS_REGION__', $region)
        'versions.tf'  = $versions
    }
    foreach ($file in $files.Keys) {
        $target = Join-Path (Join-Path $repository $root) $file
        $expected = $files[$file].Replace("`r`n", "`n")
        if ((Test-Path -LiteralPath $target) -and
            [IO.File]::ReadAllText($target).Replace("`r`n", "`n") -ceq $expected) {
            continue
        }
        if ($Write) {
            [IO.File]::WriteAllText($target, $expected, $utf8)
        } else {
            $differences += "$root/$file"
        }
    }
}
if ($differences.Count) {
    throw "Template differences in $($differences -join ', ')"
}
Write-Output "Verified providers and versions for $($roots.Count) Terraform roots."

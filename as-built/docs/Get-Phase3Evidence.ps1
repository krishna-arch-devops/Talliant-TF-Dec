# Preview is local. Collection uses the selected read-only AWS CLI v2 profile.
[CmdletBinding()]
param(
    [ValidateSet('task','schedule','build','action','target','grant')]
    [string[]]$Kind,
    [string]$Profile,
    [switch]$Collect
)
$ErrorActionPreference = 'Stop'
$targets = Import-Csv -LiteralPath (Join-Path $PSScriptRoot 'phase3-evidence-targets.csv')
if ($Kind) { $targets = $targets | Where-Object { $_.kind -in $Kind } }

function Get-ActionProjection([string]$Detail) {
    $parts = @()
    foreach ($item in $Detail.Split(';')) {
        $pair, $fields = $item.Split('|')
        $stage, $action = $pair.Split('/')
        if ($stage -notmatch '^[\w. -]+$' -or $action -notmatch '^[\w. -]+$') { throw 'Invalid action selector' }
        $selected = foreach ($field in $fields.Split(',').Trim()) {
            if ($field -eq 'BuildspecOverride') {
                'overridePresent:configuration.BuildspecOverride != `null`'
            } elseif ($field -cin @('FullRepositoryId','DetectChanges','OutputArtifactFormat','NotificationArn','BatchEnabled','ServiceRoleArnOverride')) {
                "${field}:configuration.$field"
            } else { throw 'Unapproved action field' }
        }
        $parts += "selection$($parts.Count):pipeline.stages[?name=='$stage'].actions[] | [?name=='$action'].{$($selected -join ',')}"
    }
    return '{version:pipeline.version,' + ($parts -join ',') + '}'
}

function New-ReadRequest($Row) {
    $name = $Row.target
    if ($Row.region -notin @('ap-south-1','us-east-1') -or $name -notmatch '^[a-zA-Z0-9_][a-zA-Z0-9._:/-]*$') { throw 'Invalid manifest entry' }
    switch ($Row.kind) {
        'task' {
            $arguments = @('ecs','describe-task-definition','--task-definition',$name)
            $query = 'taskDefinition.containerDefinitions[].{name:name,fields:keys(@),commandPresent:command != `null`,entryPointPresent:entryPoint != `null`,versionConsistency:versionConsistency,volumesFrom:volumesFrom,interactive:interactive,pseudoTerminal:pseudoTerminal,disableNetworking:disableNetworking,portRanges:portMappings[].containerPortRange,logOptionNames:keys(not_null(logConfiguration.options, `{}`))}'
        }
        'schedule' {
            if ($Row.qualifier -ne 'default') { throw 'Unexpected schedule group' }
            $arguments = @('scheduler','get-schedule','--group-name',$Row.qualifier,'--name',$name)
            $query = '{modified:LastModificationDate,inputPresent:Target.Input != `null`}'
        }
        'build' {
            $arguments = @('codebuild','batch-get-projects','--names',$name)
            $query = 'projects[].{modified:lastModified,overridePresent:source.buildspec != `null`,empty:!(source.buildspec)}'
        }
        'action' {
            $arguments = @('codepipeline','get-pipeline','--name',$name)
            $query = Get-ActionProjection $Row.detail
        }
        'target' {
            if ($Row.qualifier -ne 'default' -or $Row.detail -notmatch '^[\w.-]+$') { throw 'Invalid target selector' }
            $arguments = @('events','list-targets-by-rule','--rule',$name,'--event-bus-name',$Row.qualifier)
            $query = "Targets[?Id=='$($Row.detail)']." + '{input:Input != `null`,path:InputPath != `null`,transform:InputTransformer != `null`}'
        }
        'grant' {
            $arguments = @('lambda','get-policy','--function-name',$name)
            $query = 'RevisionId'
        }
        default { throw 'Unknown evidence kind' }
    }
    [pscustomobject]@{Kind=$Row.kind; Region=$Row.region; Target=$name; Arguments=$arguments; Query=$query; Expected=$Row.qualifier; PriorRevision=$Row.detail}
}

$requests = @($targets | ForEach-Object { New-ReadRequest $_ })
if (!$Collect) {
    $requests | Select-Object Kind,Region,Target,Arguments,Query
    return
}
if (!$Profile) { throw 'Specify a read-only profile with -Profile.' }
$common = @('--profile',$Profile,'--no-cli-pager','--no-cli-auto-prompt','--output','json')
$account = & aws.exe sts get-caller-identity --region us-east-1 --query Account @common 2>$null
if ($LASTEXITCODE -ne 0 -or ($account | ConvertFrom-Json) -ne '747901701678') { throw 'Check profile and account.' }
foreach ($request in $requests) {
    $parameters = $request.Arguments
    $raw = & aws.exe @parameters --region $request.Region --query $request.Query @common 2>$null
    if ($LASTEXITCODE -ne 0) { throw "Read failed for $($request.Kind) $($request.Target)" }
    $data = ($raw -join "`n") | ConvertFrom-Json
    if ($null -eq $data) { throw "No matching evidence for $($request.Target)" }
    if ($request.Kind -eq 'action' -and [string]$data.version -ne $request.Expected) {
        $data = @{VersionMismatch=$true; ObservedVersion=$data.version}
    }
    if ($request.Kind -eq 'grant') { $data = @{MatchesPriorPolicy=($data -ceq $request.PriorRevision)} }
    [pscustomobject]@{Kind=$request.Kind; Region=$request.Region; Target=$request.Target; Evidence=$data}
}

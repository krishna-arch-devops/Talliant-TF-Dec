# Configuration completeness

## Why 1,557 addresses exceeded 1,377 proposed managed rows

Each address is unique within a root. The proposal retained blocked declarations for review. [Address reconciliation](phase3-address-reconciliation.csv) lists all 180 original exceptions, including their before and after input counts. Use the pair of root and Terraform address for joins.

| Disposition | Phase 2 | Phase 3 |
|---|---:|---:|
| Proposed Terraform management | 1,377 | 1,382 |
| Unresolved with open inputs | 158 | 151 |
| Unresolved with ownership or dependency review only | 22 | 24 |
| Total declarations | 1,557 | 1,557 |

Five schedules moved to proposed management. Two Redis definitions moved to release-owner review. Another 42 unresolved inventory rows have no Terraform address. The [coverage register](resource-coverage.csv) also tracks 84 AWS service-managed and 351 externally managed records. The [import mapping](proposed-imports.csv) is a review list. Only the proposed ownership changed. No import IDs were tested against AWS or state.

## Inputs

[Input reconciliation](input-reconciliation.csv) preserves the original reference for every Phase 3 item in phase2_reference. [Unresolved inputs](unresolved-inputs.csv) lists the 296 still open and one deferred. Classifications identify the first required source. Some items need subsequent review.

| Primary source | Count | Treatment |
|---|---:|---|
| Existing evidence | 7 | Recovered five absent Scheduler payloads and two immutable Redis revisions in us-east-1. |
| Additional read-only AWS evidence | 150 | 34 ECS definitions, 52 buildspec selections, 63 pipeline action maps and one schedule. |
| Application repository or release store | 16 | Original Lambda packages must match deployment hashes. |
| Secure references | 98 | 75 build credential bindings, 14 Lambda environment maps and nine ECS environment maps. |
| External decision | 33 | 28 build destination values, four approval messages and one elapsed QA schedule targeting Dev. |

The two additional Redis references outside the original 494 remain open. Identical names across regions or revisions do not establish identity. For recovered ECS templates, supply the sensitive ecs_environment map keyed by family:revision. Keep credentials out of Git. Existing task secret references remain unchanged. For the remaining 34 revisions, containers/expected.json checks image, environment names and secret references against the captured metadata. Missing command details or opaque runtime values require the approved release source.

## Targeted evidence

[Get-Phase3Evidence.ps1](Get-Phase3Evidence.ps1) reads the [target manifest](phase3-evidence-targets.csv). On a host permitted to run reviewed scripts, preview from as-built with the first command. The second command is for a separately authorized operator with AWS CLI v2 and a read-only profile.

```powershell
.\docs\Get-Phase3Evidence.ps1 | Format-List
.\docs\Get-Phase3Evidence.ps1 -Collect -Profile $ReadOnlyProfile -Kind action,build | ConvertTo-Json -Depth 10
```

Other selectors are task, schedule, grant and target. Omitting Kind selects all 134 requests. One pipeline request may cover multiple action maps. The collector also compares four Lambda policy revision IDs and checks input modes on four EventBridge targets. Earlier grants and target settings are historical corroboration. Confirm cross-environment routing with owners before adoption.

The CLI filters responses on the client. Use an approved environment without debug logging or CLI history. No secret-value API, function configuration download, raw payload, buildspec body or task environment value is requested for output. The account check precedes collection. Version mismatches are flagged and pipeline settings discarded. Current evidence may differ from December. Review timestamps and revisions before using it. Obtain inline content from owners through approved channels. A matched policy revision does not settle ownership.

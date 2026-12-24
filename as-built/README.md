# Talliant AWS Terraform

The December 2026 configuration has [14 independent roots](docs/roots.json). Each root declares its own provider, region, allowed account and lock file. The September implementation is separate.

| Directory | Responsibility |
| --- | --- |
| `environments/{dev,qa,prod}/{ap-south-1,us-east-1}` | Six workload roots. US Prod also owns its VPC. |
| `shared/{ap-south-1,us-east-1}/network` | Mumbai networking and the US network shared by Dev and QA. |
| `shared/{ap-south-1,us-east-1}/ecr` | Regional repositories and repository policies. |
| `shared/{ap-south-1,us-east-1}/platform` | Shared data services, workload dependencies and alerts. |
| `shared/global/{identity,dns-edge}` | Separate IAM and DNS roots. |
| `modules` | Reusable resource definitions. Root maps use stable keys that form part of Terraform addresses. |

## Configuration

Start with the root's `terraform.tfvars.example` and `variables.tf`. The example lists only that root's inputs. Commented entries identify the required keys and value formats. Leave `adoption_approved` false for source review. Module input validation enforces the gate. Resources retain `prevent_destroy`.

Supply reviewed inputs through a secure channel. Keep real variable files, credentials and Lambda packages out of Git. Terraform can persist sensitive values in future state. Use an explicit null only for a confirmed default CodeBuild buildspec or an absent Scheduler payload. Lambda ZIPs must match their recorded SHA-256 digests.

For ECS, `containers/expected.json` records the expected names, images, environment names and secret references for externally supplied definitions. Other task revisions use local JSON files. Nine of those require the environment bindings listed in the root template. See [open inputs](docs/unresolved-inputs.csv) and [input reconciliation](docs/input-reconciliation.csv).

## Dependencies and versions

Within a root, use resource keys for local parents and module outputs for dependencies between services. External resources and other roots retain their recorded IDs. No remote state lookup is required. Keep environment ownership intact when changing keys.

- [Platform versions](platform-versions.json) selects the observed Lambda runtimes, Fargate platform settings, CodeBuild images, MySQL and Redis versions. Fargate `current` preserves the literal AWS `LATEST` setting. Review supported N-1 releases separately from the as-built configuration.
- [Version template](versions.tf.template) controls Terraform and the AWS provider. [Sync-Versions.ps1](Sync-Versions.ps1) checks all copies. Its `-Write` option synchronizes the root files. Review lock checksums with any provider change.
- [Service ownership](docs/service-ownership.csv) identifies pipeline and capacity controllers. ECS ignores changes to task revision and desired count. Terraform describes scaling bounds, policies and schedule definitions.

## Local checks

From this directory, with the pinned provider and modules already installed, run the following in PowerShell.

```powershell
terraform fmt -check -recursive
if ($LASTEXITCODE -ne 0) { throw 'Formatting check failed' }
$roots = Get-Content -Raw -LiteralPath docs/roots.json | ConvertFrom-Json
foreach ($root in $roots) {
    terraform "-chdir=$root" validate
    if ($LASTEXITCODE -ne 0) { throw "Validation failed in $root" }
}
```

## Operational references

[Resource coverage](docs/resource-coverage.csv) records intended ownership and original evidence paths. [Address reconciliation](docs/phase3.md) explains the difference between declarations and proposed management. [Import candidates](docs/proposed-imports.csv) include unresolved entries. Static validation cannot establish live parity, ownership, permissions or import compatibility.

Before adoption, review the 11 unmatched pipeline destinations, eight desired counts below minimum, cross-environment S3 notifications, Lambda permissions and EventBridge transformations. Confirm DNS delegation and the Dev-named target group attached to the QA load balancer. See [security follow-up](docs/hardening.md).

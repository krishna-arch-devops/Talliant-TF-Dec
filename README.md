# Talliant AWS infrastructure

This repository describes the December 2026 AWS configuration in 14 independent Terraform roots. Start with the [root list](as-built/docs/roots.json) and the [configuration guide](as-built/README.md). Run Terraform from a specific root or use `-chdir` as shown below.

## Repository structure

| Path under `as-built/` | Contents |
| --- | --- |
| `environments/{dev,qa,prod}/{ap-south-1,us-east-1}/` | Six workload roots. US Prod owns its VPC. |
| `shared/{ap-south-1,us-east-1}/{network,ecr,platform}/` | Six regional roots for networking, repositories and shared services. Dev and QA share the US network. |
| `shared/global/{identity,dns-edge}/` | Two global roots for IAM and DNS. |
| `modules/` | Reusable resource definitions with typed inputs. |
| `docs/` | Configuration gaps, resource ownership, import candidates and [future security work](as-built/docs/hardening.md). |

The [identity root](as-built/shared/global/identity/iam.tf) maps stable Terraform keys to managed, inline and trust policy JSON documents. Short filenames use `aps1` for Mumbai and `use1` for N. Virginia. A filename is independent of the AWS policy name and Terraform address.

## Prerequisites

- Terraform CLI `>= 1.10, < 2.0`. These checks passed with 1.14.3 on Windows.
- The pinned `hashicorp/aws` provider 6.75.0, available through the registry or an approved local mirror. Keep each root's `.terraform.lock.hcl`.
- PowerShell for the commands below. Static validation requires no AWS credentials, application packages or secret values.

The [account configuration](as-built/account.json) supplies the provider allowlist and same-account ARN components. Treat it as the identity of the captured environment. Changing it would redirect references. External account IDs, existing resource names, policy documents and historical inventory IDs remain literal. The [version template](as-built/versions.tf.template) and [platform settings](as-built/platform-versions.json) control version selection.

## Local validation

From the repository root, run the following commands. They check formatting, install local modules and the locked provider with backend initialization disabled, and validate each root. They stop on the first failure.

```powershell
terraform fmt -check -recursive as-built
if ($LASTEXITCODE -ne 0) { throw 'Formatting check failed' }

$roots = Get-Content -Raw -LiteralPath ./as-built/docs/roots.json | ConvertFrom-Json
foreach ($root in $roots) {
    $dir = Join-Path ./as-built $root
    terraform "-chdir=$dir" init -backend=false -input=false -lockfile=readonly
    if ($LASTEXITCODE -ne 0) { throw "Initialization failed in $root" }
    terraform "-chdir=$dir" validate
    if ($LASTEXITCODE -ne 0) { throw "Validation failed in $root" }
}
```

Keep `adoption_approved` false during review. Each root has a `terraform.tfvars.example` describing its input keys. Consult the [unresolved inputs](as-built/docs/unresolved-inputs.csv) before supplying configuration. Keep real variable files and credentials outside Git. Successful validation does not verify live AWS settings, state ownership or deployment readiness.

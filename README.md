# Talliant AWS infrastructure

This repository describes the December 2026 configuration in **14 independent Terraform roots**. Choose a workload or shared service in [roots.json](roots.json). Run Terraform in that directory. The repository top level holds shared configuration.

## Where to work

```text
environments/
  dev/          ap-south-1/   us-east-1/
  qa/           ap-south-1/   us-east-1/
  prod/         ap-south-1/   us-east-1/
shared/
  ap-south-1/   network/      ecr/       platform/
  us-east-1/    network/      ecr/       platform/
  global/       identity/     dns-edge/
modules/        Reusable Terraform resource definitions
scripts/        Local configuration checks
```

| Change | Start here |
| --- | --- |
| Workload configuration | [Dev](environments/dev/), [QA](environments/qa/) or [Prod](environments/prod/), then the region and service file |
| Networking | [Mumbai](shared/ap-south-1/network/), [US Dev and QA](shared/us-east-1/network/) or [US Prod](environments/prod/us-east-1/networking.tf) |
| Regional ECR and platform services | [Mumbai](shared/ap-south-1/) or [N. Virginia](shared/us-east-1/) |
| IAM and DNS | [Identity](shared/global/identity/) or [DNS and edge](shared/global/dns-edge/) |
| Common resource behavior | [Modules](modules/) |

Each root uses local module paths. Map keys form part of resource addresses. In IAM policy filenames, `aps1` means Mumbai and `use1` means N. Virginia. Filenames are independent of AWS resource names.

## Providers and versions

[providers.tf.template](providers.tf.template) defines the account guard and AWS provider. [versions.tf.template](versions.tf.template) pins Terraform and the AWS provider. Each root includes ready-to-use copies because Terraform loads provider configurations from the selected root. Regional roots use their directory's region. Both global roots use `us-east-1`.

- [account.json](account.json) supplies the allowed account and same-account ARN components. Changing it redirects references. External accounts and policy documents retain their captured values.
- [platform-versions.json](platform-versions.json) holds Lambda runtimes, Fargate versions, CodeBuild images and database engine versions.
- [Sync-Providers.ps1](scripts/Sync-Providers.ps1) checks the root files against the templates. After editing a template, run `./scripts/Sync-Providers.ps1 -Write` from the repository top level and review the changes. Keep each root's provider lock file under version control.

## Local validation

Use Terraform CLI 1.10 or later within the 1.x series, PowerShell and access to the locked AWS provider 6.75.0 through the registry or a local mirror. Validation requires no AWS credentials or application secrets.

From the repository top level, run the following checks. For an already initialized checkout, the two initialization lines can be omitted.

```powershell
./scripts/Sync-Providers.ps1
terraform fmt -check -recursive
if ($LASTEXITCODE -ne 0) { throw 'Formatting check failed' }

$roots = Get-Content -Raw -LiteralPath ./roots.json | ConvertFrom-Json
foreach ($root in $roots) {
    terraform "-chdir=$root" init -backend=false -input=false -lockfile=readonly
    if ($LASTEXITCODE -ne 0) { throw "Initialization failed in $root" }
    terraform "-chdir=$root" validate
    if ($LASTEXITCODE -ne 0) { throw "Validation failed in $root" }
}
```

## Inputs and ownership

Keep `adoption_approved` false during review. See each root's `variables.tf` and `terraform.tfvars.example` for required input names and formats. Store credentials, actual variable files and Lambda packages outside Git. The Lambda ZIP hash must match the recorded deployment. For externally supplied ECS definitions, `containers/expected.json` describes the required names, images and secret references.

Release automation controls ECS revisions. Scaling controllers and operations schedules own the desired count. Static validation cannot verify live configuration, ownership, permissions or deployment readiness.

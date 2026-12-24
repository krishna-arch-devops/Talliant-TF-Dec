# Security remediation backlog

These observations come from the repository. Live exposure and effective permissions have not been verified. Each change requires separate review and approval.

## Prioritize access and environment boundaries

| Source finding | Future work |
| --- | --- |
| [IAM role attachments](../shared/global/identity/iam.tf) include three grants of the AWS-managed AdministratorAccess policy. | Confirm the release paths that use these roles. Review trust and PassRole grants, test narrower policies and retain a rollback path. |
| Seven ingress rules permit port 6379 from a catch-all CIDR across the Mumbai Dev, QA, Prod and shared roots and US Prod. See [Mumbai Prod](../environments/prod/ap-south-1/security_groups.tf) and [US Prod](../environments/prod/us-east-1/security_groups.tf). | Check actual attachment, routing and reachability. Identify Redis clients and test security-group or subnet restrictions. A rule alone does not prove internet reachability. |
| [Dev S3 notifications](../environments/dev/us-east-1/storage.tf) include a Prod function. A [production-named bucket](../shared/us-east-1/platform/storage.tf) invokes Dev. | Confirm each destination with data owners. Review source-account and bucket conditions on invoke grants before changing any route. Verify the four ECS EventBridge targets and their publish roles. |

## Schedule resilience and operational reviews

- The [Mumbai database](../shared/ap-south-1/platform/data_services.tf) is single-AZ with deletion protection disabled. Test restore procedures and agree on recovery objectives before considering database changes.
- Review network ACLs, transit gateway attachments, ALB listener policies and certificates with the network owners.
- Verify key administrators, encrypted state access and secret delivery. Keep packages, secret values and private certificate material outside the repository.
- Coordinate runtime upgrades with a rollback window. Confirm ownership before retiring elapsed test schedules or stale alarms.

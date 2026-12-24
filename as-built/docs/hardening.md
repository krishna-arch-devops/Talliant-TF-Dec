# Security changes for separate approval

- Review broad IAM attachments, pass-role rights and pipeline trust against the actual release paths. Preserve working grants until tested with service owners.
- Trace the S3 invocations across environments before restricting bucket policies and Lambda source permissions. Verify the four new ECS event targets and their publish roles.
- Review public ingress, default network ACLs, transit gateway attachments, Redis reachability, and ALB listener and certificate policies by environment.
- Verify key administrators, backup recovery, encrypted state access and secret delivery before adoption. Keep package files, secret values and private certificate material outside the repository.
- Coordinate supported runtime and engine upgrades with a rollback window. Retire elapsed test schedules and stale alarms only after owner confirmation.

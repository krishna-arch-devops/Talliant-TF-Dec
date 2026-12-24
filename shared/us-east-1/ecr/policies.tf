locals {
  repository_policies = {
    "talliant-profile" = file("${path.module}/policies/talliant_profile-repository-policy.json")
  }
  lifecycle_policies = {
    "candidate-portal-dev" = file("${path.module}/policies/candidate_portal_dev-lifecycle-policy.json")
  }
}

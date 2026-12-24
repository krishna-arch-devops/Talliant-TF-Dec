output "repository_names" {
  description = "Names of repositories modeled in this regional stack."
  value       = module.ecr.repository_names
}

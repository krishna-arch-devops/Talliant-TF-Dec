output "repository_names" {
  description = "Repository names indexed by the unchanged AWS repository name."
  value       = { for name, repository in aws_ecr_repository.this : name => repository.name }
}

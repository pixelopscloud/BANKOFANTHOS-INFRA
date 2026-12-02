output "repository_urls" {
  value = module.ecr.repository_urls
}

output "app_ci_role_arn" {
  value = module.github_oidc.role_arn
}

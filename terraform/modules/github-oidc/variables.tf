variable "github_org" {
  type = string
}

variable "app_repo" {
  type = string
}

variable "ecr_repository_arns" {
  type = list(string)
}

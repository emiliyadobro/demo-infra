variable "repo_owner" {
  type        = string
  description = "GitHub account that owns these repos"
}

locals {
  repo_names = ["demo-infra", "demo-app", "demo-gitops"]
}
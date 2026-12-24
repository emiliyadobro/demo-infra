variable "repo_owner" {
  type        = string
  description = "GitHub account that owns these repos"
}

locals {
  repo_names = ["demo-infra", "demo-app", "demo-gitops"]

  # Checks that must pass before merging to main. Names must match what GitHub
  # shows on the PR. Only list a repo here once its workflow reports them.
  required_checks = {
    "demo-infra" = ["lint", "validate", "scan"]
    "demo-app"   = ["build", "checks / test", "checks / lint", "checks / scan"]
  }
}

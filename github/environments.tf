# Deploy targets for demo-app's deploy.yml.

data "github_user" "reviewer" {
  username = var.repo_owner
}

resource "github_repository_environment" "staging" {
  repository  = github_repository.demo_app.name
  environment = "staging"

  deployment_branch_policy {
    protected_branches     = true
    custom_branch_policies = false
  }
}

resource "github_repository_environment" "production" {
  repository  = github_repository.demo_app.name
  environment = "production"

  # Solo lab: you approve your own deploys. On a team, set this to true.
  prevent_self_review = false
  can_admins_bypass   = false

  reviewers {
    users = [data.github_user.reviewer.id]
  }

  # Only branches with a protection rule (here: main) can deploy.
  deployment_branch_policy {
    protected_branches     = true
    custom_branch_policies = false
  }
}

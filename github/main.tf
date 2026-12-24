import {
  to = github_repository.demo_infra
  id = "demo-infra"
}

resource "github_repository" "demo_infra" {
  name               = "demo-infra"
  visibility         = "public"
  description        = "Terraform: builds the kind cluster + bootstraps Argo CD"
  has_issues         = true
  has_projects       = true
  archive_on_destroy = true

  security_and_analysis {
    secret_scanning {
      status = "enabled"
    }
    secret_scanning_push_protection {
      status = "enabled"
    }
  }


  lifecycle {
    prevent_destroy = true
  }
}

resource "github_repository" "demo_app" {
  name               = "demo-app"
  visibility         = "public"
  description        = "Demo service + its CI"
  archive_on_destroy = true

  security_and_analysis {
    secret_scanning {
      status = "enabled"
    }
    secret_scanning_push_protection {
      status = "enabled"
    }
  }


  lifecycle {
    prevent_destroy = true
  }
}

resource "github_repository" "demo_gitops" {
  name               = "demo-gitops"
  visibility         = "public"
  description        = "What Argo CD deploys; Kargo writes image tags here"
  archive_on_destroy = true

  security_and_analysis {
    secret_scanning {
      status = "enabled"
    }
    secret_scanning_push_protection {
      status = "enabled"
    }
  }


  lifecycle {
    prevent_destroy = true
  }
}

resource "github_branch_protection" "main" {
  for_each = toset(local.repo_names)

  repository_id = each.key
  pattern       = "main"

  required_status_checks {
    strict   = true
    contexts = lookup(local.required_checks, each.key, [])
  }
}

# Dependabot alerts: GitHub warns when a dependency has a known vulnerability.
resource "github_repository_vulnerability_alerts" "this" {
  for_each = toset(local.repo_names)

  repository = each.key
  enabled    = true

  depends_on = [
    github_repository.demo_infra,
    github_repository.demo_app,
    github_repository.demo_gitops,
  ]
}

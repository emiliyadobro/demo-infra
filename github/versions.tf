terraform {
  required_version = ">= 1.17"

  backend "pg" {
    schema_name = "terraform_remote_state_github"
  }

  required_providers {
    github = {
      source  = "integrations/github"
      version = "~> 6.0"
    }
  }
}

provider "github" {
  owner = var.repo_owner
}
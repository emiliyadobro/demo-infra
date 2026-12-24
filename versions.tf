terraform {
  required_version = ">= 1.17"

  backend "pg" {}

  required_providers {
    kind = {
      source  = "tehcyx/kind"
      version = "~> 0.9"
    }

    helm = {
      source  = "hashicorp/helm"
      version = "~> 3.0"
    }
  }
}

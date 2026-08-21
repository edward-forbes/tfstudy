terraform {
  backend "local" {
    path = "../../state/core.tfstate"
  }
}

module "vpc" {
  source = "../../modules/vpc"

  project = var.project
}
module "ecr" {
  source  = "../../modules/ecr"
  project = var.project

  repositories = [
    "frontend", "userservice", "contacts",
    "balancereader", "ledgerwriter", "transactionhistory",
    "accounts-db", "ledger-db", "loadgenerator",
  ]
}

module "github_oidc" {
  source              = "../../modules/github-oidc"
  github_org          = "pixelopscloud"
  app_repo            = "BANKOFANTHOS"
  github_org_id       = "233055754"
  app_repo_id         = "1478188440"
  ecr_repository_arns = module.ecr.repository_arns
}

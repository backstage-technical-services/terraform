module "ecr_repository" {
  source = "../../modules/ecr-repository"

  for_each = toset([
    "asset-database",
    "keycloak",
    "website-v4",
  ])
  component = each.key
}

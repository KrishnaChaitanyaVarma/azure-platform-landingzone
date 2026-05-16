module "rg" {
  source   = "../../modules/resource-groups"
  name     = "rg-platform-dev"
  location = "Central India"
}

module "policies" {
  source = "../../modules/policies"
}
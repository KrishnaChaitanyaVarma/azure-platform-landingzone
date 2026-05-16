module "policies" {
  source = "../../modules/policies"
}

module "rg" {
  source   = "../../modules/resource-groups"
  name     = "rg-platform-dev2"
  location = "Central India"

  depends_on = [module.policies]
}
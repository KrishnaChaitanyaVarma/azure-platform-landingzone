module "finops" {
  source = "../../modules/finops"
}

module "policies" {
  source = "../../modules/policies"
}

module "rg" {
  source   = "../../modules/resource-groups"
  name     = "rg-platform-dev"
  location = "Central India"

  environment = "Dev"
  owner        = "Chaitanya"
  costcenter   = "IT"

  depends_on = [module.policies]
}

module "locks" {
  source = "../../modules/locks"

  resource_group_id = module.rg.resource_group_id

  depends_on = [module.rg]
}

module "rbac" {
  source = "../../modules/rbac"

  depends_on = [module.rg]
}

module "networking" {
  source = "../../modules/networking"

  location = "Central India"

  depends_on = [module.rg]
}
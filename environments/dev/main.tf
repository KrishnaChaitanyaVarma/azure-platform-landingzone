module "policies" {
  source = "../../modules/policies"
}

module "management_groups" {
  source = "../../modules/management-groups"
}

module "finops" {
  source = "../../modules/finops"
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
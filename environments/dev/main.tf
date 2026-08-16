module "finops" {
  source = "../../modules/finops"
  budget_contact_email = var.budget_contact_email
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

  management_group_name = "dev-mg"

  principal_id = "4b62d1e3-0eb3-48d6-b7dd-c8be504e7275"

  depends_on = [module.rg]
}

module "networking" {
  source = "../../modules/networking"

  location = "Central India"

  depends_on = [module.rg]
}

module "monitoring" {
  source = "../../modules/monitoring"

  location = "Central India"

  depends_on = [module.rg]
}

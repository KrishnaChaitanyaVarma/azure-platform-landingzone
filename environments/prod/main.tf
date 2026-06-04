module "rg" {
  source   = "../../modules/resource-groups"
  name     = "rg-platform-prod"
  location = "Central India"

  environment = "Prod"
  owner       = "Chaitanya"
  costcenter  = "IT"
}

module "locks" {
  source = "../../modules/locks"

  resource_group_id = module.rg.resource_group_id

  depends_on = [module.rg]
}

module "rbac" {
  source = "../../modules/rbac"

  management_group_name = "prod-mg"

  principal_id = "4b62d1e3-0eb3-48d6-b7dd-c8be504e7275"

  depends_on = [module.rg]
}
module "locks" {
  source = "../../modules/locks"
}
module "rbac" {
  source = "../../modules/rbac"
}
module "finops" {
  source = "../../modules/finops"
}
module "policies" {
  source = "../../modules/policies"
}
module "management_groups" {
  source = "../../modules/management-groups"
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

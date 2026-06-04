module "rg" {
  source   = "../../modules/resource-groups"
  name     = "rg-platform-prod"
  location = "Central India"

  environment = "Prod"
  owner       = "Chaitanya"
  costcenter  = "IT"
}


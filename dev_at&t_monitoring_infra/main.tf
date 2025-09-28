module "rg-att-dev" {
  source        = "../modules/resource_group"
  rg_name       = "rg-att-dev"
  location_name = "centralindia"
}

module "rg-att-prod" {
  source        = "../modules/resource_group"
  rg_name       = "rg-att-prod"
  location_name = "centralus"
}

module "log_analytics_workspace_dev" {
  depends_on   = [module.rg-att-dev]
  source       = "../modules/log_analytics_workspace"
  law_name     = "att-dev-workspace"
  law_location = "centralindia"
  law_rg_name  = "rg-att-dev"
}

module "log_analytics_workspace_prod" {
  depends_on   = [module.rg-att-prod]
  source       = "../modules/log_analytics_workspace"
  law_name     = "att-prod-workspace"
  law_location = "centralus"
  law_rg_name  = "rg-att-prod"
}
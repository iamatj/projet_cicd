terraform {
  required_version = ">= 1.9.5"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.100"
    }
  }

  backend "azurerm" {}
}

provider "azurerm" {
  features {}
}

module "rg" {
  source   = "./modules/resource_group"
  name     = var.resource_group_name
  location = var.location
}

module "plan" {
  source                = "./modules/service_plan"
  name                  = "${var.app_name}-plan"
  resource_group_name   = module.rg.name
  location              = var.location
  os_type               = "Linux"
  sku_name              = "B1"
}

module "app" {
  source                = "./modules/linux_web_app"
  name                  = var.app_name
  resource_group_name   = module.rg.name
  location              = var.location
  service_plan_id       = module.plan.id
  node_version          = "20-lts"
  app_command_line      = "pm2 serve /home/site/wwwroot --no-daemon --spa"
}

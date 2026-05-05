terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
    azuread = {
      source  = "hashicorp/azuread"
      version = "~> 2.0"
    }
  }

  backend "azurerm" {}
}

provider "azurerm" {
  features {}
}

provider "azuread" {}

resource "azuread_user" "test" {
  user_principal_name = var.user_principal_name
  display_name        = var.user_principal_display_name
  password            = var.user_principal_password
  force_password_change = true
}

resource "azurerm_resource_group" "main" {
    name = var.resource_group_name
    location = var.location
}

resource "azurerm_role_assignment" "reader" {
  scope                = azurerm_resource_group.main.id
  role_definition_name = "Reader"
  principal_id         = azuread_group.readers.object_id
}

resource "azuread_group" "readers" {
    display_name = var.entra_id_group_name
    security_enabled = true
}

resource "azuread_group_member" "test" {
  group_object_id  = azuread_group.readers.object_id
  member_object_id = azuread_user.test.object_id
}
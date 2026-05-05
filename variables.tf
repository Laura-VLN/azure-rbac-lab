variable "resource_group_name" {
    description = "Nom du resource group"
    type = string
    default = "rg-rbac-lab"
}

variable "location" {
  description = "Localisation du resource group"
  type        = string
  default     = "westus"
}

variable "user_principal_name" {
    description = "Nom du user principal"
    type = string
    default = "test-rbac@lauravilainprogmail.onmicrosoft.com"
}

variable "user_principal_display_name" {
    description = "Display name du user principal"
    type = string
    default = "Test RBAC"
}

variable "user_principal_password" {
    description = "Mdp de l'utilisateur principal"
    type = string
    sensitive = true
}

variable "entra_id_group_name" {
    description = "Nom du groupe EntraID"
    type = string
    default = "grp-readers"
}
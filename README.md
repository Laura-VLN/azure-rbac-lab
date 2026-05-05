# Azure RBAC and Identity Management with Terraform

## Description
This project provisions Azure RBAC using Terraform — it creates an Entra ID user, assigns them to a security-enabled group, and grants the group a Reader role scoped to a dedicated resource group.

## Architecture
- **Resource Group** `rg-rbac-lab` → scoped target for the Reader role assignment
- **Entra ID User** `test-rbac` → test user, force password change on first login
- **Entra ID Group** `grp-readers` → security-enabled group, receives the role assignment
- **Group Membership** → user assigned to the group
- **RBAC Role Assignment** → Reader role assigned to the group (not the user directly — best practice)

## Prerequisites
- Azure CLI
- Terraform v1.14+
- An Azure subscription with Entra ID access
- Azure Storage Account configured for remote backend (see `backend.conf`)

## Usage
```bash
terraform init -backend-config=backend.conf
terraform plan
terraform apply
```

## What I learned
- How to manage Azure identities and permissions using Terraform 
  with two separate providers: azurerm and azuread
- Why role assignments should target groups rather than individual 
  users — easier to manage at scale and faster to revoke in case 
  of incident
- The principle of least privilege — assigning Reader instead of 
  Contributor because the user only needs read access, not write access
- How to handle sensitive variables in Terraform using sensitive = true 
  and keeping values out of version control with .tfvars and backend.conf

## Author
Laura
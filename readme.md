This repo stores the FHC terraform code. This is not current prod code but a test.

Note: the .tfstate files are not included in the repository. If this code is used, obtain the .tfstate files and convert the code to use a back-end and migrate the state file.

Example: 
terraform {
  backend "azurerm" {
    resource_group_name  = "rg-tfstate"
    storage_account_name = "sttfstateprod01"
    container_name       = "tfstate"
    key                  = "alz-prod.tfstate"
  }
}

Running terraform init -migrate-state will:
Read your current local terraform.tfstate
Upload it to the Azure Storage container
Reconfigure the workspace to use Azure Storage
Leave your deployed resources untouched
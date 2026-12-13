# State of this folder, in the foundation's storage account. Needs Storage Blob Data Contributor on the
# tfstate-pipeline container (the foundation's pipeline_admins).
terraform {
  backend "azurerm" {
    storage_account_name = "sttfptesttfe39bcbc4"
    container_name       = "tfstate-pipeline"
    key                  = "pipeline-dev.tfstate"
    use_azuread_auth     = true
  }
}

# The "dev" environment's pipeline: its Azure identities and state container, its GitHub environment and
# approvers, its settings variable and its required check. An admin applies this folder (see README.md); the
# pipeline itself never does, so it never gets rights to create identities or change approvers.
module "pipeline" {
  source = "git::https://github.com/Rivia-AI/terraform-github-pipeline.git//modules/environment-pipeline?ref=14ed8515ec32f96b6461c7cbd8f0e2524971a5e0" # feature/create-repo-from-template (test build)

  environment     = "qa"
  subscription_id = "c5ed7d89-c0e1-4daa-814f-db0c987a9578"

  github_repository = "tf-pipeline-test"
  branch            = "main"

  # The foundation's shared state storage.
  name_prefix                = "tfptest"
  state_resource_group_name  = "rg-tfptest-tfstate"
  state_storage_account_name = "sttfptesttfe39bcbc4"

  deploy_role_definition_names = ["Contributor"]

  require_approval    = true
  reviewer_users      = ["richard-augenti"]
  reviewer_teams      = []
  prevent_self_review = false
  wait_timer_minutes  = 0

  # Also deploy this environment when modules/ changes. After changing it, regenerate the pipeline file (README.md).
  deploy_on_module_changes = false
}

output "deploy_workflow" {
  description = "This environment's pipeline: .github/workflows/deploy-dev.yml."
  value       = module.pipeline.deploy_workflow
}

output "oidc_subject_prefix" {
  description = "Compare with: gh api repos/Rivia-AI/tf-pipeline-test/actions/oidc/customization/sub"
  value       = module.pipeline.oidc_subject_prefix
}

output "local_init_command" {
  description = "terraform init for ../azure, for local use."
  value       = module.pipeline.local_init_command
}

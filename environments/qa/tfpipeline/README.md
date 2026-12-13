# Pipeline: `qa`

This folder sets up the `qa` environment's pipeline by calling the `environment-pipeline` module from
terraform-github-pipeline. It creates:

- in Azure: three managed identities trusted through GitHub OIDC (PR plans, plans on `main`, approved deploys),
  their roles in subscription `1dccf4ae-be4c-4de3-890f-76235436bfe6`, and the state container `tfstate-qa`;
- in GitHub: the `qa` environment with its approvers, the `AZURE_ENV_DEV` variable the workflows
  read, and a ruleset requiring `Plan (qa)` before merging.

The pipeline itself is [`.github/workflows/deploy-qa.yml`](../../../.github/workflows/deploy-qa.yml)
(GitHub only runs workflows from `.github/workflows/`). The environment's Terraform is in [`../azure`](../azure).

## Apply

An admin applies this folder with their own credentials; the pipeline never does.

```bash
az login
export GITHUB_TOKEN="$(gh auth token)"   # admin on the repository
cd environments/qa/tfpipeline
terraform init
terraform apply
```

Commit the `.terraform.lock.hcl` that `terraform init` creates, in a pull request.

## Change it

Change `main.tf` in a pull request, apply it from the PR's branch, then merge. If you change
`deploy_on_module_changes`, also regenerate the pipeline file in the same pull request:

```bash
terraform output -raw deploy_workflow > ../../../.github/workflows/deploy-qa.yml
```

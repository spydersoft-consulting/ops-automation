resource "azuredevops_build_definition" "homelens-helm-deploy" {
  project_id = azuredevops_project.public.id
  name       = "homelens-helm-deploy"
  path       = "\\HomeLens"

  ci_trigger {
    use_yaml = true
  }

  # No pull request trigger: the pipeline writes to the cluster repository and the repository is public.

  repository {
    branch_name           = "refs/heads/main"
    service_connection_id = azuredevops_serviceendpoint_github.spydersoft-consulting-app-auth.id # Github App Connection
    repo_type             = "GitHub"
    repo_id               = "spydersoft-consulting/homelens-helm-config"
    yml_path              = ".devops/pipeline-deploy.yml"
  }
}

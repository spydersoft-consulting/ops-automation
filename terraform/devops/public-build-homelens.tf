# One build definition for the whole repo: pipeline-ci.yml builds the solution,
# the shell and the built-in plugins, runs the tests and publishes the image
# (see homelens/.devops/pipeline-ci.yml).
resource "azuredevops_build_definition" "homelens" {
  project_id = azuredevops_project.public.id
  name       = "homelens"
  path       = "\\HomeLens"

  ci_trigger {
    use_yaml = true
  }

  pull_request_trigger {
    initial_branch = "main"
    use_yaml       = true
    forks {
      enabled       = true
      share_secrets = false
    }
  }

  repository {
    branch_name           = "refs/heads/main"
    service_connection_id = azuredevops_serviceendpoint_github.spydersoft-consulting-app-auth.id # Github App Connection
    repo_type             = "GitHub"
    repo_id               = "spydersoft-consulting/homelens"
    yml_path              = ".devops/pipeline-ci.yml"
  }
}

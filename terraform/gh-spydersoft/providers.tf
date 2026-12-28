terraform {
  required_providers {
    github = {
      source = "integrations/github"
    }
    vault = {
      source = "hashicorp/vault"
    }
  }
}

provider "vault" {
  address          = "https://hcvault.mattgerega.net"
  skip_child_token = true
  auth_login {
    path = "auth/approle/login"

    parameters = {
      role_id   = var.vault_approle_role_id
      secret_id = var.vault_approle_secret_id
    }
  }
}

provider "github" {
  owner = "spydersoft-consulting"
  app_auth {
    id              = data.vault_kv_secret_v2.github-terraform-app.data["app_id"]
    installation_id = data.vault_kv_secret_v2.github-terraform-app.data["installation_id"]
    pem_file        = data.vault_kv_secret_v2.github-terraform-app.data["private_key"]
  }
}
# HomeLens (https://github.com/spydersoft-consulting/homelens). Test only until it is deployed to production.
# The role is created here; assign it to a user in the identity admin UI.
#
#   vault kv put -mount=secrets-k8 homelens/test/auth \
#     client_id=homelens-web client_secret="$(openssl rand -base64 48)"

data "vault_kv_secret_v2" "homelens_web_auth" {
  count = local.test_only

  mount = "secrets-k8"
  name  = "homelens/${var.environment}/auth"
}

resource "spydersoftidentity_role" "homelens_admin" {
  count = local.test_only

  name = "homelens.admin"
}

resource "spydersoftidentity_client" "homelens_web" {
  count = local.test_only

  client_id                              = data.vault_kv_secret_v2.homelens_web_auth[0].data["client_id"]
  client_name                            = "HomeLens"
  require_consent                        = false
  require_pkce                           = true
  allow_plain_text_pkce                  = false
  require_client_secret                  = true
  allow_offline_access                   = false
  always_include_user_claims_in_id_token = true
  allowed_grant_types                    = ["authorization_code"]
  allowed_scopes                         = ["openid", "profile", "roles"]
  redirect_uris                          = ["https://homelens.mattgerega.net/signin-oidc"]
  post_logout_redirect_uris              = ["https://homelens.mattgerega.net/"]
}

resource "spydersoftidentity_client_secret" "homelens_web" {
  count = local.test_only

  client      = spydersoftidentity_client.homelens_web[0].id
  value       = data.vault_kv_secret_v2.homelens_web_auth[0].data["client_secret"]
  description = "managed by terraform; source: Vault secrets-k8/homelens/${var.environment}/auth"
}

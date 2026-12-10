# Keycloak 26.8+ only accepts Admin REST API calls with a token carrying the
# built-in "kc-admin-api" scope. Scope assignments are authoritative, so the
# regular default and optional scopes are repeated here to keep them on the client.
resource "keycloak_client_scope_assignments" "admin_api" {
  count     = var.enable_admin_api ? 1 : 0
  realm_id  = var.realm_id
  client_id = keycloak_openid_client.openid_client.id

  default_scopes = concat(
    var.default_scopes,
    var.service_accounts_enabled ? ["service_account"] : [],
    ["kc-admin-api"],
  )
  optional_scopes = var.optional_scopes
}

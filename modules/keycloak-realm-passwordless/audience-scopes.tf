# One optional client scope per audience. A client that requests the scope gets
# the audience in its access token, which lets the audience client exchange that
# token (Keycloak standard token exchange requires the requester in "aud").
# Optional realm scopes are also assigned to dynamically registered clients.
resource "keycloak_openid_client_scope" "audience" {
  for_each = toset(var.audience_client_scopes)

  realm_id               = keycloak_realm.realm.id
  name                   = each.value
  description            = "Adds ${each.value} to the audience of the access token"
  include_in_token_scope = true
}

resource "keycloak_openid_audience_protocol_mapper" "audience" {
  for_each = toset(var.audience_client_scopes)

  realm_id        = keycloak_realm.realm.id
  client_scope_id = keycloak_openid_client_scope.audience[each.value].id
  name            = "audience-${each.value}"

  included_client_audience = each.value
  add_to_access_token      = true
  add_to_id_token          = false
}

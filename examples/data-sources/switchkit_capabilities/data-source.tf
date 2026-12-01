data "switchkit_capabilities" "this" {}

# React to what the switch can do, never to the board
output "has_lag" {
  value = contains(data.switchkit_capabilities.this.features, "lags")
}

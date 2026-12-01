resource "switchkit_lag" "uplink" {
  lag_id  = 1
  mode    = "lacp-active"
  members = [23, 24]
}

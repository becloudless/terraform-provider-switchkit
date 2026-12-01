resource "switchkit_port" "uplink" {
  port    = 24
  name    = "uplink"
  enabled = true
  speed   = "10G"
}

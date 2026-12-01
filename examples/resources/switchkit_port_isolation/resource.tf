# The frames received on port 4 are forwarded to the uplink only
resource "switchkit_port_isolation" "iot" {
  port       = 4
  forward_to = [24]
}

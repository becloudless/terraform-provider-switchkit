# A switch that tracks the tagging per VLAN
resource "switchkit_vlan" "servers" {
  vlan_id        = 20
  name           = "servers"
  tagged_ports   = [24]
  untagged_ports = [1, 2, 3]
}

# A switch that only knows the membership of a VLAN
resource "switchkit_vlan" "iot" {
  vlan_id = 30
  name    = "iot"
  ports   = [4, 5, 24]
}

resource "switchkit_port_vlan" "server" {
  port              = 1
  pvid              = switchkit_vlan.servers.vlan_id
  mode              = "strict"
  accept_frame_type = "untagged"
}

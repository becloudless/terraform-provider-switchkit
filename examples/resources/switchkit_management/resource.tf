resource "switchkit_management" "this" {
  identity    = "switch-rack-a"
  acquisition = "static"
  address     = "192.168.10.12"
  netmask     = "255.255.255.0"
  gateway     = "192.168.10.1"
}

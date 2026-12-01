terraform {
  required_providers {
    switchkit = {
      source = "becloudless/switchkit"
    }
  }
}

# Every argument defaults to the environment variable SWITCHKIT_ADDRESS,
# SWITCHKIT_USERNAME, SWITCHKIT_PASSWORD or SWITCHKIT_BOARD. The board is
# detected on connect.
provider "switchkit" {
  address  = "http://192.168.88.1"
  username = "admin"
  password = var.switch_password
}

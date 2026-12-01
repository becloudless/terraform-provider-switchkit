data "switchkit_device" "this" {}

output "firmware" {
  value = data.switchkit_device.this.firmware_version
}

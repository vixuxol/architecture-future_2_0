output "external_api_gateway_address" {
  value = yandex_compute_instance.api_gateway.network_interface.0.nat_ip_address
}
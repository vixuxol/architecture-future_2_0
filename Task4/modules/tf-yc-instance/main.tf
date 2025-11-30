data "template_file" "server_config" {
  template = file(var.cloud_init_file)
  vars = {
    ssh_key = trimspace(file("~/.ssh/id_rsa.pub"))
  }
}

resource "yandex_compute_instance" "keycloak" {
  name        = var.keycloak_vm_name
  platform_id = var.platform_id
  zone        = var.vm_zone

  resources {
    cores  = var.keycloak_vm_cores
    memory = var.keycloak_vm_memory_size_gb
  }

  boot_disk {
    initialize_params {
      image_id = var.keycloak_vm_boot_disk_image_id
    }
  }

  network_interface {
    subnet_id = var.vm_subnet_id
    nat       = var.vm_network_interface_nat
  }

  metadata = {
    user-data = data.template_file.server_config.rendered
  }
}

# такое нужно будет повторить для каждого сервиса (просто на примере api-gateway)
resource "yandex_compute_instance" "api_gateway" {
  name        = var.api_gateway_vm_name
  platform_id = var.platform_id
  zone        = var.vm_zone

  resources {
    cores  = var.api_gateway_vm_cores
    memory = var.api_gateway_vm_memory_size_gb
  }

  boot_disk {
    initialize_params {
      image_id = var.api_gateway_vm_boot_disk_image_id
    }
  }

  network_interface {
    subnet_id = var.vm_subnet_id
    nat       = var.vm_network_interface_nat
  }

  metadata = {
    user-data = data.template_file.server_config.rendered
  }
}
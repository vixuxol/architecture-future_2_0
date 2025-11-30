# общие переменные для ВМ

variable "platform_id" {
  default   = "standard-v3"
  type      = string
  description = "The type of virtual machine to create"
  sensitive = true
  nullable  = false

}

variable "vm_zone" {
  default     = "ru-central1-a"
  type        = string
  description = "The availability zone where virtual machine is located"
  validation {
    condition     = contains(toset(["ru-central1-a", "ru-central1-b", "ru-central1-c"]), var.vm_zone)
    error_message = "Select availability zone from the list: ru-central1-a, ru-central1-b, ru-central1-c."
  }
  sensitive = true
  nullable  = false
}

variable "vm_subnet_id" {
  default   = "e9brrsummcdbb1ipbiqd"
  type      = string
  description = "ID of the subnet to attach this interface to"
  sensitive = true
  nullable  = false

}

variable "vm_network_interface_nat" {
  default     = false
  type        = bool
  description = "Provide a public address"
  nullable  = false
}

variable "cloud_init_file" {
  default     = "./user_data.yml"
  type        = string
  description = "Path to file with settings for cloud-init"
  nullable  = false
}

# спецификация ВМ 
variable "keycloak_vm_name" {
  default     = "keycloak"
  type        = string
  description = "Name of virtual machine for keycloak"
  sensitive = true
  nullable  = false
}

variable "keycloak_vm_cores" {
  default   = 2
  type      = number
  description = "CPU cores for the instance"
  sensitive = true
  nullable  = false

}

variable "keycloak_vm_memory_size_gb" {
  default   = 4
  type      = number
  description = "Memory size in GB"
  sensitive = true
  nullable  = false

}

variable "keycloak_vm_boot_disk_image_id" {
  default   = "fd80qm01ah03dkqb14lc"
  type      = string
  description = "A disk image to initialize this disk from. Defaults is ubuntu-20-04-lts-vgpu-v20211027"
  sensitive = true
  nullable  = false

}


variable "api_gateway_vm_name" {
  default     = "api-gateway"
  type        = string
  description = "Name of virtual machine for api-gateway"
  sensitive = true
  nullable  = false
}

variable "api_gateway_vm_cores" {
  default   = 2
  type      = number
  description = "CPU cores for the instance"
  sensitive = true
  nullable  = false

}

variable "api_gateway_vm_memory_size_gb" {
  default   = 4
  type      = number
  description = "Memory size in GB"
  sensitive = true
  nullable  = false

}

variable "api_gateway_vm_boot_disk_image_id" {
  default   = "fd80qm01ah03dkqb14lc"
  type      = string
  description = "A disk image to initialize this disk from. Defaults is ubuntu-20-04-lts-vgpu-v20211027"
  sensitive = true
  nullable  = false

}
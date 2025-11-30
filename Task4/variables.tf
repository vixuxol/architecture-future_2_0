variable "zone" {
  default     = "ru-central1-a"
  type        = string
  description = "The availability zone where all cloud resources will be created by default"
  validation {
    condition     = contains(toset(["ru-central1-a", "ru-central1-b", "ru-central1-c"]), var.zone)
    error_message = "Select availability zone from the list: ru-central1-a, ru-central1-b, ru-central1-c."
  }
  sensitive = true
  nullable  = false
}

variable "cloud_id" {
  default   = "b1g3jddf4nv5e9okle7p"
  type      = string
  sensitive = true
  nullable  = false

}

variable "folder_id" {
  default   = "b1gqps2n19fmagn4q9km"
  type      = string
  sensitive = true
  nullable  = false

}

variable "vm_image_id" {
  default     = "fd80qm01ah03dkqb14lc"
  type        = string
  description = "A disk image to initialize this disk from. Defaults is ubuntu-20-04-lts-vgpu-v20211027"
  sensitive   = true
  nullable    = false

}

variable "network_zones" {
  default     = ["ru-central1-a", "ru-central1-b", "ru-central1-d"]
  type        = set(string)
  description = "Network zones to define a network name"
  nullable  = false
}

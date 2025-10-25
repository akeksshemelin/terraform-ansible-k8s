variable "name" {
  type = string
}

variable "platform_id" {
  type = string
}

variable "zone" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "sg_ids" {
  type = list(string)
}

variable "image_id" {
  type = string
}

variable "cores" {
  type = number
}

variable "memory" {
  type = number
}

variable "disk_size_gb" {
  type = number
}

variable "nat" {
  type = bool
}

variable "ssh_username" {
  type = string
}

variable "ssh_public_key" {
  type = string
}

output "public_ip" {
  value = one(yandex_compute_instance.this.network_interface[*].nat_ip_address)
}

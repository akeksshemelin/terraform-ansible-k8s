variable "cloud_id" {
  type        = string
  description = "YC cloud id"
}

variable "folder_id" {
  type        = string
  description = "YC folder id"
}

variable "zone" {
  type        = string
  default     = "ru-central1-a"
}

variable "network_cidr" {
  type        = string
  default     = "10.10.0.0/16"
}

variable "subnet_cidr" {
  type        = string
  default     = "10.10.10.0/24"
}

variable "ssh_username" {
  type        = string
  default     = "ubuntu"
}

variable "ssh_public_key" {
  type        = string
  description = "ssh-rsa ... your_pubkey"
}

variable "allowed_ssh_cidrs" {
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "sa_key_file" {
  type        = string
  description = "Path to service account key JSON"
}

variable "platform_id" {
  type        = string
  default     = "standard-v3"
}

variable "image_family" {
  type        = string
  default     = "ubuntu-2204-lts"
}

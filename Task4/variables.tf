variable "yc_token" {
  type        = string
  description = "Yandex Cloud IAM token"
  sensitive   = true
}

variable "cloud_id" {
  type        = string
  description = "Yandex Cloud ID"
}

variable "folder_id" {
  type        = string
  description = "Yandex Cloud Folder ID"
}

variable "zone" {
  type        = string
  description = "Deployment zone"
  default     = "ru-central1-a"
}

variable "project_name" {
  type        = string
  description = "Project name prefix"
  default     = "future20"
}

variable "network_name" {
  type        = string
  description = "VPC network name"
  default     = "future20-network"
}

variable "subnet_name" {
  type        = string
  description = "Subnet name"
  default     = "future20-subnet-a"
}

variable "subnet_cidr" {
  type        = string
  description = "Subnet CIDR block"
  default     = "10.10.10.0/24"
}

variable "nat_private_ip" {
  type        = string
  description = "Private IP for NAT instance"
  default     = "10.10.10.10"
}

variable "ssh_user" {
  type        = string
  description = "SSH username"
  default     = "ubuntu"
}

variable "ssh_public_key" {
  type        = string
  description = "SSH public key content"
}

variable "vm_image_id" {
  type        = string
  description = "Base image for common Linux VMs"
  default     = "fd80qm01ah03dkqb14lc"
}

variable "nat_image_id" {
  type        = string
  description = "Image for NAT instance"
  default     = "fd80mrhj8fl2oe87o4e1"
}

variable "data_disk_type" {
  type        = string
  description = "Disk type for data disks"
  default     = "network-hdd"
}

variable "bastion_vm_cores" {
  type    = number
  default = 2
}

variable "bastion_vm_memory_gb" {
  type    = number
  default = 2
}

variable "nat_vm_cores" {
  type    = number
  default = 2
}

variable "nat_vm_memory_gb" {
  type    = number
  default = 2
}

variable "app_vm_cores" {
  type    = number
  default = 4
}

variable "app_vm_memory_gb" {
  type    = number
  default = 8
}

variable "postgres_vm_cores" {
  type    = number
  default = 4
}

variable "postgres_vm_memory_gb" {
  type    = number
  default = 16
}

variable "airflow_vm_cores" {
  type    = number
  default = 2
}

variable "airflow_vm_memory_gb" {
  type    = number
  default = 4
}

variable "postgres_disk_size_gb" {
  type    = number
  default = 200
}

variable "airflow_disk_size_gb" {
  type    = number
  default = 50
}

variable "boot_disk_type" {
  type        = string
  description = "Boot disk type for VMs"
  default     = "network-hdd"
}
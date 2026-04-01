terraform {
  required_version = ">= 1.5.0"

  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
    }
  }
}

provider "yandex" {
  cloud_id  = var.cloud_id
  folder_id = var.folder_id
  zone      = var.zone
  token     = var.yc_token
}

resource "yandex_vpc_network" "main" {
  name = var.network_name
}

resource "yandex_vpc_subnet" "main" {
  name           = var.subnet_name
  zone           = var.zone
  network_id     = yandex_vpc_network.main.id
  v4_cidr_blocks = [var.subnet_cidr]
}

resource "yandex_vpc_address" "nat_ip" {
  name = "${var.project_name}-nat-ip"

  external_ipv4_address {
    zone_id = var.zone
  }
}

resource "yandex_compute_disk" "postgres_data" {
  name = "${var.project_name}-postgres-disk"
  type = var.data_disk_type
  zone = var.zone
  size = var.postgres_disk_size_gb
}

resource "yandex_compute_disk" "airflow_data" {
  name = "${var.project_name}-airflow-disk"
  type = var.data_disk_type
  zone = var.zone
  size = var.airflow_disk_size_gb
}

resource "yandex_compute_instance" "nat" {
  name        = "${var.project_name}-nat"
  platform_id = "standard-v3"
  zone        = var.zone

  resources {
    cores         = var.nat_vm_cores
    memory        = var.nat_vm_memory_gb
    core_fraction = 100
  }

  boot_disk {
    initialize_params {
      image_id = var.nat_image_id
      size     = 30
      type     = var.boot_disk_type
    }
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.main.id
    ip_address         = var.nat_private_ip
    nat                = true
    nat_ip_address     = yandex_vpc_address.nat_ip.external_ipv4_address[0].address
    security_group_ids = []
  }

  metadata = {
    ssh-keys = "${var.ssh_user}:${var.ssh_public_key}"
  }
}

resource "yandex_compute_instance" "bastion" {
  name        = "${var.project_name}-bastion"
  platform_id = "standard-v3"
  zone        = var.zone

  resources {
    cores         = var.bastion_vm_cores
    memory        = var.bastion_vm_memory_gb
    core_fraction = 100
  }

  boot_disk {
    initialize_params {
      image_id = var.vm_image_id
      size     = 30
      type     = var.boot_disk_type
    }
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.main.id
    nat                = true
    security_group_ids = []
  }

  metadata = {
    ssh-keys = "${var.ssh_user}:${var.ssh_public_key}"
  }
}

resource "yandex_compute_instance" "portal_app" {
  name        = "${var.project_name}-portal-app"
  platform_id = "standard-v3"
  zone        = var.zone

  resources {
    cores         = var.app_vm_cores
    memory        = var.app_vm_memory_gb
    core_fraction = 100
  }

  boot_disk {
    initialize_params {
      image_id = var.vm_image_id
      size     = 30
      type     = var.boot_disk_type
    }
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.main.id
    nat                = false
    security_group_ids = []
  }

  metadata = {
    ssh-keys = "${var.ssh_user}:${var.ssh_public_key}"
  }

  depends_on = [yandex_compute_instance.nat]
}

resource "yandex_compute_instance" "postgres" {
  name        = "${var.project_name}-postgres"
  platform_id = "standard-v3"
  zone        = var.zone

  resources {
    cores         = var.postgres_vm_cores
    memory        = var.postgres_vm_memory_gb
    core_fraction = 100
  }

  boot_disk {
    initialize_params {
      image_id = var.vm_image_id
      size     = 30
      type     = var.boot_disk_type
    }
  }

  secondary_disk {
    disk_id = yandex_compute_disk.postgres_data.id
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.main.id
    nat                = false
    security_group_ids = []
  }

  metadata = {
    ssh-keys = "${var.ssh_user}:${var.ssh_public_key}"
  }

  depends_on = [yandex_compute_instance.nat]
}

resource "yandex_compute_instance" "airflow" {
  name        = "${var.project_name}-airflow"
  platform_id = "standard-v3"
  zone        = var.zone

  resources {
    cores         = var.airflow_vm_cores
    memory        = var.airflow_vm_memory_gb
    core_fraction = 100
  }

  boot_disk {
    initialize_params {
      image_id = var.vm_image_id
      size     = 30
      type     = var.boot_disk_type
    }
  }

  secondary_disk {
    disk_id = yandex_compute_disk.airflow_data.id
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.main.id
    nat                = false
    security_group_ids = []
  }

  metadata = {
    ssh-keys = "${var.ssh_user}:${var.ssh_public_key}"
  }

  depends_on = [yandex_compute_instance.nat]
}
yc_token       = "secret"
cloud_id       = "b1glf1hof6t8djvjp1jr"
folder_id      = "b1ged9fmf9vdmjgq4ms5"

project_name   = "future20"
zone           = "ru-central1-a"

ssh_user       = "ubuntu"
ssh_public_key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIExampleReplaceThisWithYourRealPublicKey user@host"

network_name   = "future20-network"
subnet_name    = "future20-subnet-a"
subnet_cidr    = "10.10.10.0/24"
nat_private_ip = "10.10.10.10"

vm_image_id    = "fd80qm01ah03dkqb14lc"
nat_image_id   = "fd80mrhj8fl2oe87o4e1"

bastion_vm_cores      = 2
bastion_vm_memory_gb  = 2

nat_vm_cores          = 2
nat_vm_memory_gb      = 2

app_vm_cores          = 4
app_vm_memory_gb      = 8

postgres_vm_cores     = 4
postgres_vm_memory_gb = 16
postgres_disk_size_gb = 200

airflow_vm_cores      = 2
airflow_vm_memory_gb  = 4
airflow_disk_size_gb  = 50

boot_disk_type = "network-hdd"
data_disk_type = "network-hdd"
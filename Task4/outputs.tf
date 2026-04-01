output "network_id" {
  description = "VPC network ID"
  value       = yandex_vpc_network.main.id
}

output "subnet_id" {
  description = "Subnet ID"
  value       = yandex_vpc_subnet.main.id
}

output "nat_public_ip" {
  description = "Public IP of NAT instance"
  value       = yandex_vpc_address.nat_ip.external_ipv4_address[0].address
}

output "bastion_public_ip" {
  description = "Public IP of bastion host"
  value       = yandex_compute_instance.bastion.network_interface[0].nat_ip_address
}

output "portal_app_private_ip" {
  description = "Private IP of application VM"
  value       = yandex_compute_instance.portal_app.network_interface[0].ip_address
}

output "postgres_private_ip" {
  description = "Private IP of PostgreSQL VM"
  value       = yandex_compute_instance.postgres.network_interface[0].ip_address
}

output "airflow_private_ip" {
  description = "Private IP of Airflow VM"
  value       = yandex_compute_instance.airflow.network_interface[0].ip_address
}

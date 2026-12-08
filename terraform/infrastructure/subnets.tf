
resource "yandex_vpc_subnet" "diploma_a" {
  name           = "diploma-subnet-a"
  description    = "Subnet for Control Plane"
  zone           = "ru-central1-a"
  network_id     = yandex_vpc_network.diploma.id
  v4_cidr_blocks = ["10.20.1.0/24"]
}

resource "yandex_vpc_subnet" "diploma_d" {
  name           = "diploma-subnet-d"
  description    = "Subnet for Worker 1"
  zone           = "ru-central1-d"
  network_id     = yandex_vpc_network.diploma.id
  v4_cidr_blocks = ["10.20.2.0/24"]
}

resource "yandex_vpc_subnet" "diploma_e" {
  name           = "diploma-subnet-e"
  description    = "Subnet for Worker 2"
  zone           = "ru-central1-e"
  network_id     = yandex_vpc_network.diploma.id
  v4_cidr_blocks = ["10.20.3.0/24"]
}

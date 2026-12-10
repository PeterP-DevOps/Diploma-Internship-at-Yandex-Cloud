data "yandex_compute_image" "ubuntu" {
  image_id = "fd80esghkdgllqnqvf9a"
}

resource "yandex_compute_instance" "control_plane" {
  name        = "diploma-control-plane"
  hostname    = "diploma-control-plane"
  zone        = "ru-central1-a"
  platform_id = "standard-v3"

  resources {
    cores  = 2
    memory = 4
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.id
      size     = 20
      type     = "network-hdd"
    }
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.diploma_a.id
    nat                = true
    security_group_ids = [yandex_vpc_security_group.diploma_k8s.id]
  }

  metadata = {
    ssh-keys = "ubuntu:${file(pathexpand("~/.ssh/id_ed25519.pub"))}"
  }

  labels = {
    project    = "diploma"
    role       = "control-plane"
    managed_by = "terraform"
  }
}

resource "yandex_compute_instance" "worker_1" {
  name        = "diploma-worker-1"
  hostname    = "diploma-worker-1"
  zone        = "ru-central1-d"
  platform_id = "standard-v3"

  resources {
    cores  = 2
    memory = 4
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.id
      size     = 20
      type     = "network-hdd"
    }
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.diploma_d.id
    nat                = true
    security_group_ids = [yandex_vpc_security_group.diploma_k8s.id]
  }

  metadata = {
    ssh-keys = "ubuntu:${file(pathexpand("~/.ssh/id_ed25519.pub"))}"
  }

  labels = {
    project    = "diploma"
    role       = "worker"
    managed_by = "terraform"
  }
}

resource "yandex_compute_instance" "worker_2" {
  name        = "diploma-worker-2"
  hostname    = "diploma-worker-2"
  zone        = "ru-central1-e"
  platform_id = "standard-v3"

  resources {
    cores  = 2
    memory = 4
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.id
      size     = 20
      type     = "network-hdd"
    }
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.diploma_e.id
    nat                = true
    security_group_ids = [yandex_vpc_security_group.diploma_k8s.id]
  }

  metadata = {
    ssh-keys = "ubuntu:${file(pathexpand("~/.ssh/id_ed25519.pub"))}"
  }

  labels = {
    project    = "diploma"
    role       = "worker"
    managed_by = "terraform"
  }
}

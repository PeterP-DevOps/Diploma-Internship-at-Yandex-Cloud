
resource "yandex_vpc_security_group" "diploma_k8s" {
  name        = "diploma-k8s-sg"
  description = "Security group for self-hosted Kubernetes cluster"
  network_id  = yandex_vpc_network.diploma.id

  labels = {
    project    = "diploma"
    managed_by = "terraform"
  }

  ingress {
    description    = "SSH access from administrator"
    protocol       = "TCP"
    port           = 22
    v4_cidr_blocks = [var.admin_cidr]
  }

  ingress {
    description    = "Kubernetes API access from administrator"
    protocol       = "TCP"
    port           = 6443
    v4_cidr_blocks = [var.admin_cidr]
  }

  ingress {
    description       = "Internal communication between Kubernetes nodes"
    protocol          = "ANY"
    predefined_target = "self_security_group"
  }

  egress {
    description    = "Allow outbound traffic"
    protocol       = "ANY"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}

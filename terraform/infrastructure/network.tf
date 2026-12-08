
resource "yandex_vpc_network" "diploma" {
  name        = "diploma-network"
  description = "Virtual network for the Diploma DevOps project"

  labels = {
    project    = "diploma"
    managed_by = "terraform"
  }
}

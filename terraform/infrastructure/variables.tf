variable "yc_cloud_id" {
  description = "Yandex Cloud ID"
  type        = string
}

variable "yc_folder_id" {
  description = "Yandex Cloud folder ID"
  type        = string
}

variable "admin_cidr" {
  description = "Public IPv4 CIDR allowed to access SSH and Kubernetes API"
  type        = string
}

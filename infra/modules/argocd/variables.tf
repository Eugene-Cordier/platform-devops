variable "nom_cluster" {
  description = "Nom du cluster Kubernetes"
  type        = string
}

variable "version_argocd" {
  description = "Version du chart Helm ArgoCD"
  type        = string
}
variable "cluster_endpoint" {
  type = string
}

variable "cluster_ca_certificate" {
  type = string
}

variable "client_certificate" {
  type = string
}

variable "client_key" {
  type = string
}
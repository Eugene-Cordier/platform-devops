variable "nom_cluster" {
  description = "Nom du cluster Kubernetes"
  type        = string
  default     = "plateforme"
}

variable "version_argocd" {
  description = "Version du chart Helm ArgoCD"
  type        = string
  default     = "10.10.3"
}
terraform {
  required_providers {
    helm = {
      source  = "hashicorp/helm"
      version = "~> 3.0"
    }
  }
}

provider "helm" {
  kubernetes = {
    host                   = var.cluster_endpoint
    cluster_ca_certificate = var.cluster_ca_certificate
    client_certificate     = var.client_certificate
    client_key             = var.client_key
  }
}

resource "helm_release" "argocd" {
  name             = "argocd"
  repository       = "https://argoproj.github.io/argo-helm"
  chart            = "argo-cd"
  version          = var.version_argocd
  namespace        = "argocd"
  create_namespace = true
  timeout          = 600
}

resource "helm_release" "argocd_apps" {
  name             = "argocd-apps"
  repository       = "https://argoproj.github.io/argo-helm"
  chart            = "argocd-apps"
  version          = "2.0.6"
  namespace        = "argocd"
  create_namespace = true
  timeout          = 600
  values = [
    yamlencode({
      applications = {
        racine = {
          namespace             = "argocd"
          additionalLabels      = {}
          additionalAnnotations = {}
          project               = "default"
          source = {
            repoURL        = "https://github.com/Eugene-Cordier/platform-devops.git"
            targetRevision = "main"
            path           = "deploy/argocd"
            directory = {
              recurse = false
            }
          }
          destination = {
            server    = "https://kubernetes.default.svc"
            namespace = "argocd"
          }
          syncPolicy = {
            automated = {
              prune    = true
              selfHeal = true
            }
          }
        },
                dashboard-red = {
          namespace             = "argocd"
          additionalLabels      = {}
          additionalAnnotations = {}
          project               = "default"
          source = {
            repoURL        = "https://github.com/Eugene-Cordier/platform-devops.git"
            targetRevision = "main"
            path           = "deploy/monitoring"
          }
          destination = {
            server    = "https://kubernetes.default.svc"
            namespace = "supervision"
          }
          syncPolicy = {
            automated = {
              prune    = true
              selfHeal = true
            }
          }
        }
      }
    })
  ]
}


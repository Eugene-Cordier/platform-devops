module "cluster" {
  source      = "./modules/cluster"
  nom_cluster = var.nom_cluster
}

module "argocd" {
  source                 = "./modules/argocd"
  nom_cluster            = module.cluster.nom_cluster
  version_argocd         = var.version_argocd
  cluster_endpoint       = module.cluster.cluster_endpoint
  cluster_ca_certificate = module.cluster.cluster_ca_certificate
  client_certificate     = module.cluster.client_certificate
  client_key             = module.cluster.client_key
}
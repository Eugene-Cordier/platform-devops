terraform {
  required_providers {
    kind = {
      source  = "tehcyx/kind"
      version = "0.9.0"
    }
  }
}

resource "kind_cluster" "plateforme" {
  name           = var.nom_cluster
  wait_for_ready = true
}

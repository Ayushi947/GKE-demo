module "network" {
  source = "./modules/network"
  region = var.region
}

module "gke" {
  source       = "./modules/gke-autopilot"
  cluster_name = var.cluster_name
  region       = var.region
  network      = module.network.network
  subnet       = module.network.subnet
}

# ---- Auth data (safe) ----
data "google_client_config" "default" {}

data "google_container_cluster" "cluster" {
  name     = module.gke.cluster_name
  location = var.region

  depends_on = [module.gke]  # 👈 VERY IMPORTANT
}

provider "kubernetes" {
  host                   = "https://${data.google_container_cluster.cluster.endpoint}"
  token                  = data.google_client_config.default.access_token
  cluster_ca_certificate = base64decode(
    data.google_container_cluster.cluster.master_auth[0].cluster_ca_certificate
  )
}

module "app" {
  source = "./modules/app"

  depends_on = [module.gke]  # 👈 ensures cluster exists
}

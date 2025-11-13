# main.tf
resource "google_container_cluster" "orbitkube" {
  name                     = var.cluster_name
  location                 = "us-central1-a"
  remove_default_node_pool = true
  initial_node_count       = 1
}

resource "google_container_node_pool" "primary_nodes" {
  name     = "orbitkube-node-pool"
  location = "us-central1-a"
  cluster  = google_container_cluster.orbitkube.name

  node_config {
    machine_type = "e2-small" # smallest free-tier eligible
    disk_type    = "pd-standard"
    disk_size_gb = 32
    oauth_scopes = [
      "https://www.googleapis.com/auth/cloud-platform"
    ]
  }

  initial_node_count = 1
}

output "cluster_name" {
  value = google_container_cluster.orbitkube.name
}

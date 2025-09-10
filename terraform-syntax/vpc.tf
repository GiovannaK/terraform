# Resource block vpc
resource "google_compute_network" "vpc_network" {
  name                    = "vpc-network-primary"
  auto_create_subnetworks = false
}

# Resource block subnet

resource "google_compute_subnetwork" "subnet" {
  name   = "subnet-primary"
  region = "us-central1"
  ip_cidr_range = "10.128.0.0/20"
  network = google_compute_network.vpc_network.id
}



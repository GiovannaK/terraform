# For SSH
resource "google_compute_firewall" "fw_ssh" {
  name    = "fwrule-allow-ssh22"
  network = google_compute_network.vpc_network.id

  allow {
    protocol = "tcp"
    ports    = ["22", "8080"]
  }

  direction = "INGRESS"
  priority = 1000
  source_ranges = ["0.0.0.0/0"]
  target_tags = ["ssh-tag"]
}

# For HTTP port 80
resource "google_compute_firewall" "fw_http" {
  name    = "fwrule-allow-http80"
  network = google_compute_network.vpc_network.id

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }

  direction = "INGRESS"
  priority = 1000
  source_ranges = ["0.0.0.0/0"]
  target_tags = ["webserver-tag"]
}

resource "google_compute_instance" "app" {
  name         = "app"
  machine_type = "e2-micro"
  zone         = "us-central1-a"
  tags         = [tolist(google_compute_firewall.fw_http.target_tags)[0], tolist(google_compute_firewall.fw_ssh.target_tags)[0]]

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
    }
  }

  metadata_startup_script = file("${path.module}/app-webserver-install.sh")

  network_interface {
    subnetwork = google_compute_subnetwork.subnet.id
    access_config {

    } 
  }
}

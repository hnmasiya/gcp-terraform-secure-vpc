# Firewall and IAM for the three tiers. Adjust the ports to match the application.

resource "google_service_account" "app" {
  account_id   = "app-tier"
  display_name = "Application tier"
}

resource "google_service_account" "db" {
  account_id   = "db-tier"
  display_name = "Database tier"
}

# Least privilege: the application may only write logs and metrics.
resource "google_project_iam_member" "app_roles" {
  for_each = toset(["roles/logging.logWriter", "roles/monitoring.metricWriter"])
  project  = google_service_account.app.project
  role     = each.value
  member   = "serviceAccount:${google_service_account.app.email}"
}

resource "google_compute_firewall" "lb_to_app" {
  name                    = "allow-lb-to-app"
  network                 = google_compute_network.secure_vpc.name
  source_ranges           = [google_compute_subnetwork.public_subnet.ip_cidr_range]
  target_service_accounts = [google_service_account.app.email]

  allow {
    protocol = "tcp"
    ports    = ["8080"]
  }
}

resource "google_compute_firewall" "app_to_db" {
  name                    = "allow-app-to-db"
  network                 = google_compute_network.secure_vpc.name
  source_service_accounts = [google_service_account.app.email]
  target_service_accounts = [google_service_account.db.email]

  allow {
    protocol = "tcp"
    ports    = ["5432"]
  }
}

resource "google_compute_firewall" "deny_other_ingress" {
  name          = "deny-all-other-ingress"
  network       = google_compute_network.secure_vpc.name
  priority      = 65000
  source_ranges = ["0.0.0.0/0"]

  deny {
    protocol = "all"
  }

  log_config {
    metadata = "INCLUDE_ALL_METADATA"
  }
}

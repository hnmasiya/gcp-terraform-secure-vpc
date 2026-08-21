provider "google" {
  project = "your-gcp-project-id"
  region  = "us-central1"
}

resource "google_compute_network" "secure_vpc" {
  name                    = "google-secure-enterprise-vpc"
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "public_subnet" {
  name          = "public-loadbalancer-subnet"
  ip_cidr_range = "10.0.1.0/24"
  region        = "us-central1"
  network       = google_compute_network.secure_vpc.id
}

resource "google_compute_subnetwork" "private_app_subnet" {
  name          = "private-application-subnet"
  ip_cidr_range = "10.0.2.0/24"
  region        = "us-central1"
  network       = google_compute_network.secure_vpc.id
}

resource "google_compute_subnetwork" "restricted_db_subnet" {
  name          = "restricted-database-subnet"
  ip_cidr_range = "10.0.3.0/24"
  region        = "us-central1"
  network       = google_compute_network.secure_vpc.id
}

resource "google_compute_router" "nat_router" {
  name    = "secure-nat-router"
  region  = "us-central1"
  network = google_compute_network.secure_vpc.id
}

resource "google_compute_router_nat" "secure_nat" {
  name                               = "secure-cloud-nat"
  router                             = google_compute_router.nat_router.name
  region                             = "us-central1"
  nat_ip_allocate_option             = "AUTO_ONLY"
  source_subnetwork_ip_ranges_to_nat = "LIST_OF_SUBNETWORKS"
  
  subnetwork {
    name                    = google_compute_subnetwork.private_app_subnet.id
    source_ip_ranges_to_nat = ["ALL_IP_RANGES"]
  }
}

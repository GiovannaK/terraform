terraform {
  required_version = "~> 1.10.5"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 7.2.0"
    }
  }
}

provider "google" {
  project = "easybookit" # project ID
  region  = "us-central1" 
}


terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.0"
    }
  }

  required_version = ">= 1.5.0"
}

provider "google" {
  project = "vedalak8s"
  region  = "us-central1"
  zone    = "us-central1-a"
}


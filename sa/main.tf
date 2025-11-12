terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region

  impersonate_service_account = var.impersonate_service_account_email
}

variable "project_id" {
  type    = string
  default = "sada-seed-2025-sandbox"
}

variable "region" {
  type    = string
  default = "us-central1"
}

variable "impersonate_service_account_email" {
  type    = string
  default = "sa-terraform-deployer@sada-seed-2025-sandbox.iam.gserviceaccount.com"
}

variable "infra_service_account_email" {
  type    = string
  default = "sa-infra07-eventprocessing@sada-seed-2025-sandbox.iam.gserviceaccount.com"
}


resource "google_project_iam_member" "infra_sa_roles" {
  for_each = toset([
    "roles/bigquery.admin",
    "roles/pubsub.admin",
    "roles/storage.admin",
    "roles/workflows.admin",
    "roles/logging.logWriter",
    "roles/monitoring.editor",
    "roles/workflows.invoker",
    "roles/iam.serviceAccountTokenCreator",
    "roles/run.invoker",
    "roles/cloudfunctions.invoker"

  ])
  
  project = var.project_id
  role    = each.key
  member  = "serviceAccount:${var.infra_service_account_email}"
}

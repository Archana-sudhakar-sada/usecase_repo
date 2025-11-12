variable "project_id" {
  description = "GCP Project ID"
  type        = string
  default     = "sada-seed-2025-sandbox"
}

variable "region" {
  description = "GCP Region"
  type        = string
  default     = "us-central1"
}

variable "bucket_name" {
  description = "GCS bucket name"
  type        = string
  default     = "event-bucket-archana-latest"
}

variable "dataset_id" {
  description = "BigQuery dataset ID"
  type        = string
  default     = "eventdata_archana_latest"
}

variable "service_account_email" {
  description = "Service Account email for workflow execution"
  type        = string
  default     = "sa-infra07-eventprocessing@sada-seed-2025-sandbox.iam.gserviceaccount.com"
}

# variable "notification_email" {
#   description = "Email for monitoring alerts"
#   type        = string
# }
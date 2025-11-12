variable "project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "region" {
  description = "GCP Region"
  type        = string
}

variable "bucket_name" {
  description = "GCS bucket name"
  type        = string
}

variable "gcs_events_topic_id" {
  description = "Pub/Sub topic ID for GCS events"
  type        = string
  default     = "gcs-latest-events-archana"
}
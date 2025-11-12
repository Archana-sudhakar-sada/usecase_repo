output "log_bucket_id" {
  value = google_logging_project_bucket_config.event_processing_logs.id
}
# Log Bucket for storing logs
resource "google_logging_project_bucket_config" "event_processing_logs" {
  project        = var.project_id
  location       = var.region
  retention_days = 30
  bucket_id      = "event-processing-logs"
}

# Log Sink for Workflow logs
resource "google_logging_project_sink" "workflow_logs" {
  name        = "workflow-logs-sink"
  destination = "logging.googleapis.com/${google_logging_project_bucket_config.event_processing_logs.id}"
  filter      = "resource.type=\"workflows.googleapis.com/Workflow\""
  
  unique_writer_identity = true
}

# Log Sink for Pub/Sub logs
resource "google_logging_project_sink" "pubsub_logs" {
  name        = "pubsub-logs-sink"
  destination = "logging.googleapis.com/${google_logging_project_bucket_config.event_processing_logs.id}"
  filter      = "resource.type=\"pubsub_topic\" OR resource.type=\"pubsub_subscription\""
  
  unique_writer_identity = true
}

# Log Sink for GCS logs
resource "google_logging_project_sink" "gcs_logs" {
  name        = "gcs-logs-sink"
  destination = "logging.googleapis.com/${google_logging_project_bucket_config.event_processing_logs.id}"
  filter      = "resource.type=\"gcs_bucket\" AND resource.labels.bucket_name=\"${var.bucket_name}\""
  
  unique_writer_identity = true
}
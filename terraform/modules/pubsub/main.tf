# Topic GCS Events
resource "google_pubsub_topic" "gcs_events" {
  name                       = "gcs-events-archana-final"
  message_retention_duration = "86400s"
  labels = { purpose = "gcs-notifications" }
}
resource "google_pubsub_schema" "processed_records_schema" {
  name = "processed-schema-new"
  type = "AVRO"

  definition = <<EOF
{
  "type": "record",
  "name": "ProcessedRecord",
  "fields": [
    {"name": "file_name", "type": "string"},
    {"name": "date_received", "type": "string"},
    {"name": "date_processed", "type": "string"}
  ]
}
EOF
}


# Topic Processed Records 
resource "google_pubsub_topic" "processed_records" {
  name                       = "processed-records-topic-archana-final"
  message_retention_duration = "86400s"
  schema_settings {
    schema = google_pubsub_schema.processed_records_schema.id
    encoding = "JSON"  
    }

  labels = { purpose = "processed-records" }
  

}

# Push Subscription
resource "google_pubsub_subscription" "gcs_events_to_workflow" {
  name  = "gcs-workflow"
  topic = google_pubsub_topic.gcs_events.name

  push_config {
    push_endpoint = "https://workflowexecutions.googleapis.com/v1/projects/${var.project_id}/locations/${var.region}/workflows/event-processor-workflow/executions"

    oidc_token {
      service_account_email = var.service_account_email
      #audience="https://workflowexecutions.googleapis.com/v1/projects/${var.project_id}/locations/${var.region}/workflows/event-processor-workflow/executions"
    }
  }
  
  ack_deadline_seconds       = 600
  message_retention_duration = "86400s"
  retry_policy {
    minimum_backoff = "10s"
    maximum_backoff = "600s"
  }
  expiration_policy { 
    ttl = "" 
    }

}

# BQ Subscription: Valid
resource "google_pubsub_subscription" "valid_to_bq_new" {
  name  = "valid-records-to-bq-latest"
  topic = google_pubsub_topic.processed_records.id
  
  bigquery_config {
    table                 = var.bigquery_valid_table
    use_topic_schema=true
    service_account_email = var.service_account_email
  }
  
  filter = "attributes.status=\"valid\""
  ack_deadline_seconds = 60
  message_retention_duration = "86400s"
  retry_policy {
    minimum_backoff = "10s"
    maximum_backoff = "600s"
  }
  expiration_policy { 
    ttl ="" 
    }
}

# BQ Subscription: Invalid
resource "google_pubsub_subscription" "invalid_to_bq_new" {
  name  = "invalid-records-to-bq-latest"
  topic = google_pubsub_topic.processed_records.id
  
  bigquery_config {
    table                 = var.bigquery_invalid_table
    use_topic_schema=true
    service_account_email = var.service_account_email
  }
  
  filter = "attributes.status=\"invalid\""
  ack_deadline_seconds = 60
  message_retention_duration = "86400s"
  retry_policy {
    minimum_backoff = "10s"
    maximum_backoff = "600s"
  }
  expiration_policy { 
    ttl = "" 
    }
}


resource "google_bigquery_dataset" "event_dataset" {
  dataset_id                 = var.dataset_id
  location                   = var.region
  delete_contents_on_destroy = true

  labels = {
    environment = "production"
    purpose     = "event-processing"
  }
}

resource "google_bigquery_table" "valid_records" {
  dataset_id          = google_bigquery_dataset.event_dataset.dataset_id
  table_id            = "eventprocessing_validrecords_latest"
  deletion_protection = false

  schema = jsonencode([
    { name = "file_name", type = "STRING", mode = "REQUIRED" },
    { name = "data", type = "STRING", mode = "NULLABLE" },
    { name = "date_received", type = "TIMESTAMP", mode = "REQUIRED" },
    { name = "date_processed", type = "TIMESTAMP", mode = "REQUIRED" }
  ])

  time_partitioning {
    type  = "DAY"
    field = "date_processed"
  }
}

resource "google_bigquery_table" "invalid_records" {
  dataset_id          = google_bigquery_dataset.event_dataset.dataset_id
  table_id            = "eventprocessing_invalidrecords_latest"
  deletion_protection = false

  schema = jsonencode([
    { name = "file_name", type = "STRING", mode = "REQUIRED" },
    { name = "data", type = "STRING", mode = "NULLABLE" },
    { name = "date_received", type = "TIMESTAMP", mode = "REQUIRED" },
    { name = "date_processed", type = "TIMESTAMP", mode = "REQUIRED" }
  ])

  time_partitioning {
    type  = "DAY"
    field = "date_processed"
  }
}

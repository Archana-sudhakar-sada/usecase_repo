output "dataset_id" {
  value = google_bigquery_dataset.event_dataset.dataset_id
}
output "valid_table_id" {
  value = "${var.project_id}:${google_bigquery_dataset.event_dataset.dataset_id}.${google_bigquery_table.valid_records.table_id}"
}
output "invalid_table_id" {
  value = "${var.project_id}:${google_bigquery_dataset.event_dataset.dataset_id}.${google_bigquery_table.invalid_records.table_id}"
}
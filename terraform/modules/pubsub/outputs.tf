output "gcs_events_topic_id" {
  value = google_pubsub_topic.gcs_events.id
}
output "gcs_events_topic_name" {
  value = google_pubsub_topic.gcs_events.name
}
output "processed_records_topic_id" {
  value = google_pubsub_topic.processed_records.id
}
output "processed_records_topic_name" {
  value = google_pubsub_topic.processed_records.name
}
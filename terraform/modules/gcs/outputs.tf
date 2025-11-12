output "bucket_name" {
  value       = google_storage_bucket.landing_bucket.name
  description = "GCS bucket name"
}

output "bucket_url" {
  value       = "gs://${google_storage_bucket.landing_bucket.name}"
  description = "GCS bucket URL"
}
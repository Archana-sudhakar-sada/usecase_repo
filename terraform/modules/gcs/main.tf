resource "google_storage_bucket" "landing_bucket" {
  name          = var.bucket_name
  location      = var.region
  force_destroy = true
  
  uniform_bucket_level_access = true
  
  
  labels = {
    environment = "production"
    purpose     = "file-landing"
    managed_by  = "terraform"
  }
}
data "google_storage_project_service_account" "gcs_account" {
  project = var.project_id
}

resource "google_pubsub_topic_iam_member" "gcs_publisher" {
  project = var.project_id
  topic   = var.gcs_events_topic_id
  role    = "roles/pubsub.publisher"
  member  = "serviceAccount:${data.google_storage_project_service_account.gcs_account.email_address}"
}

#Notification 
resource "google_storage_notification" "bucket_notification" {
  bucket         = google_storage_bucket.landing_bucket.name
  payload_format = "JSON_API_V1"
  topic          = var.gcs_events_topic_id
  event_types    = ["OBJECT_FINALIZE", "OBJECT_METADATA_UPDATE", "OBJECT_DELETE","OBJECT_ARCHIVE"]
  #service_account = var.service_account_email
depends_on = [google_pubsub_topic_iam_member.gcs_publisher]
}
# resource "google_storage_notification" "notification" {
#   bucket         = var.bucket_name
#   payload_format = "JSON_API_V1"
#   topic          = var.gcs_events_topic_id
#   event_types    = ["OBJECT_FINALIZE", "OBJECT_METADATA_UPDATE", "OBJECT_DELETE","OBJECT_ARCHIVE"]
  

// Enable notifications by giving the correct IAM permission to the unique service account.

# }
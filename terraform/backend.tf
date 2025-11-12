terraform {
  backend "gcs" {
    bucket = "backend-bucket-archana-new"
    prefix = "terraform/state/event-processing"
  }
}

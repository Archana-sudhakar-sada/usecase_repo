resource "google_workflows_workflow" "event_processor" {
  name            = "event-processor-workflow-final"
  region          = var.region
  description     = "Validates CSV, TXT, and image files"
  service_account = var.service_account_email
  deletion_protection = false

  
  source_contents = templatefile("${path.root}/workflow.yaml", {
    project_id              = var.project_id
    processed_records_topic = var.processed_records_topic_name
    
  })
}

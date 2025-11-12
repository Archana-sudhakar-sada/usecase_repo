module "storage" {
  source = "./modules/gcs"

  project_id  = var.project_id
  region      = var.region
  bucket_name = var.bucket_name

  gcs_events_topic_id = module.pubsub.gcs_events_topic_id
}

module "pubsub" {
  source = "./modules/pubsub"

  project_id = var.project_id
  region     = var.region


  workflow_id            = module.workflow.workflow_id
  bigquery_valid_table   = module.bigquery.valid_table_id
  bigquery_invalid_table = module.bigquery.invalid_table_id
  service_account_email  = var.service_account_email
  depends_on             = [module.bigquery]
}


module "workflow" {
  source = "./modules/workflow"

  project_id = var.project_id
  region     = var.region

  processed_records_topic_name = module.pubsub.processed_records_topic_name
  service_account_email        = var.service_account_email
  #depends_on = [module.pubsub]
}


module "bigquery" {
  source = "./modules/bq"

  project_id = var.project_id
  region     = var.region
  dataset_id = var.dataset_id
}


# module "logging" {
#   source = "./modules/logging"

#   project_id  = var.project_id
#   region      = var.region
#   bucket_name = var.bucket_name
#   depends_on = [module.storage]

# }


# module "monitoring" {
#   source = "./modules/monitoring"

#   project_id                  = var.project_id
#   workflow_name               = module.workflow.workflow_name
#   processed_records_topic_id  = module.pubsub.processed_records_topic_id
#   notification_channel_email  = var.notification_email

#   depends_on = [module.workflow, module.pubsub]
# }
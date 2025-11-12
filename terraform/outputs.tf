output "bucket_name" {
  value = module.storage.bucket_name
}
output "workflow_name" {
  value = module.workflow.workflow_name
}
output "valid_table" {
  value = module.bigquery.valid_table_id
}
output "invalid_table" {
  value = module.bigquery.invalid_table_id
}
output "sub" {
  value = module.pubsub.processed_records_topic_name
}

# output "log_bucket" {
#   value = module.logging.log_bucket_id
# }
# output "dashboard_id" {
#   value = module.monitoring.dashboard_id
# }
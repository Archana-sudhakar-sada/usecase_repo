# Notification Channel
resource "google_monitoring_notification_channel" "email" {
  display_name = "Email Notification Channel"
  type         = "email"
  labels = {
    email_address = var.notification_channel_email
  }
}

# Alert: Workflow Failures
resource "google_monitoring_alert_policy" "workflow_failures" {
  display_name = "Workflow Execution Failures"
  combiner     = "OR"
  
  conditions {
    display_name = "Workflow failed executions"
    condition_threshold {
      filter          = "resource.type=\"workflows.googleapis.com/Workflow\" AND resource.labels.workflow_id=\"${var.workflow_name}\" AND metric.type=\"workflows.googleapis.com/finished_execution_count\" AND metric.labels.status=\"FAILED\""
      duration        = "60s"
      comparison      = "COMPARISON_GT"
      threshold_value = 0
      
      aggregations {
        alignment_period   = "60s"
        per_series_aligner = "ALIGN_SUM"
      }
    }
  }
  
  notification_channels = [google_monitoring_notification_channel.email.id]
  
  alert_strategy {
    auto_close = "604800s" # 7 days
  }
}

# Alert: High Invalid Rate
resource "google_monitoring_alert_policy" "high_invalid_rate" {
  display_name = "High Invalid File Rate"
  combiner     = "OR"
  
  conditions {
    display_name = "More than 50% invalid files"
    condition_threshold {
      filter          = "resource.type=\"pubsub_topic\" AND resource.labels.topic_id=\"${var.processed_records_topic_id}\" AND metric.type=\"pubsub.googleapis.com/topic/send_message_operation_count\""
      duration        = "300s"
      comparison      = "COMPARISON_GT"
      threshold_value = 100
      
      aggregations {
        alignment_period     = "300s"
        per_series_aligner   = "ALIGN_RATE"
        cross_series_reducer = "REDUCE_SUM"
      }
    }
  }
  
  notification_channels = [google_monitoring_notification_channel.email.id]
}

# Dashboard
resource "google_monitoring_dashboard" "event_processing" {
  dashboard_json = jsonencode({
    displayName = "Event Processing Dashboard"
    mosaicLayout = {
      columns = 12
      tiles = [
        {
          width  = 6
          height = 4
          widget = {
            title = "Workflow Executions"
            xyChart = {
              dataSets = [{
                timeSeriesQuery = {
                  timeSeriesFilter = {
                    filter = "resource.type=\"workflows.googleapis.com/Workflow\""
                  }
                }
              }]
            }
          }
        },
        {
          width  = 6
          height = 4
          widget = {
            title = "Pub/Sub Messages"
            xyChart = {
              dataSets = [{
                timeSeriesQuery = {
                  timeSeriesFilter = {
                    filter = "resource.type=\"pubsub_topic\""
                  }
                }
              }]
            }
          }
        }
      ]
    }
  })
}
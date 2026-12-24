resource "aws_codepipeline" "this" {
  for_each = toset(nonsensitive(keys(var.codepipeline)))

  name           = var.codepipeline[each.key].name
  role_arn       = var.codepipeline[each.key].role_arn
  pipeline_type  = var.codepipeline[each.key].pipeline_type
  execution_mode = var.codepipeline[each.key].execution_mode
  dynamic "artifact_store" {
    for_each = var.codepipeline[each.key].artifact_store
    content {
      type     = artifact_store.value.type
      location = artifact_store.value.location
    }
  }
  dynamic "trigger" {
    for_each = var.codepipeline[each.key].trigger
    content {
      provider_type = trigger.value.provider_type
      git_configuration {
        source_action_name = trigger.value.source_action_name
        dynamic "push" {
          for_each = trigger.value.branch_includes
          content {
            branches {
              includes = push.value
            }
          }
        }
      }
    }
  }
  dynamic "stage" {
    for_each = var.codepipeline[each.key].stage
    content {
      name = stage.value.name
      dynamic "action" {
        for_each = stage.value.action
        content {
          name             = action.value.name
          category         = action.value.category
          owner            = action.value.owner
          provider         = action.value.provider
          version          = action.value.version
          run_order        = action.value.run_order
          region           = action.value.region
          input_artifacts  = action.value.input_artifacts
          output_artifacts = action.value.output_artifacts
          namespace        = action.value.namespace
          configuration    = action.value.configuration
        }
      }
    }
  }

  lifecycle {
    prevent_destroy = true
  }
}

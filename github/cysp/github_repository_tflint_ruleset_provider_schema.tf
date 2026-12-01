module "tflint_ruleset_provider_schema_repository" {
  source = "../../modules/github-repository"

  name        = "tflint-ruleset-provider-schema"
  description = "TFLint ruleset for discarded object attributes in Terraform resource configurations."
  visibility  = "public"

  auto_init  = true
  has_issues = true
}

resource "github_actions_repository_permissions" "tflint_ruleset_provider_schema" {
  repository = module.tflint_ruleset_provider_schema_repository.name

  enabled              = true
  allowed_actions      = "all"
  sha_pinning_required = true
}

module "tflint_ruleset_provider_schema_ruleset_protect_default_branch" {
  source = "../../modules/github-repository-ruleset-protect-default-branch"

  repository = module.tflint_ruleset_provider_schema_repository.name
}

module "tflint_ruleset_provider_schema_ruleset_require_ci" {
  source = "../../modules/github-repository-ruleset-required-status-checks"

  repository = module.tflint_ruleset_provider_schema_repository.name

  name = "Require CI"

  required_status_checks = {
    ci = local.github_actions_integration_id
  }
}

module "tflint_ruleset_provider_schema_ruleset_require_pull_request" {
  source = "../../modules/github-repository-ruleset-require-pull-request"

  repository = module.tflint_ruleset_provider_schema_repository.name
}

module "tflint_ruleset_provider_schema_ruleset_protect_release_tags" {
  source = "../../modules/github-repository-ruleset-protect-release-tags"

  repository = module.tflint_ruleset_provider_schema_repository.name

  bypass_actors = [
    {
      actor_id   = 742696
      actor_type = "User"

      bypass_mode = "always"
    },
    {
      actor_id   = local.cyspbot_releaser_github_app_id
      actor_type = "Integration"

      bypass_mode = "always"
    },
  ]
}

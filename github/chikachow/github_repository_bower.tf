import {
  to = module.bower_repository.github_repository.this
  id = "bower"
}

import {
  to = module.bower_repository.github_branch_default.this[0]
  id = "bower"
}

module "bower_repository" {
  source = "../../modules/github-repository"

  name        = "bower"
  description = "Personal assistant built with Pi on Cloudflare Workers"
  visibility  = "private"

  has_issues   = true
  has_projects = true
  has_wiki     = true

  allow_merge_commit     = true
  allow_squash_merge     = true
  allow_auto_merge       = false
  allow_update_branch    = false
  delete_branch_on_merge = false

  dependabot_security_updates_enabled = null
  vulnerability_alerts_enabled        = null
}

module "bower_ruleset_protect_default_branch" {
  source = "../../modules/github-repository-ruleset-protect-default-branch"

  repository = module.bower_repository.name
}

module "bower_ruleset_require_pull_request" {
  source = "../../modules/github-repository-ruleset-require-pull-request"

  repository = module.bower_repository.name

  required_approving_review_count   = 0
  required_review_thread_resolution = true
}

module "bower_ruleset_required_status_checks" {
  source = "../../modules/github-repository-ruleset-required-status-checks"

  repository = module.bower_repository.name

  name = "Required status checks"

  required_status_checks = {
    "local" = local.github_actions_integration_id
  }
}

resource "github_repository_environment" "bower_production" {
  repository  = module.bower_repository.name
  environment = "production"

  can_admins_bypass = false

  deployment_branch_policy {
    protected_branches     = false
    custom_branch_policies = true
  }
}

resource "github_repository_environment_deployment_policy" "bower_production_main" {
  repository  = module.bower_repository.name
  environment = github_repository_environment.bower_production.environment

  branch_pattern = "main"
}

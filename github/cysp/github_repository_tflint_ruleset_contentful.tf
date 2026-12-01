module "tflint_ruleset_contentful_repository" {
  source = "../../modules/github-repository"

  name        = "tflint-ruleset-contentful"
  description = "TFLint ruleset for Contentful content type field validations."
  visibility  = "public"

  auto_init  = true
  has_issues = true
}

resource "github_actions_repository_permissions" "tflint_ruleset_contentful" {
  repository = module.tflint_ruleset_contentful_repository.name

  enabled              = true
  allowed_actions      = "all"
  sha_pinning_required = true
}

module "tflint_ruleset_contentful_ruleset_protect_default_branch" {
  source = "../../modules/github-repository-ruleset-protect-default-branch"

  repository = module.tflint_ruleset_contentful_repository.name
}

module "tflint_ruleset_contentful_ruleset_require_pull_request" {
  source = "../../modules/github-repository-ruleset-require-pull-request"

  repository = module.tflint_ruleset_contentful_repository.name
}

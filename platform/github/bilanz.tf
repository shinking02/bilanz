import {
  to = github_repository.bilanz
  id = "bilanz"
}

resource "github_repository" "bilanz" {
  name        = "bilanz"
  description = "A macOS app for tracking personal assets and cash flow"
  visibility  = "public"

  has_issues   = true
  has_projects = false
  has_wiki     = false

  allow_merge_commit     = false
  allow_rebase_merge     = false
  allow_squash_merge     = true
  delete_branch_on_merge = true
}

resource "github_repository_ruleset" "bilanz_default_branch" {
  name        = "default-branch"
  repository  = github_repository.bilanz.name
  target      = "branch"
  enforcement = "active"

  conditions {
    ref_name {
      include = ["~DEFAULT_BRANCH"]
      exclude = []
    }
  }

  rules {
    deletion         = true
    non_fast_forward = true

    pull_request {}

    required_status_checks {
      dynamic "required_check" {
        for_each = toset([
          "Build",
          "Lint",
          "Test",
          "Validate (cloudflare)",
          "Validate (github)",
        ])

        content {
          context        = required_check.value
          integration_id = local.github_actions_app_id
        }
      }
    }
  }
}

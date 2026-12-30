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

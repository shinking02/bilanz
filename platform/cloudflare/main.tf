resource "cloudflare_r2_bucket" "tfstate" {
  account_id = var.cloudflare_account_id
  name       = "bilanz-tfstate"

  lifecycle {
    prevent_destroy = true
  }
}

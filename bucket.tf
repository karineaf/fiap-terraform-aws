resource "aws_s3_bucket" "bucket_backend" {
  bucket = var.project_name
  tags   = var.tags
}
resource "aws_s3_bucket" "lab" {
  bucket = "cloudops-floci-lab"
}

resource "aws_s3_bucket_versioning" "lab" {
  bucket = aws_s3_bucket.lab.id

  versioning_configuration {
    status = "Enabled"
  }
}

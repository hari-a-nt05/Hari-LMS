resource "aws_s3_bucket" "tf_state" {
  bucket = "lms-hari-terraform-state-2415"

  versioning {
    enabled = true
  }
}


resource "aws_dynamodb_table" "tf_lock" {
  name         = "terraform-hari-lock"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }
}



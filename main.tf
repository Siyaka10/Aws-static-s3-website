:q!
resource "aws_s3_bucket" "example" {
  bucket = var.bucketname
}


#ownership control 

resource "aws_s3_bucket_ownership_controls" "example" {
  bucket = aws_s3_bucket.example.id

  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}

#making the bucket public 
#Resource: aws_s3_bucket_public_access_block

resource "aws_s3_bucket_public_access_block" "example" {
  bucket = aws_s3_bucket.example.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}


#Resource: aws_s3_bucket_acl
resource "aws_s3_bucket_acl" "example" {
  depends_on = [
    aws_s3_bucket_ownership_controls.example,
    aws_s3_bucket_public_access_block.example,
  ]

  bucket = aws_s3_bucket.example.id
  acl    = "public-read"
}


#Resource: aws_s3_object
resource "aws_s3_object" "index" {
  bucket = "terraformtestwebsiteusingiacdevops"
  key    = "index.html"
  source = "index.html"
  acl = "public-read"
  content_type = "text/html"
}


resource "aws_s3_object" "error" {
  bucket = "terraformtestwebsiteusingiacdevops"
  key    = "error.html"
  source = "error.html"
  acl = "public-read"
  content_type = "text/html"
}


#website config
resource "aws_s3_bucket_website_configuration" "example" {
  bucket = "terraformtestwebsiteusingiacdevops"

  index_document {
    suffix = "index.html"
  }

  error_document {
    key = "error.html"
  }
  depends_on = [ aws_s3_bucket_acl.example ]
}



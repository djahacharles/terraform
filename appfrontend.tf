
/*

# Create a private S3 bucket to store your frontend static files
resource "aws_s3_bucket" "frontend_bucket" {

  bucket = "terraform.dkcaconsulting.club"

}

# Block all direct public access to the S3 bucket

resource "aws_s3_bucket_public_access_block" "frontend_bucket_access" {

  bucket = aws_s3_bucket.frontend_bucket.id
  block_public_acls = true
  block_public_policy = true 
  ignore_public_acls = true
  restrict_public_buckets = true
}

# Create a CloudFront Origin Access Control (OAC) to securely authenticate requests to S3
resource "aws_cloudfront_origin_access_control" "frontend_oac" {
 
  name = "frontend-s3-oac"
  description = "Origin Access Control for frontend S3 bucket"
  origin_access_control_origin_type = "s3"
  signing_behavior = "always"
  signing_protocol = "sigv4"
}

# Create the CloudFront distribution to serve the frontend globally
resource "aws_cloudfront_distribution" "frontend_cdn" {
  
  enabled = true
  default_root_object = "index.html"
  aliases = ["terraform.dkcaconsulting.club"]

  origin {
    domain_name = aws_s3_bucket.frontend_bucket.bucket_regional_domain_name
    origin_id = "S3-frontend-origin"
    origin_access_control_id = aws_cloudfront_origin_access_control.frontend_oac.id
  }

  # Define how CloudFront handles incoming requests and caching
  default_cache_behavior {
    allowed_methods = ["GET", "HEAD"]
    cached_methods = ["GET", "HEAD"]
    target_origin_id = "S3-frontend-origin"
    viewer_protocol_policy = "redirect-to-https"

    forwarded_values {
      query_string = false
      cookies {
        forward = "none"
      }
    }
  }

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  viewer_certificate {
    acm_certificate_arn = data.aws_acm_certificate.wildcard.arn
    ssl_support_method = "sni-only"
    minimum_protocol_version = "TLSv1.2_2021"
  }
}





# Attach a bucket policy allowing only this specific CloudFront distribution to read S3 objects
resource "aws_s3_bucket_policy" "frontend_bucket_policy" {
  # Reference the target S3 bucket
  bucket = aws_s3_bucket.frontend_bucket.id

  # Define the JSON IAM policy granting read permissions exclusively to CloudFront
  policy = jsonencode({
    # Specify the IAM policy language version
    Version = "2012-10-17"
    # Define the list of policy statements
    Statement = [
      {
        # Give this policy statement a clear identifier
        Sid = "AllowCloudFrontServicePrincipalReadOnly"
        # Allow the specified action
        Effect = "Allow"
        # Grant permission to the AWS CloudFront service principal
        Principal = {
          # Target the CloudFront service
          Service = "cloudfront.amazonaws.com"
        }
        # Allow reading objects from the bucket
        Action = "s3:GetObject"
        # Apply this permission to all files inside the bucket
        Resource = "${aws_s3_bucket.frontend_bucket.arn}/*"
        # Restrict access so only requests from your specific CloudFront distribution are accepted
        Condition = {
          # Match the exact string value
          StringEquals = {
            # Verify the source ARN matches your CloudFront distribution ARN
            "AWS:SourceArn" = aws_cloudfront_distribution.frontend_cdn.arn
          }
        }
      }
    ]
  })
}

*/
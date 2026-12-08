data "aws_route53_zone" "selected" {
  name         = "dkcaconsulting.club"
  private_zone = false
}


/*
# Lookup the existing Route 53 hosted zone for your domain
data "aws_route53_zone" "primary" {
    name = "dkcaconsulting.club"
    private_zone = false
}

  # Lookup the existing wildcard ACM certificate in us-east-1

 data "aws_acm_certificate" "wildcard" {
    domain = "*.dkcaconsulting.club"
    statuses = ["ISSUED"]
    most_recent = true
  }
*/